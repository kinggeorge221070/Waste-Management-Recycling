import os
import zlib
import struct
import subprocess

os.chdir(r'c:\Users\DARKO LUCAS BRIGHT\Desktop\FYP_2\flutter_application_1')
os.makedirs('assets/icon', exist_ok=True)

w, h = 1024, 1024
color = (28, 158, 71)
raw = b''.join(b'\x00' + bytes(color) * w for _ in range(h))


def chunk(t, d):
    return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)

img = b'\x89PNG\r\n\x1a\n'
img += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
img += chunk(b'IDAT', zlib.compress(raw, 9))
img += chunk(b'IEND', b'')

with open('assets/icon/app_icon.png', 'wb') as f:
    f.write(img)

print('icon-created', os.path.exists('assets/icon/app_icon.png'))
subprocess.run(['flutter', 'pub', 'get'], check=True)
subprocess.run(['flutter', 'pub', 'run', 'flutter_launcher_icons'], check=True)
print('done')
