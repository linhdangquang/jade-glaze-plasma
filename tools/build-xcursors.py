"""Build Xcursor files and aliases from the scalable Jade Glaze cursors."""

import json
import struct
import subprocess
from pathlib import Path


THEME = Path(__file__).resolve().parents[1] / "assets/icons/JadeGlazeCursors"
SCALABLE = THEME / "cursors_scalable"
RASTER = THEME / "cursors"
IMAGE_CHUNK = 0xFFFD0002
SIZES = (16, 24, 32, 40, 48, 64)
ALIASES = {
    "default": ("arrow", "left_ptr", "top_left_arrow"),
    "pointer": ("hand1", "hand2", "pointing_hand", "9d800788f1b08800ae810202380a0822"),
    "text": ("ibeam", "xterm"),
    "crosshair": ("cross", "tcross"),
}


def image_chunk(source, metadata, size):
    scale = size / metadata["nominal_size"]
    canvas = round(32 * scale)
    hotspot = [round(metadata[f"hotspot_{axis}"] * scale) for axis in ("x", "y")]
    rgba = subprocess.check_output([
        "magick", "-background", "none", "-density", str(96 * scale),
        str(source), "-resize", f"{canvas}x{canvas}!", "-depth", "8", "rgba:-",
    ])
    assert len(rgba) == 4 * canvas * canvas
    assert all(0 <= coordinate < canvas for coordinate in hotspot)

    # Xcursor stores premultiplied ARGB pixels as little-endian 32-bit words.
    pixels = bytearray()
    for red, green, blue, alpha in zip(rgba[0::4], rgba[1::4], rgba[2::4], rgba[3::4]):
        pixels.extend(((blue * alpha + 127) // 255, (green * alpha + 127) // 255,
                       (red * alpha + 127) // 255, alpha))
    header = struct.pack("<9I", 36, IMAGE_CHUNK, size, 1, canvas, canvas, *hotspot, 0)
    return header + pixels


RASTER.mkdir(exist_ok=True)
for name, aliases in ALIASES.items():
    metadata, = json.loads((SCALABLE / name / "metadata.json").read_text())
    source = SCALABLE / name / metadata["filename"]
    header = struct.pack("<4sIII", b"Xcur", 16, 0x10000, len(SIZES))
    offset = len(header) + 12 * len(SIZES)
    table = bytearray()
    images = bytearray()
    for size in SIZES:
        chunk = image_chunk(source, metadata, size)
        table.extend(struct.pack("<3I", IMAGE_CHUNK, size, offset))
        images.extend(chunk)
        offset += len(chunk)
    (RASTER / name).write_bytes(header + table + images)

    for directory in (SCALABLE, RASTER):
        for alias in aliases:
            link = directory / alias
            link.unlink(missing_ok=True)
            link.symlink_to(name)
