import sys

from fontTools.ttLib import TTCollection

src, out = sys.argv[1:]

for source, style, weight in [
    ("Regular", "Regular", 400),
    ("Medium", "Medium", 500),
    ("Bold", "SemiBold", 600),
]:
    font = TTCollection(f"{src}/NotoSansCJK-{source}.ttc")[0]  # 0 = JP

    font["name"].names = []
    names = {1: "Geist", 2: style, 4: f"Geist {style}", 6: f"Geist-{style}", 16: "Geist", 17: style}
    for name_id, value in names.items():
        font["name"].setName(value, name_id, 3, 1, 0x409)
    font["OS/2"].usWeightClass = weight

    for table in font["cmap"].tables:
        for codepoint in range(0x300, 0x370):
            table.cmap.pop(codepoint, None)

    font.save(f"{out}/{style}.otf")
