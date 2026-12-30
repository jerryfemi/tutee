"""Draws a rough map of a raw Android screenshot. P: Pompon's purple, r: his red,
b: blue, k: dark, w: white, -: pale blue, ?: anything else."""
import collections
import struct
import sys

name, path = sys.argv[1:]
data = open(path, 'rb').read()
w, h = struct.unpack('<II', data[:8])
px = data[len(data) - w * h * 4:]
near = {'P': (167, 114, 205), 'r': (241, 89, 106), 'b': (47, 91, 255),
        'k': (30, 27, 46), 'w': (255, 255, 255), '-': (235, 240, 255)}

def kind(x, y):
    i = (y * w + x) * 4
    c = px[i:i + 3]
    k, d = min(((k, max(abs(a - b) for a, b in zip(c, v))) for k, v in near.items()),
               key=lambda t: t[1])
    return k if d < 24 else '?'

step = w // 54
rows = [''.join(kind(x, y) for x in range(0, w, step)) for y in range(0, h, step)]
print(f'POMPON {name}: {sum(r.count("P") for r in rows)} purple points, {w}x{h}')
print('\n'.join(rows))
tops = collections.Counter(px[i:i + 3].hex() for i in range(0, len(px), 4 * 997))
print('COLOURS', tops.most_common(10))
