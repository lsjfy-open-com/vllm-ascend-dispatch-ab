#!/usr/bin/env python3
"""Read architectural declarations from fixed public models or a local config.json."""
import argparse
import hashlib
import json
from collections import Counter
from pathlib import Path
from urllib.request import Request, urlopen

HERE = Path(__file__).resolve().parent
RULE_URL = ('https://github.com/huggingface/transformers/blob/'
            '8cb5963cc22174954e7dca2c0a3320b7dc2f4edc/src/transformers/'
            'models/qwen3_next/configuration_qwen3_next.py#L244-L251')
TEXT_FIELDS = (
    'model_type', 'num_hidden_layers', 'num_attention_heads', 'num_key_value_heads',
    'num_global_key_value_heads', 'head_dim', 'global_head_dim', 'use_sliding_window',
    'sliding_window', 'full_attention_interval', 'layer_types', 'linear_num_key_heads',
    'linear_num_value_heads', 'linear_key_head_dim', 'linear_value_head_dim',
    'kv_lora_rank', 'q_lora_rank', 'qk_nope_head_dim', 'qk_rope_head_dim',
    'index_n_heads', 'index_head_dim', 'index_topk', 'num_experts',
    'num_experts_per_tok', 'n_routed_experts', 'n_shared_experts', 'first_k_dense_replace',
    'moe_layer_freq', 'decoder_sparse_step', 'mlp_only_layers', 'num_nextn_predict_layers',
    'num_kv_shared_layers', 'enable_moe_block', 'top_k_experts',
)
VISION_FIELDS = ('model_type', 'depth', 'num_hidden_layers', 'num_heads', 'num_attention_heads',
                 'window_size', 'fullatt_block_indexes', 'deepstack_visual_indexes',
                 'patch_size', 'temporal_patch_size', 'spatial_merge_size')
BOUNDARIES = [
    'Graph capture mode, selected attention implementation and task counts require runtime tracing.',
    'Declared speculative prediction layers do not establish that draft execution is enabled.',
    'Metadata sharing among layers, devices or speculative steps must be verified from sources and trace.',
]

def keep(obj, keys):
    return {key: obj[key] for key in keys if key in obj}

def summarize_schedule(cfg):
    layers = cfg.get('layer_types')
    count = cfg.get('num_hidden_layers')
    if layers is not None:
        if not isinstance(layers, list) or not all(isinstance(x, str) for x in layers):
            return {'status': 'invalid_declaration', 'detail': 'layer_types must be a list of strings'}
        if count is not None and len(layers) != count:
            return {'status': 'invalid_declaration', 'detail': 'layer_types length differs from num_hidden_layers'}
        return {'status': 'declared_list', 'counts': dict(Counter(layers))}
    interval = cfg.get('full_attention_interval')
    if (cfg.get('model_type') == 'qwen3_next' and type(interval) is int and interval > 0
            and type(count) is int and count > 0):
        full = count // interval
        return {'status': 'derived_from_interval', 'counts': {'linear_attention': count - full,
                'full_attention': full}, 'rule': 'full iff (zero_based_layer_index+1) % interval == 0',
                'rule_source': RULE_URL}
    return {'status': 'no_explicit_per_layer_schedule'}

def inventory(raw, source):
    doc = json.loads(raw)
    if not isinstance(doc, dict):
        raise ValueError('expected a JSON object')
    nested = isinstance(doc.get('text_config'), dict)
    text = doc['text_config'] if nested else doc
    row = {'source': source, 'sha256': hashlib.sha256(raw).hexdigest(),
           'architectures': doc.get('architectures'), 'model_type': doc.get('model_type'),
           'text_root': 'text_config' if nested else 'root',
           'text_declared': keep(text, TEXT_FIELDS), 'text_layer_schedule': summarize_schedule(text)}
    if isinstance(doc.get('vision_config'), dict):
        row['vision_declared'] = keep(doc['vision_config'], VISION_FIELDS)
    rope = text.get('rope_scaling')
    if isinstance(rope, dict) and 'mrope_section' in rope:
        row['text_declared']['rope_scaling.mrope_section'] = rope['mrope_section']
    return row

def main():
    op = argparse.ArgumentParser(description=__doc__)
    group = op.add_mutually_exclusive_group()
    group.add_argument('--local', nargs='+', type=Path, metavar='PATH',
                       help='Local model directories or config.json files. Offline.')
    group.add_argument('--refresh', action='store_true',
                       help='Read the manifest-pinned config.json files from Hugging Face.')
    op.add_argument('--output', type=Path, help='Write JSON here. Default: stdout.')
    args = op.parse_args()
    if not args.local and not args.refresh:
        result = json.loads((HERE/'official_results.json').read_text())
    else:
        rows = []
        if args.local:
            for target in args.local:
                path = target/'config.json' if target.is_dir() else target
                rows.append(inventory(path.read_bytes(), {'local_file': str(path)}))
        else:
            manifest = json.loads((HERE/'pinned_manifest.json').read_text())
            for item in manifest:
                url = item['config_url'].replace('/blob/', '/resolve/')
                request = Request(url, headers={'User-Agent': '920-graph-config-inventory'})
                with urlopen(request, timeout=30) as response:
                    row = inventory(response.read(), item)
                if row['sha256'] != item['config_sha256']:
                    raise ValueError('config checksum mismatch for '+item['model'])
                rows.append(row)
        result = {'scope': BOUNDARIES, 'models': rows}
    output = json.dumps(result, indent=2, ensure_ascii=False)+'\n'
    if args.output:
        args.output.write_text(output)
    else:
        print(output, end='')

if __name__ == '__main__':
    main()
