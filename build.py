from pathlib import Path
import struct, sys, json
sys.path.insert(0, str(Path(__file__).parent / 'tools'))
from portable import freeze
root = Path(__file__).parent
for patch in (root / 'source').glob('*.maxpat'):
    name = patch.with_suffix('.amxd').name
    old = (root / 'devices' / name).read_bytes()
    payload = patch.read_text(encoding='utf-8').rstrip().encode('utf-8')
    raw = old[:20] + struct.pack('<I', 0) + b'ptch' + struct.pack('<I', len(payload)) + payload
    names = json.loads((root / 'sources.json').read_text())[name]
    support = {n: (root / 'source' / n).read_bytes() for n in names}
    (root / 'devices' / name).write_bytes(freeze(raw, name, support))
    print(name)
