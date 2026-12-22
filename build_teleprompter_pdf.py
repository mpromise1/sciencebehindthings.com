import fitz  # PyMuPDF

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS
# Builds a clean, large-print Teleprompter PDF for all 7 Manim Video Scripts
# manim: python3 -m pip install pymupdf && python3 build_teleprompter_pdf.py
# ============================================================================

SCRIPTS = [
    (
        "VIDEO 1 • UNIT 01: KINEMATICS",
        "Displacement vs. Total Distance (Turning-Point Calculus)",
        "File: unit_01_distance_vs_displacement.py  |  Target Length: ~55 sec",
        [
            ("[0:00–0:08 | Intro & Graph Setup]",
             "One of the fastest ways to lose points on AP Physics C Kinematics is confusing net displacement with total distance traveled. Look at our particle starting at x equals 2 meters with velocity v of t equals 3t squared minus 12t plus 9."),
            ("[0:08–0:18 | Finding Turning Points]",
             "Step one is always setting velocity equal to zero to find turning points. Factoring gives t equals 1 second and t equals 3 seconds—meaning our particle reverses direction twice."),
            ("[0:18–0:32 | Watching the 3 Segments]",
             "From zero to 1 second, velocity is positive, moving the particle 4 meters forward to x equals 6. From 1 to 3 seconds, velocity turns negative, pulling it 4 meters backward to x equals 2. Finally, from 3 to 4 seconds, it moves 4 meters forward again."),
            ("[0:32–0:55 | Final Integral Takeaway]",
             "The signed integral gives net displacement—just plus 4 meters from start to finish. To get total distance, integrate the absolute value of velocity by adding the magnitude of every segment: 4 plus 4 plus 4 equals 12 meters."),
        ],
    ),
    (
        "VIDEO 2 • UNIT 02: FORCES & DRAG",
        "Linear Resistive Drag ODE & Terminal Velocity",
        "File: unit_02_linear_drag_ode.py  |  Target Length: ~55 sec",
        [
            ("[0:00–0:10 | Free-Body Diagram Setup]",
             "When a 0.40-kilogram probe falls through a fluid with linear drag F_d equals b v, constant-acceleration kinematics are completely off-limits. Look at the live free-body diagram on the left: downward gravity stays fixed at 4.0 newtons, while upward drag starts at zero."),
            ("[0:10–0:24 | Differential Equation & Separation]",
             "Writing Newton's Second Law gives m dv/dt equals mg minus bv. Separating variables and integrating from rest yields v of t equals terminal velocity v_t times 1 minus e to the negative t over tau, where the time constant tau equals m over b—0.50 seconds here."),
            ("[0:24–0:38 | The 1-Tau Milestone]",
             "At t equals one time constant—0.50 seconds—the probe reaches 63.2 percent of its 5.0 meter-per-second terminal speed, while acceleration drops to 36.8 percent of g."),
            ("[0:38–0:55 | Dynamic Equilibrium]",
             "By 5 time constants, upward drag equals downward gravity, net force hits zero, and the probe coasts smoothly at terminal velocity."),
        ],
    ),
    (
        "VIDEO 3 • UNIT 03: WORK, ENERGY & POWER",
        "Potential Energy Curves U(x), Force & Stability",
        "File: unit_03_potential_well.py  |  Target Length: ~50 sec",
        [
            ("[0:00–0:10 | Double-Well Setup]",
             "Given a potential energy curve U of x—like this quartic double well 2x to the fourth minus 16x squared plus 32—you can read force and stability directly from the graph."),
            ("[0:10–0:22 | Force & Second-Derivative Test]",
             "Conservative force is always the negative derivative: F_x equals negative dU/dx, which equals 32x minus 8x cubed. Setting force to zero gives three equilibria: x equals zero, plus 2, and minus 2 meters. Because U double-prime is positive at plus and minus 2, those valleys are stable—while x equals zero is an unstable peak."),
            ("[0:22–0:38 | Trapped Oscillation]",
             "Releasing our 0.50-kilogram bead from rest at x equals 1 meter locks total mechanical energy at 18 joules. Watch potential and kinetic energy trade back and forth between the turning points at 1.0 and 2.65 meters, hitting peak speed 8.49 meters per second at the bottom of the well."),
            ("[0:38–0:50 | Energy Barrier Rule]",
             "Because 18 joules is below the 32-joule central peak, the particle can never cross into the left well."),
        ],
    ),
    (
        "VIDEO 4 • UNIT 04: LINEAR MOMENTUM",
        "2D Glancing Elastic Collision: Lab vs. Center-of-Mass Frame",
        "File: unit_04_2d_elastic_collision.py  |  Target Length: ~50 sec",
        [
            ("[0:00–0:12 | Dual Frame Setup]",
             "Whenever two identical masses collide elastically in two dimensions with one initially at rest, they always scatter at a 90-degree angle. Let's watch why in both the laboratory frame and the center-of-mass frame."),
            ("[0:12–0:26 | Collision & Scattering]",
             "Puck A enters at 5.0 meters per second and strikes stationary Puck B off-center. In the lab frame, Puck A deflects 37 degrees north of east at 4.0 meters per second, while Puck B recoils 53 degrees south of east at 3.0 meters per second—forming an exact right angle. Meanwhile, in the center-of-mass frame moving at 2.5 meters per second, both pucks simply bounce off each other at unchanged 2.5 meter-per-second speeds."),
            ("[0:26–0:50 | Dot-Product Proof]",
             "Here's the two-line proof for your FRQs: equal-mass momentum conservation gives v_Ai equals v_Af plus v_Bf. Squaring both sides and subtracting kinetic energy conservation forces the dot product v_Af dot v_Bf to equal zero—proving the velocities are perpendicular."),
        ],
    ),
    (
        "VIDEO 5 • UNIT 05: ROTATIONAL DYNAMICS",
        "Rolling Without Slipping Race: Sphere vs. Cylinder vs. Hoop",
        "File: unit_05_rolling_race.py  |  Target Length: ~50 sec",
        [
            ("[0:00–0:10 | Race Setup]",
             "When a solid sphere, a solid cylinder, and a thin hollow hoop of the exact same mass and radius roll without slipping down an incline from rest, which one wins—and why?"),
            ("[0:10–0:24 | Energy Partition Bars]",
             "Every object starts with the same gravitational potential energy M g H, but rolling requires splitting that energy between translation and rotation. Look at the top-right bars: the solid sphere puts 71 percent of its energy into forward motion, the cylinder 67 percent, and the hollow hoop only 50 percent."),
            ("[0:24–0:38 | Running the Race]",
             "Watching the race confirms the physics: smaller rotational inertia means less energy locked up in spinning, so the solid sphere finishes first, the cylinder second, and the hoop last."),
            ("[0:38–0:50 | Final Formula Takeaway]",
             "Remember the master equation: center-of-mass acceleration equals g sine theta divided by 1 plus beta, where beta is I_cm over M R squared—completely independent of mass and radius."),
        ],
    ),
    (
        "VIDEO 6 • UNIT 06: SIMPLE HARMONIC MOTION",
        "Buoyancy Oscillator ODE & Reference Phasor Projection",
        "File: unit_06_buoyancy_phasor.py  |  Target Length: ~50 sec",
        [
            ("[0:00–0:10 | Archimedes Restoring Setup]",
             "Simple harmonic motion shows up anywhere a net restoring force is proportional to displacement—even in fluid mechanics. Here, a 2.0-kilogram cylinder floats in equilibrium where upward buoyant force balances downward weight."),
            ("[0:10–0:24 | Deriving the ODE]",
             "Push the cylinder down by distance y, and the extra displaced fluid creates a net upward restoring force equal to negative rho A g times y. Dividing by mass gives d-squared y over dt-squared equals negative omega-squared y, with omega equal to the square root of rho A g over M."),
            ("[0:24–0:38 | Phasor Circle Connection]",
             "Look at the center panel: as the green phasor dot rotates around the reference circle at constant angular speed omega, its vertical shadow tracks the cylinder's exact harmonic position y of t equals y_0 cosine omega t."),
            ("[0:38–0:50 | Period Calculation]",
             "Plugging in our values gives omega equals 11.2 radians per second and an oscillation period T of 0.562 seconds."),
        ],
    ),
    (
        "VIDEO 7 • UNIT 07: GRAVITATION & ORBITS",
        "Hohmann Transfer Ellipse, Vis-Viva & Two-Burn Delta-v",
        "File: unit_07_hohmann_transfer.py  |  Target Length: ~55 sec",
        [
            ("[0:00–0:12 | Transfer Setup]",
             "How do spacecraft move efficiently from a low circular parking orbit of radius R to a high circular orbit of radius 4R? They use a two-impulse Hohmann transfer ellipse tangent to both circles."),
            ("[0:12–0:26 | Burn 1 & Elliptical Coast]",
             "At periapsis, Burn 1 delivers a prograde delta-v boost, jumping total mechanical energy from negative G M m over 2R up to negative G M m over 5R. As the spacecraft coasts up the transfer ellipse, gravity slows it down continuously, conserving angular momentum r_p v_p equals r_a v_a."),
            ("[0:26–0:40 | Burn 2 & Circularization]",
             "At apoapsis, the spacecraft is moving too slowly to stay at 4R—so Burn 2 fires a second prograde impulse, raising orbital energy to negative G M m over 8R and locking it into the outer circular orbit."),
            ("[0:40–0:55 | Vis-Viva & Transfer Time]",
             "Every speed along the way comes straight from the vis-viva equation, and the one-way trip takes exactly half the transfer ellipse's Kepler period."),
        ],
    ),
]

