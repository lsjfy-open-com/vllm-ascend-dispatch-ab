"""How many quantized linear layers does one forward pass of the installed vLLM model code create per layer?
Static count (no model, no card): per class, the attributes assigned from a *Linear / LMHead constructor."""
import ast
import sys
from pathlib import Path

root = Path(sys.argv[1])
files = sys.argv[2:]
for rel in files:
    tree = ast.parse((root / rel).read_text())
    print("====", rel)
    for node in tree.body:
        if not isinstance(node, ast.ClassDef):
            continue
        found = []
        for sub in ast.walk(node):
            if isinstance(sub, ast.Assign) and isinstance(sub.value, ast.Call):
                fn = sub.value.func
                name = getattr(fn, "id", getattr(fn, "attr", ""))
                if name.endswith(("Linear", "LinearBase", "ParallelLMHead")):
                    found.append("%s=%s" % (sub.targets[0].attr if isinstance(sub.targets[0], ast.Attribute) else "?", name))
        if found:
            print("  %s: %d  [%s]" % (node.name, len(found), ", ".join(found)))
