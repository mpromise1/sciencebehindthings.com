from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

OUT_DIR = Path("assets/promo")
OUT_DIR.mkdir(parents=True, exist_ok=True)

NAVY = (15, 23, 42)
SLATE_DARK = (30, 41, 59)
SLATE_MID = (51, 65, 85)
SLATE_TEXT = (203, 213, 225)
WHITE = (255, 255, 255)
GOLD = (245, 158, 11)
CYAN = (56, 189, 248)

def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    candidates = (
        [
            "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
            "/System/Library/Fonts/HelveticaNeue.ttc",
            "/Library/Fonts/Inter-Bold.ttf",
        ]
        if bold
        else [
            "/System/Library/Fonts/Supplemental/Arial.ttf",
            "/System/Library/Fonts/HelveticaNeue.ttc",
            "/Library/Fonts/Inter-Regular.ttf",
        ]
    )
    for path in candidates:
        if Path(path).exists():
            try:
                return ImageFont.truetype(path, size=size)
            except OSError:
                continue
    return ImageFont.load_default()

def wrap_text(draw: ImageDraw.ImageDraw, text: str, font: ImageFont.FreeTypeFont, max_width: int) -> list[str]:
    words = text.split()
    lines, current = [], []
    for w in words:
        trial = " ".join(current + [w])
        bbox = draw.textbbox((0, 0), trial, font=font)
        if bbox[2] - bbox[0] <= max_width:
            current.append(w)
        else:
            if current:
                lines.append(" ".join(current))
            current = [w]
    if current:
        lines.append(" ".join(current))
    return lines

def draw_rounded_card(draw: ImageDraw.ImageDraw, box: tuple, fill: tuple, outline: tuple, width: int = 3, radius: int = 24):
    draw.rounded_rectangle(box, radius=radius, fill=fill, outline=outline, width=width)

