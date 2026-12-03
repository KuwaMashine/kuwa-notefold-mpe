import struct

def chunk(tag, body):
    return tag.encode('ascii') + struct.pack('>I', len(body) + 8) + body

def freeze(raw, name, scripts):
    main = raw[32:].rstrip(b'\0')
    payload = b''
    directory = b''
    for filename, body, kind, flag in [(name, main, b'JSON', 17)] + [(n, b, b'TEXT', 0) for n, b in sorted(scripts.items())]:
        fn = filename.encode() + b'\0'
        fn += b'\0' * (-len(fn) % 4)
        fields = chunk('type', kind) + chunk('fnam', fn)
        for tag, value in [('sz32', len(body)), ('of32', 16 + len(payload)), ('vers', 0), ('flag', flag), ('mdat', 0)]:
            fields += chunk(tag, struct.pack('>I', value))
        directory += chunk('dire', fields)
        payload += body
    body = b'mx@c' + struct.pack('>III', 16, 0, 16 + len(payload)) + payload + chunk('dlst', directory)
    return raw[:20] + struct.pack('<I', 7) + b'ptch' + struct.pack('<I', len(body)) + body

def thaw(raw):
    body = raw[32:]
    assert body[:4] == b'mx@c'
    offset = struct.unpack('>I', body[12:16])[0]
    assert body[offset:offset+4] == b'dlst'
    end = offset + struct.unpack('>I', body[offset+4:offset+8])[0]
    cursor = offset + 8
    result = {}
    while cursor < end:
        assert body[cursor:cursor+4] == b'dire'
        size = struct.unpack('>I', body[cursor+4:cursor+8])[0]
        fields = {}; sub = cursor + 8
        while sub < cursor + size:
            tag = body[sub:sub+4].decode(); n = struct.unpack('>I', body[sub+4:sub+8])[0]
            fields[tag] = body[sub+8:sub+n]; sub += n
        name = fields['fnam'].rstrip(b'\0').decode()
        start = struct.unpack('>I', fields['of32'])[0]
        length = struct.unpack('>I', fields['sz32'])[0]
        result[name] = body[start:start+length]
        cursor += size
    return result
