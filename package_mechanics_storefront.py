import os
import shutil
import zipfile
import fitz
from pypdf import PdfWriter

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS COMPLETE PAYHIP PACKAGER
# Bundles Phase 1 PDFs + Phase 2 Exam Bank + Phase 3 1080p60 MP4 Videos
# ============================================================================

OUT_DIR = "payhip_ready"
TIER1_DIR = os.path.join(OUT_DIR, "tier1_individual_units")
TIER2_DIR = os.path.join(OUT_DIR, "tier2_semester_bundles")
TIER3_DIR = os.path.join(OUT_DIR, "tier3_phase1_master_vault")
TIER4_DIR = os.path.join(OUT_DIR, "tier4_299_ultimate_system")
PREVIEW_DIR = os.path.join(OUT_DIR, "previews")

for folder in [TIER1_DIR, TIER2_DIR, TIER3_DIR, TIER4_DIR, PREVIEW_DIR]:
    os.makedirs(folder, exist_ok=True)

# 1. Source PDF Inventory
REQUIRED_PDFS = {
    "cover_master": "00_Master_Cover_TOC_Formula_Sheet.pdf",
    "cover_sem1": "00_Semester_1_Bundle_Cover_TOC.pdf",
    "cover_sem2": "00_Semester_2_Bundle_Cover_TOC.pdf",
    "u1": "unit_01_kinematics.pdf",
    "u2": "unit2_newtons_laws_vault.pdf",
    "u3": "unit_03_work_energy_power.pdf",
    "u4": "unit_04_momentum.pdf",
    "u5": "unit_05_rotational_dynamics.pdf",
    "u6": "unit_06_shm.pdf",
    "u7": "unit_07_gravitation.pdf",
    "mock_diag": "08_Mock_AP_Exam.pdf",
    "lab_playbook": "Lab_Design_and_Linearization_Playbook.pdf",
    "frq_bank": "FRQ_Mastery_Bank_21_Problems.pdf",
    "frq_rubrics": "FRQ_StepByStep_Solutions_and_Rubrics.pdf",
    "exam1": "Full_Length_Practice_Exam_1.pdf",
    "exam2": "Full_Length_Practice_Exam_2.pdf",
}

# 2. Source 1080p60 Manim MP4 Videos (Phase 3)
VIDEO_SOURCES = {
    "Video_Walkthroughs/01_Unit_01_Distance_vs_Displacement.mp4":
        "media/videos/unit_01_distance_vs_displacement/1080p60/Unit01DistanceVsDisplacement.mp4",
    "Video_Walkthroughs/02_Unit_02_Linear_Drag_ODE_Terminal_Velocity.mp4":
        "media/videos/unit_02_linear_drag_ode/1080p60/Unit02LinearDragODE.mp4",
    "Video_Walkthroughs/03_Unit_03_Potential_Energy_Well_Stability.mp4":
        "media/videos/unit_03_potential_well/1080p60/Unit03PotentialWell.mp4",
    "Video_Walkthroughs/04_Unit_04_2D_Glancing_Elastic_Collision.mp4":
        "media/videos/unit_04_2d_elastic_collision/1080p60/Unit04GlancingCollision.mp4",
    "Video_Walkthroughs/05_Unit_05_Rolling_Without_Slipping_Race.mp4":
        "media/videos/unit_05_rolling_race/1080p60/Unit05RollingRace.mp4",
    "Video_Walkthroughs/06_Unit_06_Buoyancy_Oscillator_Phasor_Circle.mp4":
        "media/videos/unit_06_buoyancy_phasor/1080p60/Unit06BuoyancyPhasor.mp4",
    "Video_Walkthroughs/07_Unit_07_Hohmann_Transfer_Vis_Viva.mp4":
        "media/videos/unit_07_hohmann_transfer/1080p60/Unit07HohmannTransfer.mp4",
}

missing_pdfs = [fname for fname in REQUIRED_PDFS.values() if not os.path.exists(fname)]
if missing_pdfs:
    print("WARNING — Missing PDFs:")
    for m in missing_pdfs:
        print(f"  - {m}")

missing_vids = [vpath for vpath in VIDEO_SOURCES.values() if not os.path.exists(vpath)]
if missing_vids:
    print("WARNING — Missing 1080p60 MP4 Videos:")
    for v in missing_vids:
        print(f"  - {v}")

def merge_pdfs(output_path, source_keys):
    files = [REQUIRED_PDFS[k] for k in source_keys]
    if any(not os.path.exists(f) for f in files):
        print(f"Skipped {output_path} (missing source PDFs)")
        return False
    writer = PdfWriter()
    for f in files:
        writer.append(f)
    writer.write(output_path)
    writer.close()
    print(f"Built PDF: {output_path}")
    return True

# 3. Tier 1: Individual Unit Vaults
tier1_names = {
    "u1": "AP_Physics_C_Mech_Unit_01_Kinematics_Vault.pdf",
    "u2": "AP_Physics_C_Mech_Unit_02_Forces_Dynamics_Vault.pdf",
    "u3": "AP_Physics_C_Mech_Unit_03_Work_Energy_Power_Vault.pdf",
    "u4": "AP_Physics_C_Mech_Unit_04_Momentum_COM_Vault.pdf",
    "u5": "AP_Physics_C_Mech_Unit_05_Rotational_Dynamics_Vault.pdf",
    "u6": "AP_Physics_C_Mech_Unit_06_Simple_Harmonic_Motion_Vault.pdf",
    "u7": "AP_Physics_C_Mech_Unit_07_Gravitation_Orbits_Vault.pdf",
}

for key, clean_name in tier1_names.items():
    src = REQUIRED_PDFS[key]
    if os.path.exists(src):
        shutil.copy2(src, os.path.join(TIER1_DIR, clean_name))

