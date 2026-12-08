"""Apply on top of the GDN layout candidate, passing packed Q/K only from its producer."""
from pathlib import Path
import sys
base=Path(sys.argv[1])/"vllm_ascend"

def edit(path, before, after):
    text=path.read_text()
    assert text.count(before)==1, (path,before)
    path.write_text(text.replace(before,after))

ops=base/"ops/gdn.py"
dev=base/"device/device_op.py"
edit(ops, "                    fused_fwd=fla_gdn_prefill_op,", """                    fused_fwd=fla_gdn_prefill_op,
                    packed_qk=(
                        mixed_qkv_non_spec[: 2 * (self.num_k_heads // self.tp_size)]
                        if conv_head_num and spec_sequence_masks is None and attn_metadata.num_decodes == 0
                        else None
                    ),""")
edit(dev, '        fused_fwd,\n    ) -> tuple[torch.Tensor, torch.Tensor]:\n        """Run the A2/A3',
     '        fused_fwd,\n        packed_qk: torch.Tensor | None = None,\n    ) -> tuple[torch.Tensor, torch.Tensor]:\n        """Run the A2/A3')
edit(dev, '''        q = l2norm_fwd(q.transpose(1, 2).contiguous())
        k = l2norm_fwd(k.transpose(1, 2).contiguous())''', '''        if packed_qk is None:
            q = l2norm_fwd(q.transpose(1, 2).contiguous())
            k = l2norm_fwd(k.transpose(1, 2).contiguous())
        else:
            # Producer owns [Q heads | K heads | V heads, T, D]. Normalize
            # both Q/K head ranges with one launch, without concatenation.
            q, k = l2norm_fwd(packed_qk.contiguous()).unsqueeze(0).chunk(2, dim=1)''')
