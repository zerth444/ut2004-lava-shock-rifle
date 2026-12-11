from argparse import ArgumentParser
from colorsys import hsv_to_rgb, rgb_to_hsv
from io import BytesIO
from math import cos, exp, hypot, sin
from pathlib import Path

from PIL import Image


DESTINATION = Path(__file__).parent / "LavaShock2004" / "Textures"


def clamp(value):
    return max(0, min(1, value))


def gaussian(value, width):
    return exp(-(value / width) ** 2)


def heat(brightness):
    t = clamp(brightness)
    return (round(255 * t ** 0.65), round(222 * t ** 1.65), round(88 * t ** 3.8))


def surface(x, y):
    # A warped network of thin hot veins over a darker crust.
    u = x + 0.075 * sin(13 * y) + 0.030 * sin(27 * y + x * 7)
    v = y + 0.090 * cos(10 * x) + 0.026 * sin(31 * x - y * 5)
    vein = max(gaussian(sin(18 * u + 11 * v), 0.14),
               0.66 * gaussian(sin(13 * v - 21 * u), 0.135))
    rough = 0.5 + 0.31 * sin(60 * u) * cos(51 * v) + 0.18 * cos(107 * x + 46 * v)
    return heat(0.50 + 0.52 * vein + 0.085 * rough)


def ember(x, y):
    radius = hypot(x, y)
    edge = clamp((1 - radius) * 9)
    return heat(edge * (0.85 * gaussian(hypot(1.7 * x, y), 0.21) + 0.21 * gaussian(radius, 0.46)))


def write_art(name, size, pixel):
    image = Image.new("RGB", (size, size))
    pixels = []
    for row in range(size):
        y = 2 * row / (size - 1) - 1
        for column in range(size):
            x = 2 * column / (size - 1) - 1
            pixels.append(pixel(x, y))
    image.putdata(pixels)
    image.save(DESTINATION / f"{name}.tga")


def read_texture(stock_path):
    data = bytearray(stock_path.read_bytes())
    if data[:4] == b"DDS " and data[84:88] in (b"DXT1", b"DXT3", b"DXT5") and not any(data[80:84]):
        # UT2004's exporter writes the FourCC but omits the corresponding DDS flag.
        data[80] = 4
    return Image.open(BytesIO(data)).convert("RGBA")


def tint_shell(stock_path, destination="LavaShell"):
    shell = read_texture(stock_path).convert("RGB")
    pixels = []
    for r, g, b in shell.getdata():
        hue, saturation, value = rgb_to_hsv(r / 255, g / 255, b / 255)
        if 0.26 < hue < 0.92 and saturation > 0.075:
            red, green, blue = hsv_to_rgb(0.055 + 0.045 * value, min(0.91, saturation * 1.22), value)
            pixels.append((round(red * 255), round(green * 255), round(blue * 255)))
        else:
            pixels.append((r, round(g * 0.966), round(b * 0.924)))
    shell.putdata(pixels)
    shell.save(DESTINATION / f"{destination}.tga")


def tint_effect(stock_path, destination, strength=1.0, neutral=False):
    texture = read_texture(stock_path)
    colors = []
    for r, g, b, a in texture.getdata():
        luminance = clamp(max(r, g, b) * strength / 255)
        if neutral:
            gray = round(255 * luminance)
            colors.append((gray, gray, gray, a))
        else:
            colors.append((
                round(255 * luminance),
                round(255 * luminance * (0.32 + 0.53 * luminance ** 1.15)),
                round(255 * luminance * (0.025 + 0.38 * luminance ** 3.8)),
                a,
            ))
    texture.putdata(colors)
    texture.save(DESTINATION / f"{destination}.tga")


STOCK_EFFECTS = {
    "LavaCoreLow": ("Shock.shock_core_low.dds", 1.0),
    "LavaCore": ("Shock.shock_core.dds", 1.0),
    "LavaOriginalFlare": ("Shock.shock_flare_a.dds", 1.0),
    "LavaOriginalSparkle": ("Shock.shock_sparkle.dds", 1.0),
    "LavaImpactRingTexture": ("Shock.shock_ring_b.dds", 1.0),
    "LavaComboRingTexture": ("Shock.Shock_ring_a.dds", 1.0),
    "LavaOriginalRay": ("Effects.ShockBeamTex.tga", 1.13),
    "LavaOriginalCoil": ("Shock.purple_line.dds", 1.0),
    "LavaOriginalBeamFlash": ("Shock.shock_flash.dds", 1.09),
    "LavaOriginalAltFlash": ("WeaponShaders.shock_muzflash_1st.dds", 1.0),
    "LavaOriginalAltThird": ("WeaponShaders.shock_muzflash_3rd.dds", 1.0),
    "LavaDarkEnergy": ("Shock.shock_Energy_green_faded.dds", 1.0),
    "LavaOriginalVortex": ("Shock.Shock_Elec_a.dds", 1.0),
    "LavaSphereElectricity": ("Effects.C_T_Electricity_SG.dds", 1.0),
    "LavaComboBurst": ("Shock.ShockComboFlash.dds", 1.0),
    "LavaHeatDecal": ("ShockHeatDecal.tga", 1.0),
}


def write_hud_icons(path):
    stock = read_texture(path)
    for name, crop, size in (
        ("LavaRifleIcon", (250, 110, 330, 145), (128, 64)),
        ("LavaAmmoIcon", (400, 130, 426, 179), (32, 64)),
    ):
        icon = stock.crop(crop)
        pixels = []
        for r, g, b, a in icon.getdata():
            hue, saturation, brightness = rgb_to_hsv(r / 255, g / 255, b / 255)
            weight = clamp((saturation - 0.09) / 0.23) if 0.40 < hue < 0.92 else 0
            warm = heat(brightness)
            pixels.append(tuple(round(original + (new - original) * weight)
                                for original, new in zip((r, g, b), warm)) + (a,))
        icon.putdata(pixels)
        atlas = Image.new("RGBA", size)
        atlas.paste(icon, (2, 2))
        atlas.save(DESTINATION / f"{name}.tga")


args = ArgumentParser()
args.add_argument("--shell", type=Path, help="ShockRifleTex0 DDS exported from the installed game")
args.add_argument("--stock", type=Path, action="append", default=[], help="Directory of textures exported from UT2004")
args.add_argument("--hud", type=Path, help="Generic.HUD.dds exported from HudContent.utx")
options = args.parse_args()
DESTINATION.mkdir(parents=True, exist_ok=True)
write_art("LavaEmber", 128, ember)
write_art("LavaPanel", 256, surface)
if options.shell:
    tint_shell(options.shell)
if options.stock:
    def find_texture(name):
        return next(path / name for path in options.stock if (path / name).is_file())

    for destination, (filename, strength) in STOCK_EFFECTS.items():
        tint_effect(find_texture(filename), destination, strength, neutral=destination == "LavaDarkEnergy")
    tint_shell(find_texture("AmmoPickups.ShockAmmoTex.dds"), "LavaAmmoShell")
    panel = Image.open(DESTINATION / "LavaPanel.tga").convert("RGB")
    ripple = read_texture(find_texture("Shaders.ShockRipple.dds")).convert("RGB")
    pixels = []
    for base_color, electric_color in zip(panel.getdata(), ripple.getdata()):
        brightness = max(electric_color) / 255
        electric = heat(0.39 + 0.61 * brightness ** 0.82)
        pixels.append(tuple(max(base, arc) for base, arc in zip(base_color, electric)))
    panel.putdata(pixels)
    panel.save(DESTINATION / "LavaPanel.tga")
if options.hud:
    write_hud_icons(options.hud)