# 4. Tier 2: Semester 1 & Semester 2 Bundles
sem1_pdf = os.path.join(TIER2_DIR, "AP_Physics_C_Mech_Semester_1_Bundle_Units_01-04.pdf")
merge_pdfs(sem1_pdf, ["cover_sem1", "u1", "u2", "u3", "u4"])

sem2_pdf = os.path.join(TIER2_DIR, "AP_Physics_C_Mech_Semester_2_Bundle_Units_05-07_Plus_Exam.pdf")
merge_pdfs(sem2_pdf, ["cover_sem2", "u5", "u6", "u7", "mock_diag"])

# 5. Tier 3: Phase 1 Complete 7-Unit Master Vault (162 Pages)
phase1_pdf = os.path.join(TIER3_DIR, "AP_Physics_C_Mech_Complete_7-Unit_Master_Vault_162p.pdf")
merge_pdfs(phase1_pdf, ["cover_master", "u1", "u2", "u3", "u4", "u5", "u6", "u7", "mock_diag"])

# 6. Tier 4 ($299 Ultimate System — 212 Pages of PDFs + 7 HD MP4 Video Walkthroughs)
phase2_combined_pdf = os.path.join(OUT_DIR, "_temp_Phase2_Exam_Bank.pdf")
merge_pdfs(phase2_combined_pdf, ["lab_playbook", "frq_bank", "frq_rubrics", "exam1", "exam2"])

tier4_zip = os.path.join(TIER4_DIR, "AP_Physics_C_Mechanics_ULTIMATE_EXAM_PREP_SYSTEM_212p_Plus_Videos.zip")
tier4_contents = {
    "00_START_HERE_Master_Cover_and_Formula_Sheets.pdf": REQUIRED_PDFS["cover_master"],
    "01_Complete_7-Unit_Master_Vault_162_Pages.pdf": phase1_pdf,
    "02_Phase_2_Complete_Exam_Simulation_and_FRQ_Bank_50_Pages.pdf": phase2_combined_pdf,
    "Individual_Units/Unit_01_Kinematics_Vault.pdf": REQUIRED_PDFS["u1"],
    "Individual_Units/Unit_02_Forces_Dynamics_Vault.pdf": REQUIRED_PDFS["u2"],
    "Individual_Units/Unit_03_Work_Energy_Power_Vault.pdf": REQUIRED_PDFS["u3"],
    "Individual_Units/Unit_04_Momentum_COM_Vault.pdf": REQUIRED_PDFS["u4"],
    "Individual_Units/Unit_05_Rotational_Dynamics_Vault.pdf": REQUIRED_PDFS["u5"],
    "Individual_Units/Unit_06_Simple_Harmonic_Motion_Vault.pdf": REQUIRED_PDFS["u6"],
    "Individual_Units/Unit_07_Gravitation_Orbits_Vault.pdf": REQUIRED_PDFS["u7"],
    "Exam_Simulation_Bank/01_Lab_Design_and_Linearization_Playbook.pdf": REQUIRED_PDFS["lab_playbook"],
    "Exam_Simulation_Bank/02_FRQ_Mastery_Bank_21_Problems.pdf": REQUIRED_PDFS["frq_bank"],
    "Exam_Simulation_Bank/03_FRQ_StepByStep_Solutions_and_Rubrics.pdf": REQUIRED_PDFS["frq_rubrics"],
    "Exam_Simulation_Bank/04_Full_Length_Practice_Exam_1_Form_A.pdf": REQUIRED_PDFS["exam1"],
    "Exam_Simulation_Bank/05_Full_Length_Practice_Exam_2_Form_B.pdf": REQUIRED_PDFS["exam2"],
    "Exam_Simulation_Bank/06_Cumulative_CED_Diagnostic_Exam.pdf": REQUIRED_PDFS["mock_diag"],
}

# Add all available 1080p60 MP4 videos into the Tier 4 ZIP archive
for arcname, vid_path in VIDEO_SOURCES.items():
    if os.path.exists(vid_path):
        tier4_contents[arcname] = vid_path

if all(os.path.exists(src) for src in tier4_contents.values()):
    with zipfile.ZipFile(tier4_zip, "w", zipfile.ZIP_DEFLATED) as zf:
        for arcname, src in tier4_contents.items():
            zf.write(src, arcname=arcname)
    size_mb = os.path.getsize(tier4_zip) / (1024 * 1024)
    print(f"Built Tier 4 Ultimate ZIP ({size_mb:.1f} MB): {tier4_zip}")
else:
    print("Skipped Tier 4 ZIP until all missing PDFs/videos listed above are present.")

if os.path.exists(phase2_combined_pdf):
    os.remove(phase2_combined_pdf)

# 7. Render 250-DPI PNG Storefront & Pinterest Previews
preview_targets = [
    (REQUIRED_PDFS["cover_master"], [0, 1, 2, 3], "master_vault"),
    (REQUIRED_PDFS["lab_playbook"], [0, 1], "lab_playbook"),
    (REQUIRED_PDFS["frq_bank"], [0, 1], "frq_bank"),
    (REQUIRED_PDFS["exam1"], [0, 1], "practice_exam_1"),
]

for pdf_path, page_indices, prefix in preview_targets:
    if os.path.exists(pdf_path):
        doc = fitz.open(pdf_path)
        for idx in page_indices:
            if idx < len(doc):
                pix = doc.load_page(idx).get_pixmap(dpi=250)
                pix.save(os.path.join(PREVIEW_DIR, f"{prefix}_p{idx + 1}.png"))
        doc.close()

print("\nPackaging complete! Check ./payhip_ready/ for all upload-ready files.")