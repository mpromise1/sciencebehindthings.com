import os
import subprocess

# ============================================================================
# SCIENCE BEHIND THINGS — FFMPEG VOICEOVER & MANIM MP4 MERGER
# Combines voiceovers/unit_0X.m4a with 1080p60 Manim renders
# ============================================================================

AUDIO_DIR = "voiceovers"
AUDIO_EXT = ".m4a"  # Change to ".mp3" or ".wav" if needed
OUT_DIR = "payhip_ready/tier4_299_ultimate_system/Video_Walkthroughs"

os.makedirs(AUDIO_DIR, exist_ok=True)
os.makedirs(OUT_DIR, exist_ok=True)

VIDEOS = [
    (
        "unit_01",
        "media/videos/unit_01_distance_vs_displacement/1080p60/Unit01DistanceVsDisplacement.mp4",
        "01_Unit_01_Distance_vs_Displacement.mp4",
    ),
    (
        "unit_02",
        "media/videos/unit_02_linear_drag_ode/1080p60/Unit02LinearDragODE.mp4",
        "02_Unit_02_Linear_Drag_ODE_Terminal_Velocity.mp4",
    ),
    (
        "unit_03",
        "media/videos/unit_03_potential_well/1080p60/Unit03PotentialWell.mp4",
        "03_Unit_03_Potential_Energy_Well_Stability.mp4",
    ),
    (
        "unit_04",
        "media/videos/unit_04_2d_elastic_collision/1080p60/Unit04GlancingCollision.mp4",
        "04_Unit_04_2D_Glancing_Elastic_Collision.mp4",
    ),
    (
        "unit_05",
        "media/videos/unit_05_rolling_race/1080p60/Unit05RollingRace.mp4",
        "05_Unit_05_Rolling_Without_Slipping_Race.mp4",
    ),
    (
        "unit_06",
        "media/videos/unit_06_buoyancy_phasor/1080p60/Unit06BuoyancyPhasor.mp4",
        "06_Unit_06_Buoyancy_Oscillator_Phasor_Circle.mp4",
    ),
    (
        "unit_07",
        "media/videos/unit_07_hohmann_transfer/1080p60/Unit07HohmannTransfer.mp4",
        "07_Unit_07_Hohmann_Transfer_Vis_Viva.mp4",
    ),
]

for slug, vid_path, out_name in VIDEOS:
    audio_path = os.path.join(AUDIO_DIR, f"{slug}{AUDIO_EXT}")
    out_path = os.path.join(OUT_DIR, out_name)

    if not os.path.exists(vid_path):
        print(f"Skipping {slug}: missing video {vid_path}")
        continue
    if not os.path.exists(audio_path):
        print(f"Skipping {slug}: missing audio {audio_path}")
        continue

    # -tpad pads the final video frame if your voiceover runs slightly longer than the animation
    cmd = [
        "ffmpeg",
        "-y",
        "-i", vid_path,
        "-i", audio_path,
        "-filter_complex", "[0:v]tpad=stop_mode=clone:stop_duration=2[v]",
        "-map", "[v]",
        "-map", "1:a",
        "-c:v", "libx264",
        "-crf", "18",
        "-pix_fmt", "yuv420p",
        "-c:a", "aac",
        "-b:a", "192k",
        "-shortest",
        out_path,
    ]
    subprocess.run(cmd, check=True)
    print(f"Merged narrated video: {out_path}")

print("\nDone! All narrated 1080p60 MP4 walkthroughs are saved in:")
print(f"  {OUT_DIR}")