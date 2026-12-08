from pathlib import Path
import sys

p=Path(sys.argv[1])
s=p.read_text()
old="        return affinity\n"
new="""        # A single-card container can report the physical board in topo
        # and a different logical ID in its process table. Only translate
        # when the management table makes the association unambiguous.
        if len(affinity) == 1 and len(self.npu_map_info) == 1:
            board_id, chip_map = next(iter(self.npu_map_info.items()))
            if board_id.isdigit() and int(board_id) in affinity and len(chip_map) == 1:
                logical_id = self.resolve_logic_id(board_id, None)
                return {logical_id: affinity[int(board_id)]}
        return affinity
"""
assert s.count(old)==1
p.write_text(s.replace(old,new))
