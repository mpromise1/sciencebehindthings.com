from pathlib import Path
import fitz  # PyMuPDF

# python stitch_calculus_vaults.py

ASSETS_DIR = Path("assets")
ASSETS_DIR.mkdir(parents=True, exist_ok=True)

MASTER_PDF = "00_Calculus_Master_Covers_and_Formula_Sheets.pdf"
FREE_AB_RAW = "00_FREE_Calc_AB_Survival_Kit.pdf"
FREE_BC_RAW = "00_FREE_Calc_BC_Survival_Kit.pdf"

UNITS = {
    1: "unit_01_limits_continuity.pdf",
    2: "unit_02_differentiation_fundamentals.pdf",
    3: "unit_03_chain_implicit_inverse.pdf",
    4: "unit_04_contextual_applications.pdf",
    5: "unit_05_analytical_applications.pdf",
    6: "unit_06_integration_accumulation.pdf",
    7: "unit_07_differential_equations.pdf",
    8: "unit_08_applications_of_integration.pdf",
    9: "unit_09_parametric_polar_vectors.pdf",
    10: "unit_10_infinite_sequences_series.pdf",
}

def stitch_pdf(output_name: str, segments: list[tuple[str, list[int] | None]]):
    out_doc = fitz.open()
    for src_path, page_indices in segments:
        path = Path(src_path)
        if not path.exists():
            print(f"[SKIP] Missing source file: {src_path}")
            out_doc.close()
            return
        src_doc = fitz.open(path)
        if page_indices is None:
            out_doc.insert_pdf(src_doc)
        else:
            for p in page_indices:
                if 0 <= p < len(src_doc):
                    out_doc.insert_pdf(src_doc, from_page=p, to_page=p)
        src_doc.close()

    out_path = ASSETS_DIR / output_name
    out_doc.save(out_path)
    total_pages = len(out_doc)
    out_doc.close()
    print(f"[OK] Built {out_path} ({total_pages} pages)")

def main():
    # Page indices in 00_Calculus_Master_Covers_and_Formula_Sheets.pdf:
    # 0 = AB Master Cover, 1 = BC Master Cover, 2 = Formula Sheet P1, 3 = Formula Sheet P2

    # 1. FREE $0 LEAD MAGNETS (Cover + 2-Page Tear-Out Formula Sheets + Killers/FRQ)
    stitch_pdf(
        "00_FREE_AP_Calculus_AB_Survival_Kit.pdf",
        [
            (FREE_AB_RAW, [0]),
            (MASTER_PDF, [2, 3]),
            (FREE_AB_RAW, [1]),
        ],
    )
    stitch_pdf(
        "00_FREE_AP_Calculus_BC_Survival_Kit.pdf",
        [
            (FREE_BC_RAW, [0]),
            (MASTER_PDF, [2, 3]),
            (FREE_BC_RAW, [1]),
        ],
    )

    # 2. $49 TOPIC / SEMESTER BUNDLES
    stitch_pdf(
        "Bundle_Calc_AB_Sem1_Differentiation_Units_01_05.pdf",
        [(MASTER_PDF, [0, 2, 3])] + [(UNITS[i], None) for i in range(1, 6)],
    )
    stitch_pdf(
        "Bundle_Calc_AB_Sem2_Integration_Units_06_08.pdf",
        [(MASTER_PDF, [0, 2, 3])] + [(UNITS[i], None) for i in range(6, 9)],
    )
    stitch_pdf(
        "Bundle_Calc_BC_Exclusive_Topics_Units_06_10.pdf",
        [(MASTER_PDF, [1, 2, 3])] + [(UNITS[i], None) for i in range(6, 11)],
    )

    # 3. $99 CORE VAULTS (AB = Units 01-08, BC = Units 01-10)
    stitch_pdf(
        "Core_AP_Calculus_AB_Vault_Units_01_08.pdf",
        [(MASTER_PDF, [0, 2, 3])] + [(UNITS[i], None) for i in range(1, 9)],
    )
    stitch_pdf(
        "Core_AP_Calculus_BC_Vault_Units_01_10.pdf",
        [(MASTER_PDF, [1, 2, 3])] + [(UNITS[i], None) for i in range(1, 11)],
    )

    # 4. $299 ULTIMATE SYSTEMS (Full Vault + Diagnostic Synthesis FRQs Included)
    stitch_pdf(
        "Ultimate_AP_Calculus_AB_System_Complete.pdf",
        [(MASTER_PDF, [0, 2, 3])]
        + [(UNITS[i], None) for i in range(1, 9)]
        + [(FREE_AB_RAW, [1])],
    )
    stitch_pdf(
        "Ultimate_AP_Calculus_BC_System_Complete.pdf",
        [(MASTER_PDF, [1, 2, 3])]
        + [(UNITS[i], None) for i in range(1, 11)]
        + [(FREE_BC_RAW, [1])],
    )

if __name__ == "__main__":
    main()
