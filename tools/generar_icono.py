#!/usr/bin/env python3
"""Genera docs/img/logo.png (400x400, para CurseForge) y Media/Icon.tga (64x64, para el juego).

Herramienta de desarrollo: necesita Pillow.
"""
import os

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
S = 4  # supermuestreo sobre un lienzo lógico de 400
SIZE = 400 * S


def pts(points):
    return [(x * S, y * S) for x, y in points]


def bezier(p0, p1, p2, p3, steps=60):
    out = []
    for i in range(steps + 1):
        t = i / steps
        u = 1 - t
        out.append(tuple(u ** 3 * a + 3 * u * u * t * b + 3 * u * t * t * c + t ** 3 * d
                         for a, b, c, d in zip(p0, p1, p2, p3)))
    return out


def path(*curves):
    return [p for c in curves for p in bezier(*c)]


def glow(image, center, radius, color, alpha):
    layer = Image.new("RGBA", image.size, (0, 0, 0, 0))
    x, y = center[0] * S, center[1] * S
    r = radius * S
    ImageDraw.Draw(layer).ellipse((x - r, y - r, x + r, y + r), fill=color + (alpha,))
    image.alpha_composite(layer.filter(ImageFilter.GaussianBlur(r * 0.55)))


def flame(draw, color, cx, top, bottom, half):
    h = bottom - top
    tip = (cx + half * 0.12, top)
    base = (cx - half * 0.05, bottom)
    right = path((tip, (cx + half * 0.25, top + h * 0.25), (cx + half, top + h * 0.45), (cx + half, top + h * 0.68)),
                 ((cx + half, top + h * 0.68), (cx + half, top + h * 0.89), (cx + half * 0.55, bottom), base))
    left = path((base, (cx - half * 0.6, bottom), (cx - half, top + h * 0.88), (cx - half, top + h * 0.66)),
                ((cx - half, top + h * 0.66), (cx - half, top + h * 0.38), (cx - half * 0.1, top + h * 0.28), tip))
    draw.polygon(pts(right + left), fill=color)


def background():
    centre, edge = (52, 35, 68), (20, 14, 30)
    radial = Image.radial_gradient("L").resize((SIZE, SIZE))
    return Image.composite(Image.new("RGBA", (SIZE, SIZE), edge + (255,)),
                           Image.new("RGBA", (SIZE, SIZE), centre + (255,)), radial)


def main():
    image = background()
    draw = ImageDraw.Draw(image)
    draw.rectangle((4 * S, 4 * S, 396 * S, 396 * S), outline=(70, 52, 24, 255), width=5 * S)
    draw.rectangle((10 * S, 10 * S, 390 * S, 390 * S), outline=(150, 115, 45, 255), width=3 * S)

    glow(image, (200, 140), 85, (255, 150, 40), 120)
    glow(image, (200, 270), 150, (240, 200, 110), 50)
    draw = ImageDraw.Draw(image)

    def page(mirror, dy, color):
        def m(p):
            return (400 - p[0], p[1] + dy) if mirror else (p[0], p[1] + dy)

        outline = path((m((200, 222)), m((165, 192)), m((95, 190)), m((44, 205))),
                       (m((44, 205)), m((43, 240)), m((42, 285)), m((42, 318))),
                       (m((42, 318)), m((100, 305)), m((165, 308)), m((200, 330))))
        draw.polygon(pts(outline + [m((200, 222))]), fill=color)

    for mirror in (False, True):
        page(mirror, 8, (190, 140, 40, 255))
    for mirror in (False, True):
        page(mirror, 0, (242, 226, 184, 255))

    # Sombra del lomo, recortada a las páginas.
    shade = Image.new("L", image.size, 0)
    ImageDraw.Draw(shade).rectangle((184 * S, 200 * S, 216 * S, 330 * S), fill=130)
    shade = shade.filter(ImageFilter.GaussianBlur(10 * S))
    pages = Image.new("L", image.size, 0)
    mask = ImageDraw.Draw(pages)
    mask.polygon(pts(path(((200, 222), (165, 192), (95, 190), (44, 205))) +
                     path(((42, 318), (100, 305), (165, 308), (200, 330))) +
                     path(((200, 330), (235, 308), (300, 305), (358, 318))) +
                     path(((356, 205), (305, 190), (235, 192), (200, 222)))), fill=255)
    image.paste(Image.new("RGBA", image.size, (110, 82, 45, 255)), (0, 0), ImageChops.multiply(shade, pages))
    draw = ImageDraw.Draw(image)
    draw.line(pts([(200, 223), (200, 329)]), fill=(168, 124, 48, 255), width=4 * S)

    for mirror in (False, True):
        for row, (start, end) in enumerate(((72, 172), (72, 152), (72, 176), (72, 160), (72, 140))):
            y = 232 + row * 16
            curve = bezier((start, y), (start + 30, y - 6), (end - 30, y - 4), (end, y + 8))
            if mirror:
                curve = [(400 - x, y2) for x, y2 in curve]
            draw.line(pts(curve), fill=(178, 148, 100, 255), width=4 * S, joint="curve")

    flame(draw, (255, 132, 20, 255), 197, 58, 202, 44)
    flame(draw, (255, 190, 55, 255), 199, 100, 199, 29)
    flame(draw, (255, 246, 205, 255), 200, 143, 195, 13)

    for x, y, r in ((147, 77, 5), (127, 117, 7), (250, 66, 6), (273, 101, 7), (297, 156, 4), (160, 55, 3)):
        glow(image, (x, y), r * 2, (255, 200, 80), 140)
        ImageDraw.Draw(image).ellipse(((x - r) * S, (y - r) * S, (x + r) * S, (y + r) * S), fill=(255, 215, 110, 255))

    logo = os.path.join(ROOT, "docs", "img", "logo.png")
    icon = os.path.join(ROOT, "Media", "Icon.tga")
    os.makedirs(os.path.dirname(logo), exist_ok=True)
    os.makedirs(os.path.dirname(icon), exist_ok=True)
    image.resize((400, 400), Image.LANCZOS).save(logo)
    image.resize((64, 64), Image.LANCZOS).save(icon, format="TGA")


if __name__ == "__main__":
    main()
