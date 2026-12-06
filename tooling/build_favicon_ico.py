"""Bundle generated 16, 32, and 48 px PNG favicon frames into a Windows ICO."""

from pathlib import Path
import struct

root = Path(__file__).resolve().parents[1]
files = [root / "assets/branding/favicon" / f"favicon-{size}.png" for size in (16, 32, 48)]
frames = [path.read_bytes() for path in files]
header = struct.pack("<HHH", 0, 1, len(frames))
entries = []
offset = 6 + 16 * len(frames)
for size, payload in zip((16, 32, 48), frames):
    entries.append(struct.pack("<BBBBHHII", size, size, 0, 0, 1, 32, len(payload), offset))
    offset += len(payload)
output = root / "assets/branding/favicon/favicon.ico"
output.write_bytes(header + b"".join(entries) + b"".join(frames))
print(f"Wrote {output} with 16, 32, and 48 px frames")
