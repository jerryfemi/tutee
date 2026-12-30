"""Says how much of Pompon's purple is in a raw Android screenshot, and draws
a rough map of it: P is his body, r his red, . anything else."""
import struct
import sys

name, path = sys.argv[1:]
data = open(path, 'rb').read()
w, h = struct.unpack('<II', data[:8])
px = data[len(data) - w * h * 4:]

def kind(x, y):
    i = (y * w + x) * 4
    r, g, b = px[i:i + 3]
    if abs(r - 166) < 20 and abs(g - 115) < 20 and abs(b - 205) < 20:
        return 'P'
    if abs(r - 240) < 14 and abs(g - 90) < 14 and abs(b - 106) < 14:
        return 'r'
    return '.'

step = w // 48
rows = [''.join(kind(x, y) for x in range(0, w, step)) for y in range(0, h, step)]
print(f'POMPON {name}: {sum(r.count("P") for r in rows)} purple points, {w}x{h}')
print('\n'.join(r for r in rows if 'P' in r or 'r' in r))
