# icon.png (1024x1024 RGBA) -> .icns with PNG-encoded entries (macOS 10.7+), no Apple tools needed
import io, struct, sys
from PIL import Image
out = sys.argv[1] if len(sys.argv) > 1 else 'icon.icns'
src = Image.open(__file__.rsplit('/', 1)[0] + '/icon.png' if '/' in __file__ else 'icon.png').convert('RGBA')
chunks = b''
for typ, px in [(b'icp4', 16), (b'icp5', 32), (b'icp6', 64), (b'ic07', 128), (b'ic08', 256), (b'ic09', 512), (b'ic10', 1024),
                (b'ic11', 32), (b'ic12', 64), (b'ic13', 256), (b'ic14', 512)]:
    b = io.BytesIO(); src.resize((px, px), Image.LANCZOS).save(b, 'PNG'); d = b.getvalue()
    chunks += typ + struct.pack('>I', len(d) + 8) + d
open(out, 'wb').write(b'icns' + struct.pack('>I', len(chunks) + 8) + chunks)
print('wrote', out)