doc = fitz.open()

def ascii_clean(text):
    return (
        text.replace("—", " -- ")
        .replace("–", "-")
        .replace("•", "|")
        .replace("’", "'")
        .replace("“", '"')
        .replace("”", '"')
    )

for badge, title, meta, beats in SCRIPTS:
    page = doc.new_page(width=612, height=792)  # US Letter
    # Navy header banner
    page.draw_rect(fitz.Rect(36, 36, 576, 118), color=(0.06, 0.09, 0.16), fill=(0.06, 0.09, 0.16))
    page.insert_text((50, 58), ascii_clean(badge), fontsize=10, fontname="helv", color=(0.98, 0.75, 0.14))
    page.insert_text((50, 82), ascii_clean(title), fontsize=15, fontname="helv", color=(1, 1, 1))
    page.insert_text((50, 104), ascii_clean(meta), fontsize=9.5, fontname="helv", color=(0.88, 0.91, 0.94))

    y = 148
    for cue, spoken in beats:
        # Cue header
        page.insert_text((44, y), ascii_clean(cue), fontsize=11.5, fontname="helv", color=(0.85, 0.47, 0.02))
        y += 18
        # Spoken teleprompter paragraph box
        rect = fitz.Rect(44, y, 568, y + 125)
        page.insert_textbox(
            rect,
            ascii_clean(spoken),
            fontsize=13.5,
            fontname="helv",
            color=(0.12, 0.16, 0.23),
            lineheight=1.35,
        )
        y += 135

    page.insert_text(
        (44, 762),
        "Science Behind Things • Voiceover Teleprompter Script • Read at a calm, steady pace",
        fontsize=8.5,
        fontname="helv",
        color=(0.45, 0.50, 0.58),
    )

out_pdf = "AP_Physics_C_Mechanics_Voiceover_Teleprompter.pdf"
doc.save(out_pdf)
doc.close()
print(f"Created {out_pdf} (7 large-print teleprompter pages)!")