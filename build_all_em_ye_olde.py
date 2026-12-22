import re
import subprocess
from pathlib import Path
import fitz  # PyMuPDF

UNIT_FILES = [
    "unit_08_electrostatics_gauss.typ",
    "unit_09_electric_potential.typ",
    "unit_10_capacitors_dielectrics.typ",
    "unit_11_electric_circuits.typ",
    "unit_12_magnetic_fields.typ",
    "unit_13_electromagnetic_induction.typ",
    "unit_14_lc_maxwell.typ",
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
    # 1. Replace explicit LaTeX operators and arrows
    for old, new in LATEX_MAP.items():
        text = text.replace(old, new)

    # 2. Strip backslashes before Greek letters and trig/log functions
        pattern = r"\\(" + "|".join(GREEK_AND_FUNCS) + r")(?![a-zA-Z])"
    text = re.sub(pattern, r"\1", text)

    # 3. Convert \text{...} -> "..." and \boxed{...} -> boxed(...)
    text = re.sub(r"\\text\{([^{}]+)\}", r'"\1"', text)
    text = re.sub(r"\\boxed\{([^{}]+)\}", r"boxed(\1)", text)

    # 4. Convert simple \frac{a}{b} -> (a)/(b)
    for _ in range(3):
        text = re.sub(r"\\frac\{([^{}]+)\}\{([^{}]+)\}", r"(\1)/(\2)", text)

    # 5. Convert markdown double-asterisks **bold** -> Typst *bold*
    text = text.replace("**", "*")
    return text


def compile_typst(typ_path: Path) -> Path:
    pdf_path = typ_path.with_suffix(".pdf")
    result = subprocess.run(
        ["typst", "compile", str(typ_path), str(pdf_path)],
        capture_output=True,
        text=True,
    )
    if result.returncode != 0:
        print(f"[ERROR] Failed compiling {typ_path.name}:\n{result.stderr}")
        raise SystemExit(1)
    print(f"[OK] Compiled {pdf_path.name}")
    return pdf_path


def stitch_pdfs(pdf_list: list[Path], output_name: str):
    merged = fitz.open()
    for pdf in pdf_list:
        if pdf.exists():
            src = fitz.open(pdf)
            merged.insert_pdf(src)
            src.close()
        else:
            print(f"[WARN] Missing {pdf.name}, skipping in {output_name}")
    merged.save(output_name)
    page_count = len(merged)
    merged.close()
    print(f"[BUNDLE] Created {output_name} ({page_count} pages)")


def main():
    compiled_pdfs = []
    for fname in UNIT_FILES:
        path = Path(fname)
        if not path.exists():
            print(f"[SKIP] {fname} not found")
            continue
        cleaned = sanitize_typst_code(path.read_text(encoding="utf-8"))
        path.write_text(cleaned, encoding="utf-8")
        compiled_pdfs.append(compile_typst(path))

    if len(compiled_pdfs) >= 3:
        stitch_pdfs(compiled_pdfs[:3], "Bundle_EM_Part1_Electrostatics_Units_08_10.pdf")
    if len(compiled_pdfs) >= 7:
        stitch_pdfs(compiled_pdfs[3:7], "Bundle_EM_Part2_Magnetism_Induction_Units_11_14.pdf")
        stitch_pdfs(compiled_pdfs, "Complete_AP_Physics_C_EM_Vault_Units_08_14.pdf")


if __name__ == "__main__":
    main()