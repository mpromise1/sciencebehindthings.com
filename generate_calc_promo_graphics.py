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
    paths = (
        ["/System/Library/Fonts/Supplemental/Arial Bold.ttf", "/System/Library/Fonts/HelveticaNeue.ttc"]
        if bold
        else ["/System/Library/Fonts/Supplemental/Arial.ttf", "/System/Library/Fonts/HelveticaNeue.ttc"]
    )
    for p in paths:
        if Path(p).exists():
            try:
                return ImageFont.truetype(p, size=size)
            except OSError:
                continue
    return ImageFont.load_default()

def wrap_text(draw: ImageDraw.ImageDraw, text: str, font: ImageFont.FreeTypeFont, max_w: int) -> list[str]:
    words, lines, cur = text.split(), [], []
    for w in words:
        trial = " ".join(cur + [w])
        if draw.textbbox((0, 0), trial, font=font)[2] <= max_w:
            cur.append(w)
        else:
            if cur:
                lines.append(" ".join(cur))
            cur = [w]
    if cur:
        lines.append(" ".join(cur))
    return lines

def render_card(filename: str, size: tuple[int, int], header: str, badge: str, title: str, sub: str, bullets: list[str], accent: tuple, footer: str, cta: str):
    W, H = size
    img = Image.new("RGB", (W, H), NAVY)
    draw = ImageDraw.Draw(img)
    draw.rounded_rectangle((28, 28, W - 28, H - 28), radius=28, fill=NAVY, outline=accent, width=4)

    draw.text((70, 66), header, font=load_font(25, True), fill=accent)
    draw.line((70, 110, W - 70, 110), fill=SLATE_MID, width=2)

    draw.rounded_rectangle((70, 138, 540, 192), radius=12, fill=accent)
    draw.text((92, 151), badge, font=load_font(23, True), fill=NAVY)

    y = 222
    for line in wrap_text(draw, title, load_font(56, True), W - 140):
        draw.text((70, y), line, font=load_font(56, True), fill=WHITE)
        y += 68

    if sub:
        y += 8
        for line in wrap_text(draw, sub, load_font(29, False), W - 140):
            draw.text((70, y), line, font=load_font(29, False), fill=SLATE_TEXT)
            y += 40

    card_top = y + 20
    card_bot = card_top + 465
    draw.rounded_rectangle((70, card_top, W - 70, card_bot), radius=22, fill=SLATE_DARK, outline=SLATE_MID, width=2)
    draw.text((104, card_top + 26), "INCLUDED IN YOUR FREE SURVIVAL KIT:", font=load_font(26, True), fill=accent)

    by = card_top + 80
    for b in bullets:
        draw.text((104, by), "✓", font=load_font(29, True), fill=accent)
        for bl in wrap_text(draw, b, load_font(27, False), W - 230):
            draw.text((146, by), bl, font=load_font(27, False), fill=WHITE)
            by += 37
        by += 15

    if footer:
        ftop = card_bot + 24
        draw.rounded_rectangle((70, ftop, W - 70, ftop + 74), radius=14, fill=SLATE_DARK, outline=accent, width=2)
        fb = draw.textbbox((0, 0), footer, font=load_font(24, True))
        draw.text(((W - fb[2]) // 2, ftop + 23), footer, font=load_font(24, True), fill=accent)

    cta_top = H - 195
    draw.rounded_rectangle((70, cta_top, W - 70, cta_top + 86), radius=16, fill=accent)
    cb = draw.textbbox((0, 0), cta, font=load_font(31, True))
    draw.text(((W - cb[2]) // 2, cta_top + 26), cta, font=load_font(31, True), fill=NAVY)

    out_path = OUT_DIR / filename
    img.save(out_path, quality=95)
    print(f"[OK] Saved {out_path}")

def main():
    ab_bullets = [
        "2-Page Tear-Out Master Calculus Formula Sheets (Units 1-8)",
        "Top 7 AP Calculus AB Score Killers & Sign-Chart Fixes",
        "1 Timed 15-Min Synthesis FRQ + Official-Style Reader Rubric",
        "VIP $50 Off Upgrade Pass (VIP50) Included Inside PDF",
    ]
    bc_bullets = [
        "2-Page Tear-Out Master AB & BC Formula Sheets (Units 1-10)",
        "Top 7 AP Calculus BC Score Killers (Polar, Series & Lagrange)",
        "1 Timed 15-Min Series/Polar FRQ + Official-Style Rubric",
        "VIP 15% Off Code (BCVAULT15) Included Inside PDF",
    ]

    render_card("pinterest_calc_ab_survival_kit.png", (1000, 1500), "SCIENCE BEHIND THINGS  |  AP CALCULUS AB", "FREE 2027 EXAM SURVIVAL KIT", "AP Calculus AB Mastery Survival Kit", "Master Limits, Derivatives, Related Rates, FTC & Volumes.", ab_bullets, GOLD, "SCIENCEBEHINDTHINGS.COM", "DOWNLOAD FREE PDF ($0)  ->")
    render_card("pinterest_calc_bc_survival_kit.png", (1000, 1500), "SCIENCE BEHIND THINGS  |  AP CALCULUS BC", "FREE 2027 EXAM SURVIVAL KIT", "AP Calculus BC Mastery Survival Kit", "Master Parametric, Polar, Vectors, Taylor Series & Lagrange.", bc_bullets, CYAN, "SCIENCEBEHINDTHINGS.COM", "DOWNLOAD FREE PDF ($0)  ->")
    render_card("instagram_calc_ab_launch.png", (1080, 1350), "SCIENCE BEHIND THINGS  |  AP CALCULUS AB", "FREE DOWNLOAD ($0)", "AP Calculus AB Survival Kit", "", ab_bullets, GOLD, "INCLUDES VIP CODE: VIP50 ($50 OFF ULTIMATE SYSTEM)", "LINK IN BIO | SCIENCEBEHINDTHINGS.COM")
    render_card("instagram_calc_bc_launch.png", (1080, 1350), "SCIENCE BEHIND THINGS  |  AP CALCULUS BC", "FREE DOWNLOAD ($0)", "AP Calculus BC Survival Kit", "", bc_bullets, CYAN, "INCLUDES VIP CODE: BCVAULT15 (15% OFF BC VAULTS)", "LINK IN BIO | SCIENCEBEHINDTHINGS.COM")

if __name__ == "__main__":
    main()
