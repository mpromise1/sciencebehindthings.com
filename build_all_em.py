import re
import subprocess
from pathlib import Path
import fitz  # PyMuPDF

ASSETS_DIR = Path("assets")
ASSETS_DIR.mkdir(exist_ok=True)

ALL_TYP_FILES = [
    "00_EM_Master_Cover_And_Survival_Kit.typ",
    "unit_08_electrostatics_gauss.typ",
    "unit_09_electric_potential.typ",
    "unit_10_capacitors_dielectrics.typ",
    "unit_11_electric_circuits.typ",
    "unit_12_magnetic_fields.typ",
    "unit_13_electromagnetic_induction.typ",
    "unit_14_lc_maxwell.typ",
    "08_EM_Exam_Bank_And_Lab_Playbook.typ",
]

LATEX_MAP = {
    r"\implies": "arrow.r.double",
    r"\iff": "arrow.l.r.double",
    r"\to": "arrow.r",
    r"\rightarrow": "arrow.r",
    r"\leftarrow": "arrow.l",
    r"\le": "<=",
    r"\leq": "<=",
    r"\ge": ">=",
    r"\geq": ">=",
    r"\ne": "!=",
    r"\neq": "!=",
    r"\approx": "approx",
    r"\times": "times",
    r"\cdot": "dot",
    r"\pm": "plus.minus",
    r"\mp": "minus.plus",
    r"\infty": "infinity",
    r"\partial": "partial",
    r"\oint": "integral.cont",
    r"\int": "integral",
    r"\sum": "sum",
    r"\sqrt": "sqrt",
    r"\perp": "perp",
    r"\parallel": "parallel",
    r"\quad": "quad",
    r"\qquad": "quad quad",
    r"\left(": "(",
    r"\right)": ")",
    r"\left[": "[",
    r"\right]": "]",
    r"\,": " ",
}

GREEK_AND_FUNCS = [
    "alpha", "beta", "gamma", "delta", "Delta", "epsilon", "theta", "Theta",
    "kappa", "lambda", "Lambda", "mu", "nu", "pi", "Pi", "rho", "sigma",
    "Sigma", "tau", "phi", "Phi", "omega", "Omega", "sin", "cos", "tan",
    "ln", "log", "exp"
]

def sanitize_typst_code(text: str) -> str:
    for old, new in LATEX_MAP.items():
        text = text.replace(old, new)
    pattern = r"\\(" + "|".join(GREEK_AND_FUNCS) + r")(?![a-zA-Z])"
    text = re.sub(pattern, r"\1", text)
    text = re.sub(r"\\text\{([^{}]+)\}", r'"\1"', text)
    text = re.sub(r"\\boxed\{([^{}]+)\}", r"boxed(\1)", text)
    for _ in range(3):
        text = re.sub(r"\\frac\{([^{}]+)\}\{([^{}]+)\}", r"(\1)/(\2)", text)
    text = text.replace("**", "*")
    return text

def find_typ_file(fname: str) -> Path | None:
    if (ASSETS_DIR / fname).exists():
        return ASSETS_DIR / fname
    if Path(fname).exists():
        return Path(fname)
    return None

def compile_typst(typ_path: Path) -> Path:
    pdf_path = ASSETS_DIR / typ_path.with_suffix(".pdf").name
    result = subprocess.run(
        ["typst", "compile", str(typ_path), str(pdf_path)],
        capture_output=True,
        text=True,
    )
    if result.returncode != 0:
        print(f"[ERROR] Failed compiling {typ_path.name}:\n{result.stderr}")
        raise SystemExit(1)
    print(f"[OK] Compiled {pdf_path}")
    return pdf_path

def stitch_pdfs(items: list[tuple[Path, int | None, int | None]], output_name: str):
    merged = fitz.open()
    for pdf_path, start_p, end_p in items:
        if not pdf_path.exists():
            print(f"[WARN] Missing {pdf_path}, skipping in {output_name}")
            continue
        src = fitz.open(pdf_path)
        if start_p is not None and end_p is not None:
            merged.insert_pdf(src, from_page=start_p, to_page=end_p)
        else:
            merged.insert_pdf(src)
        src.close()
    out_path = ASSETS_DIR / output_name
    merged.save(out_path)
    total = len(merged)
    merged.close()
    print(f"[BUNDLE] Created {out_path} ({total} pages)")

def main():
    for fname in ALL_TYP_FILES:
        path = find_typ_file(fname)
        if path is None:
            print(f"[SKIP] {fname} not found")
            continue
        cleaned = sanitize_typst_code(path.read_text(encoding="utf-8"))
        path.write_text(cleaned, encoding="utf-8")
        compile_typst(path)

    cover = ASSETS_DIR / "00_EM_Master_Cover_And_Survival_Kit.pdf"
    units = [ASSETS_DIR / Path(f).with_suffix(".pdf").name for f in ALL_TYP_FILES[1:8]]
    exambank = ASSETS_DIR / "08_EM_Exam_Bank_And_Lab_Playbook.pdf"

    # 1. Free 6-Page Survival Kit Lead Magnet
    stitch_pdfs([(cover, None, None)], "00_FREE_EM_Survival_Kit.pdf")

    # 2. Mini-Bundles ($49 each)
    stitch_pdfs([(cover, 0, 2)] + [(u, None, None) for u in units[:3]], "Bundle_EM_Part1_Electrostatics_Units_08_10.pdf")
    stitch_pdfs([(cover, 0, 2)] + [(u, None, None) for u in units[3:7]], "Bundle_EM_Part2_Magnetism_Induction_Units_11_14.pdf")

    # 3. Tier 3 Core 7-Unit E&M PDF Vault ($99)
    tier3_items = [(cover, 0, 2)] + [(u, None, None) for u in units]
    stitch_pdfs(tier3_items, "Complete_AP_Physics_C_EM_Vault_Units_08_14.pdf")

    # 4. Tier 4 Ultimate E&M System ($299 Flagship)
    stitch_pdfs(tier3_items + [(exambank, None, None)], "Ultimate_AP_Physics_C_EM_System_Complete.pdf")

if __name__ == "__main__":
    main()