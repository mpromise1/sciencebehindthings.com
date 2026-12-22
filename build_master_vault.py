import os
from pypdf import PdfWriter

vault_sections = [
    ("00_Cover_and_Start_Here.pdf", "Cover & Start Here Roadmap"),
    ("ap_physics_vault.pdf", "Units 1–3 Mastery Vault & Kinematics Cheat Sheet"),
    ("AP_Physics_C_Unit_4_Momentum_Study_Guide.pdf", "Unit 4: Linear Momentum & Center of Mass"),
    ("unit5_studyguide.pdf", "Unit 5: Torque & Rotational Dynamics"),
    ("unit6_study_guide.pdf", "Unit 6: Oscillations & Simple Harmonic Motion"),
    ("unit7_study_guide.pdf", "Unit 7: Universal Gravitation & Orbital Mechanics"),
    ("08_FRQ_Mastery_Bank.pdf", "21-Problem FRQ Mastery Bank & Scoring Rubrics"),
]

missing = [f for f, _ in vault_sections if not os.path.exists(f)]
if missing:
    print("Missing files:", missing)
    raise SystemExit(1)

writer = PdfWriter()

for filename, bookmark_title in vault_sections:
    start_page = len(writer.pages) + 1
    writer.append(filename, outline_item=bookmark_title)
    end_page = len(writer.pages)
    print(f"Added: {bookmark_title} (Pages {start_page}-{end_page})")

output_pdf = "AP_Physics_C_Mechanics_Master_Vault.pdf"
with open(output_pdf, "wb") as out_file:
    writer.write(out_file)

print(f"\nSUCCESS! Built '{output_pdf}' ({len(writer.pages)} total pages).")