def build_pinterest_pin(filename: str, badge: str, headline: str, subhead: str, bullets: list[str], accent: tuple, url_tag: str):
    W, H = 1000, 1500
    img = Image.new("RGB", (W, H), NAVY)
    draw = ImageDraw.Draw(img)

    # Outer accent border frame
    draw_rounded_card(draw, (32, 32, W - 32, H - 32), fill=NAVY, outline=accent, width=4, radius=32)

    # Top Brand Bar
    f_brand = load_font(26, bold=True)
    draw.text((76, 72), "SCIENCE BEHIND THINGS  |  AP PHYSICS C", font=f_brand, fill=accent)
    draw.line((76, 118, W - 76, 118), fill=SLATE_MID, width=2)

    # Free Badge Pill
    f_badge = load_font(24, bold=True)
    draw_rounded_card(draw, (76, 150, 560, 206), fill=accent, outline=accent, radius=12)
    draw.text((98, 164), badge, font=f_badge, fill=NAVY)

    # Headline
    f_head = load_font(62, bold=True)
    y = 238
    for line in wrap_text(draw, headline, f_head, W - 152):
        draw.text((76, y), line, font=f_head, fill=WHITE)
        y += 76

    # Subhead
    y += 14
    f_sub = load_font(31, bold=False)
    for line in wrap_text(draw, subhead, f_sub, W - 152):
        draw.text((76, y), line, font=f_sub, fill=SLATE_TEXT)
        y += 44

    # Feature Card Box
    y += 26
    card_top = y
    card_bot = card_top + 485
    draw_rounded_card(draw, (76, card_top, W - 76, card_bot), fill=SLATE_DARK, outline=SLATE_MID, width=2, radius=24)

    f_card_hdr = load_font(28, bold=True)
    draw.text((112, card_top + 30), "WHAT'S INSIDE YOUR FREE PDF KIT:", font=f_card_hdr, fill=accent)

    f_bul = load_font(29, bold=False)
    by = card_top + 92
    for b in bullets:
        draw.text((112, by), "✓", font=load_font(30, bold=True), fill=accent)
        for bline in wrap_text(draw, b, f_bul, W - 245):
            draw.text((156, by), bline, font=f_bul, fill=WHITE)
            by += 40
        by += 18

    # Bottom CTA Button
    cta_top = H - 230
    draw_rounded_card(draw, (76, cta_top, W - 76, cta_top + 96), fill=accent, outline=accent, radius=18)
    f_cta = load_font(34, bold=True)
    cta_text = "DOWNLOAD FREE PDF ($0)  →"
    bbox = draw.textbbox((0, 0), cta_text, font=f_cta)
    tx = (W - (bbox[2] - bbox[0])) // 2
    draw.text((tx, cta_top + 28), cta_text, font=f_cta, fill=NAVY)

    # Domain Footer
    f_foot = load_font(26, bold=True)
    fbbox = draw.textbbox((0, 0), url_tag, font=f_foot)
    draw.text(((W - (fbbox[2] - fbbox[0])) // 2, H - 105), url_tag, font=f_foot, fill=SLATE_TEXT)

    out_path = OUT_DIR / filename
    img.save(out_path, quality=95)
    print(f"[OK] Saved {out_path}")
def build_instagram_post(filename: str, badge: str, headline: str, bullets: list[str], accent: tuple, promo_code: str):
    W, H = 1080, 1350
    img = Image.new("RGB", (W, H), NAVY)
    draw = ImageDraw.Draw(img)

    # Outer accent border frame
    draw_rounded_card(draw, (28, 28, W - 28, H - 28), fill=NAVY, outline=accent, width=4, radius=28)

    # Top Brand Header
    f_brand = load_font(25, bold=True)
    draw.text((70, 66), "SCIENCE BEHIND THINGS  •  AP PHYSICS C", font=f_brand, fill=accent)
    draw.line((70, 110, W - 70, 110), fill=SLATE_MID, width=2)

    # Free Badge Pill
    f_badge = load_font(23, bold=True)
    draw_rounded_card(draw, (70, 138, 540, 192), fill=accent, outline=accent, radius=12)
    draw.text((92, 151), badge, font=f_badge, fill=NAVY)

    # Headline
    f_head = load_font(56, bold=True)
    y = 222
    for line in wrap_text(draw, headline, f_head, W - 140):
        draw.text((70, y), line, font=f_head, fill=WHITE)
        y += 68

    # Feature Card Box
    y += 18
    card_top = y
    card_bot = card_top + 470
    draw_rounded_card(draw, (70, card_top, W - 70, card_bot), fill=SLATE_DARK, outline=SLATE_MID, width=2, radius=22)

    f_card_hdr = load_font(26, bold=True)
    draw.text((104, card_top + 26), "INCLUDED IN YOUR FREE SURVIVAL KIT:", font=f_card_hdr, fill=accent)

    f_bul = load_font(28, bold=False)
    by = card_top + 82
    for b in bullets:
        draw.text((104, by), "✓", font=load_font(29, bold=True), fill=accent)
        for bline in wrap_text(draw, b, f_bul, W - 230):
            draw.text((146, by), bline, font=f_bul, fill=WHITE)
            by += 38
        by += 16

    # VIP Coupon Banner
    coup_top = card_bot + 26
    draw_rounded_card(draw, (70, coup_top, W - 70, coup_top + 78), fill=SLATE_DARK, outline=accent, width=2, radius=14)
    f_coup = load_font(25, bold=True)
    cbbox = draw.textbbox((0, 0), promo_code, font=f_coup)
    draw.text(((W - (cbbox[2] - cbbox[0])) // 2, coup_top + 24), promo_code, font=f_coup, fill=accent)

    # Bottom CTA Button
    cta_top = H - 195
    draw_rounded_card(draw, (70, cta_top, W - 70, cta_top + 86), fill=accent, outline=accent, radius=16)
    f_cta = load_font(31, bold=True)
    cta_text = "LINK IN BIO • SCIENCEBEHINDTHINGS.COM"
    bbox = draw.textbbox((0, 0), cta_text, font=f_cta)
    draw.text(((W - (bbox[2] - bbox[0])) // 2, cta_top + 26), cta_text, font=f_cta, fill=NAVY)

    out_path = OUT_DIR / filename
    img.save(out_path, quality=95)
    print(f"[OK] Saved {out_path}")

def main():
    mech_bullets = [
        "2-Page Tear-Out Master Mechanics Formula Sheets (Units 1–7)",
        "Top 10 AP Mechanics Score Killers & Sign-Trap Fixes",
        "1 Timed 15-Min Calculus Diagnostic FRQ + Reader Rubric",
        "VIP Upgrade Pass Included Inside PDF",
    ]
    em_bullets = [
        "2-Page Tear-Out Master E&M Formula Sheets (Units 8–14)",
        "Top 10 AP E&M Score Killers (Gauss, RC/RL & Lenz Traps)",
        "1 Timed 15-Min Calculus Diagnostic FRQ + Reader Rubric",
        "VIP 15% Off Code (EMVAULT15) Included Inside PDF",
    ]

    build_pinterest_pin(
        "pinterest_mechanics_survival_kit.png",
        "FREE 2027 EXAM SURVIVAL KIT",
        "AP Physics C: Mechanics Calculus Survival Kit",
        "Stop memorizing disconnected equations. Master every derivation across Units 1–7.",
        mech_bullets,
        GOLD,
        "sciencebehindthings.com",
    )
    build_pinterest_pin(
        "pinterest_em_survival_kit.png",
        "FREE 2027 EXAM SURVIVAL KIT",
        "AP Physics C: E&M Calculus Survival Kit",
        "Master Gauss's Law, Ampere's Law & RC/RL/LC differential equations from first principles.",
        em_bullets,
        CYAN,
        "sciencebehindthings.com",
    )
    build_instagram_post(
        "instagram_mechanics_launch.png",
        "FREE DOWNLOAD ($0)",
        "AP Physics C: Mechanics Survival Kit",
        mech_bullets,
        GOLD,
        "INCLUDES VIP CODE: VIP50 ($50 OFF ULTIMATE SYSTEM)",
    )
    build_instagram_post(
        "instagram_em_launch.png",
        "FREE DOWNLOAD ($0)",
        "AP Physics C: E&M Survival Kit",
        em_bullets,
        CYAN,
        "INCLUDES VIP CODE: EMVAULT15 (15% OFF E&M VAULTS)",
    )

if __name__ == "__main__":
    main()
