"""Compile the exact candidate predicates and compare them to the upstream loop."""
import json
from pathlib import Path
import subprocess

source = ['#include <arm_neon.h>', '#include <cstdio>', '#include <cstdint>',
          'struct Meta { unsigned ndim; bool contiguous; };']
for variant in ('original', 'rank2', 'neon'):
    path = Path(variant) / 'src/csrc/include/stable/acl_meta.h'
    code = path.read_text().split('// Computed locally rather than via aoti_torch_is_contiguous (2.9-only).',1)[1].split('\n}',1)[0]
    # The upstream loop reads the already-copied sizes and strides.
    code = code.replace('meta->sizes[dim]', 'sizes[dim]').replace('meta->strides[dim]', 'strides[dim]')
    source.append('void '+variant+'(Meta *meta, const int64_t *sizes, const int64_t *strides) {'+code+'\n}')
source.append("""
int main() {
  int n = 0;
  for (auto d0 : {0,1,2,3,64,192}) for (auto d1 : {0,1,2,3,8192})
  for (auto s0 : {0,1,2,3,64,8192,12288}) for (auto s1 : {0,1,2,3,64}) {
    int64_t shape[] = {d0,d1}, stride[] = {s0,s1};
    Meta a{2,false}, b{2,false}, c{2,false};
    original(&a,shape,stride);
    rank2(&b,shape,stride);
    neon(&c,shape,stride);
    if (a.contiguous != b.contiguous || a.contiguous != c.contiguous) return 1;
    ++n;
  }
  std::printf("%d\\n", n);
}
""")
Path('predicate-check.cpp').write_text('#include <initializer_list>\n'+'\n'.join(source))
subprocess.run(['g++','-O2','-mtune=tsv110','-o','predicate-check','predicate-check.cpp'],check=True)
print(json.dumps(dict(predicates_checked=int(subprocess.check_output(['./predicate-check'])))))
