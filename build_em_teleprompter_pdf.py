# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: ELECTRICITY & MAGNETISM
# Builds a clean, large-print Teleprompter PDF for all 7 Manim Video Scripts
# manim: python build_em_teleprompter_pdf.py
# ============================================================================

import fitz  # PyMuPDF

def ascii_clean(text: str) -> str:
    return (
        text.replace("—", " -- ")
        .replace("–", "-")
        .replace("•", "|")
        .replace("’", "'")
        .replace("“", '"')
        .replace("”", '"')
    )

EM_SCRIPTS = [
    (
        "UNIT 08 • ELECTROSTATICS & GAUSS'S LAW",
        "Video 08: Coulomb Integrals vs. Gauss's Law Symmetry Proofs",
        "Target Length: 6–8 Min • 4 Visual Beats • AP Exam Weight: 18–23%",
        [
            (
                "[0:00 - 1:30] BEAT 1: THE 30-SECOND SETUP DECISION MATRIX",
                "Welcome to Unit 08 of the AP Physics C Electricity and Magnetism Mastery Vault. The biggest trap on the May exam is wasting ten minutes trying to force Gauss's Law onto a finite rod, a ring, or a circular disk. Remember our Golden Rule: Gauss's Law ONLY works when you have infinite planar, infinite cylindrical, or spherical symmetry. If your charge distribution has edges, immediately set up a differential Coulomb integral dE equals k dq over r squared, and cancel transverse components by symmetry before integrating."
            ),
            (
                "[1:30 - 3:30] BEAT 2: CONTINUOUS CHARGED RING & DISK DERIVATION",
                "Watch how a uniform ring of radius a and total charge Q sets up on the x-axis. Every charge element dq sits at the exact same distance r equals the square root of x squared plus a squared. By symmetry, all vertical y and z components cancel around the ring, leaving only dE_x equals dE cosine theta, where cosine theta is x over r. Factoring constants outside the integral gives E_x equals k Q x over x squared plus a squared to the three-halves power. Slicing a disk into concentric rings dq equals sigma two pi r dr and integrating from zero to R gives the famous disk field."
            ),
            (
                "[3:30 - 5:30] BEAT 3: NON-UNIFORM SPHERE GAUSS'S LAW PROOF",
                "Now let's switch to spherical symmetry with a non-uniform insulating sphere whose volume charge density varies as rho of r equals rho_0 times r over R. Inside the sphere at radius r less than R, you CANNOT multiply rho by four-thirds pi r cubed because density varies! Instead, integrate concentric spherical shells: Q_enclosed equals the integral from zero to r of rho_0 r prime over R times four pi r prime squared dr prime, which gives pi rho_0 r to the fourth over R. Setting E times four pi r squared equal to Q_enclosed over epsilon_0 yields E inside proportional to r squared."
            ),
            (
                "[5:30 - 7:00] BEAT 4: CONDUCTORS IN ELECTROSTATIC EQUILIBRIUM",
                "Finally, memorize the three conductor rules for FRQ points: first, the electric field inside any solid conductor is identically zero. Second, any excess charge resides strictly on the outer surface. Third, if a point charge plus q sits inside a hollow conducting shell, it induces minus q on the inner cavity wall so a Gaussian surface inside the metal encloses zero net charge, pushing plus q to the outer surface. Check your Unit 08 FRQ workspaces and self-grade with the Reader rubrics!"
            ),
        ],
    ),
    (
        "UNIT 09 • ELECTRIC POTENTIAL & POTENTIAL ENERGY",
        "Video 09: Scalar Superposition, Line Integrals of E & Gradients",
        "Target Length: 6–8 Min • 4 Visual Beats • AP Exam Weight: 14–17%",
        [
            (
                "[0:00 - 1:30] BEAT 1: WHY SCALAR VOLTAGE BEATS VECTOR INTEGRALS",
                "In Unit 09, we unlock the biggest time-saver in electrostatics: electric potential V is a pure scalar with zero i-hat, j-hat, or k-hat components. Instead of wrestling with vector trigonometry, you simply sum or integrate k dq over r, keeping explicit plus and minus signs on every charge. Even better, if an FRQ asks for the electric field of a charged rod or disk, computing scalar V of x first and taking minus dV dx often cuts your algebra in half."
            ),
            (
                "[1:30 - 3:30] BEAT 2: MULTI-CHARGE ASSEMBLY ENERGY & SCATTERING",
                "When assembling a system of N point charges from infinity, total electrostatic potential energy U equals the sum over all unique pairs i less than j of k q_i q_j over r_ij. Never double-count pairs: a triangle has three pairs, and a square has six pairs. For head-on Coulomb scattering, conserve mechanical energy K_initial plus U_initial equals U_final at the distance of closest approach where instantaneous velocity drops to zero."
            ),
            (
                "[3:30 - 5:30] BEAT 3: PATH INTEGRATION ACROSS SPHERICAL BOUNDARIES",
                "Whenever E of r is known from Gauss's Law, find potential using Delta V equals minus the integral from A to B of E dot dr. For a uniform insulating sphere of radius R, integrate inward from infinity to the surface to get V of R equals k Q over R. Then continue integrating from R to an interior point r less than R using E_inside equals k Q r over R cubed. Adding V of R gives V of r equals k Q over two R times three minus r squared over R squared -- peaking at one-point-five times the surface voltage at the center!"
            ),
            (
                "[5:30 - 7:00] BEAT 4: EQUIPOTENTIALS, CONNECTED SPHERES & GRADIENTS",
                "Remember that inside a hollow charged shell, E equals zero does NOT mean V equals zero -- V stays constant at k Q over R throughout the interior. When two conducting spheres of radii R_1 and R_2 are connected by a long wire, charge flows until their voltages equalize: k Q_1 over R_1 equals k Q_2 over R_2. Finally, extract electric field components from any 3D potential V(x, y, z) by taking negative partial derivatives: E_x equals minus partial V partial x."
            ),
        ],
    ),
    (
        "UNIT 10 • CONDUCTORS, CAPACITORS & DIELECTRICS",
        "Video 10: Geometry Capacitance Proofs, Energy Density & Dielectrics",
        "Target Length: 6–8 Min • 4 Visual Beats • AP Exam Weight: 14–17%",
        [
            (
                "[0:00 - 1:30] BEAT 1: THE 3-STEP UNIVERSAL CAPACITANCE RECIPE",
                "Every AP Physics C derivation of capacitance follows the exact same three-step blueprint. Step 1: assume charges plus Q and minus Q on the two conductors and use Gauss's Law to find E of r in the gap. Step 2: integrate E of r across the gap to find the positive potential difference Delta V. Step 3: divide C equals Q over Delta V. Notice that Q always cancels out, proving capacitance depends strictly on geometry and dielectric constant kappa."
            ),
            (
                "[1:30 - 3:30] BEAT 2: PARALLEL, CYLINDRICAL & SPHERICAL PROOFS",
                "Applying that three-step recipe gives C equals epsilon_0 A over d for parallel plates, two pi epsilon_0 L over natural log of b over a for a coaxial cylindrical cable, and four pi epsilon_0 a b over b minus a for concentric spherical shells. When reducing capacitor networks, remember that series capacitors share the exact same charge Q and add reciprocally, while parallel capacitors share the exact same voltage Delta V and add directly."
            ),
            (
                "[3:30 - 5:30] BEAT 3: BATTERY-CONNECTED VS. ISOLATED DIELECTRIC TRAP",
                "Before answering any question about sliding a dielectric slab into a capacitor, circle whether the battery is CONNECTED or DISCONNECTED. If disconnected, charge Q_0 is locked constant: inserting dielectric kappa multiplies C by kappa and divides Delta V, E, and stored energy U equals Q_0 squared over two C all by kappa. If the battery stays connected, voltage V_0 is locked constant: E equals V_0 over d stays unchanged, while the battery pumps extra charge onto the plates so stored energy U equals one-half C V_0 squared increases by factor kappa!"
            ),
            (
                "[5:30 - 7:00] BEAT 4: SPLIT DIELECTRIC SLABS & FIELD ENERGY DENSITY",
                "Watch how split dielectrics map to circuits: side-by-side area splits share the same voltage and add in PARALLEL, whereas stacked thickness layers force the same flux through both layers and add in SERIES. And whenever an FRQ asks for energy stored in a non-uniform electric field, integrate volumetric energy density u_E equals one-half kappa epsilon_0 E squared over the volume of the gap."
            ),
        ],
    ),
    (
        "UNIT 11 • ELECTRIC CIRCUITS & RC ODEs",
        "Video 11: Resistivity Integrals, Kirchhoff Loops & RC Transients",
        "Target Length: 6–8 Min • 4 Visual Beats • AP Exam Weight: 17–23%",
        [
            (
                "[0:00 - 1:30] BEAT 1: NON-UNIFORM RESISTIVITY & INTERNAL RESISTANCE",
                "Unit 11 accounts for roughly one-fifth of the entire E&M exam. When a conductor has varying cross-sectional area A(x) or varying resistivity rho(x), slice it perpendicular to current flow into thin series disks and integrate dR equals rho(x) dx over A(x). For a real battery with EMF epsilon and internal resistance r, terminal voltage drops to epsilon minus I r when supplying current, and maximum power epsilon squared over four r transfers to an external load when R equals r."
            ),
            (
                "[1:30 - 3:30] BEAT 2: KIRCHHOFF'S JUNCTION & LOOP SIGN DISCIPLINE",
                "On multi-battery networks that cannot reduce to series and parallel, assign fixed branch current arrows first and write N minus 1 junction equations. Around each closed loop, add plus epsilon when crossing a battery from minus to plus, and subtract I R when traversing a resistor in the direction of your assumed current. Never flip your arrows mid-problem -- if a current solves to a negative number, its magnitude is exact and true flow simply points the opposite way."
            ),
            (
                "[3:30 - 5:30] BEAT 3: RC CHARGING & DISCHARGING DIFFERENTIAL EQUATIONS",
                "To derive capacitor charge q(t) from first principles, write Kirchhoff's Loop Rule: epsilon minus i R minus q over C equals zero. Substitute i equals dq dt, separate variables, and integrate from zero to q(t) to get q(t) equals C epsilon times one minus e to the minus t over tau, where tau equals R C. Notice that during charging, the battery supplies C epsilon squared of energy, half stores in the capacitor, and half dissipates as Joule heat in the resistor."
            ),
            (
                "[5:30 - 7:00] BEAT 4: THE GOLDEN RULE OF RC SWITCH STATES",
                "Memorize the two boundary limits of an initially uncharged capacitor: at t equals zero-plus the instant a switch closes, q equals zero so Delta V_C equals zero -- the uncharged capacitor acts like an ideal short-circuit wire. At t approaching infinity in steady state, dq dt equals zero so zero current enters the capacitor branch -- it acts like an open break in the wire!"
            ),
        ],
    ),
    (
        "UNIT 12 • MAGNETIC FIELDS, BIOT-SAVART & AMPERE'S LAW",
        "Video 12: Lorentz Cross Products, Biot-Savart Integrals & Ampere Proofs",
        "Target Length: 6–8 Min • 4 Visual Beats • AP Exam Weight: 17–23%",
        [
            (
                "[0:00 - 1:30] BEAT 1: LORENTZ FORCE, ZERO WORK & CYCLOTRON ORBITS",
                "Welcome to Unit 12: Magnetostatics. Because the magnetic Lorentz force F_B equals q times v cross B is always perpendicular to velocity v, a static magnetic field does ZERO work and never changes a particle's speed or kinetic energy -- it only curves direction. Setting q v B equal to m v squared over R gives cyclotron radius R equals m v over q B and period T equals two pi m over q B, completely independent of speed. And always flip your Right-Hand Rule 180 degrees for negatively charged electrons!"
            ),
            (
                "[1:30 - 3:30] BEAT 2: BIOT-SAVART LAW FOR WIRES, ARCS & RINGS",
                "Just like Gauss's Law in electrostatics, Ampere's Law fails for finite wires, curved arcs, and single loops -- those always require the Biot-Savart Law: dB equals mu_0 I over four pi times dl cross r-hat over r squared. At the center of a circular arc of radius R and angle phi in radians, B equals mu_0 I phi over four pi R. On the central axis of a circular loop of radius a, transverse components cancel to yield B_x equals mu_0 I a squared over two times x squared plus a squared to the three-halves power."
            ),
            (
                "[3:30 - 5:30] BEAT 3: AMPERE'S LAW SYMMETRY PROOFS & NON-UNIFORM J(r)",
                "For infinite straight cylinders, ideal solenoids, and toroids, apply Ampere's Law: the closed line integral of B dot dl equals mu_0 I_enclosed. If a thick wire of radius R has non-uniform current density J(r), integrate concentric rings I_enclosed equals the integral from zero to r of J(r prime) two pi r prime dr prime before dividing by two pi r. For an ideal solenoid, B equals mu_0 n I inside; for a toroid, B equals mu_0 N I over two pi r inside the core."
            ),
            (
                "[5:30 - 7:00] BEAT 4: PARALLEL WIRE FORCES & MAGNETIC DIPOLE TORQUE",
                "Remember that parallel currents ATTRACT while antiparallel currents REPEL with force per unit length mu_0 I_1 I_2 over two pi d. And for a closed current loop of N turns and area A in a uniform magnetic field, net force is zero while magnetic torque equals mu cross B, where dipole moment mu equals N I A."
            ),
        ],
    ),
    (
        "UNIT 13 • ELECTROMAGNETIC INDUCTION & INDUCTORS",
        "Video 13: Faraday's Law, Lenz's Law, Motional EMF & RL Transients",
        "Target Length: 6–8 Min • 4 Visual Beats • AP Exam Weight: 14–20%",
        [
            (
                "[0:00 - 1:30] BEAT 1: FARADAY'S LAW & THE 3-STEP LENZ DIRECTION PROTOCOL",
                "In Unit 13, changing magnetic flux induces electromotive force via Faraday's Law: epsilon equals minus N d Phi_B dt. Never guess the induced current direction -- use our three-step Lenz's Law protocol: first, identify the existing external field direction. Second, check if flux magnitude is increasing or decreasing: if increasing, induced B points OPPOSITE to fight the growth; if decreasing, induced B points in the SAME direction to prop it up. Third, point your right thumb along induced B and curl your fingers."
            ),
            (
                "[1:30 - 3:30] BEAT 2: MOTIONAL EMF & SLIDING-RAIL DIFFERENTIAL EQUATIONS",
                "When a conducting bar of length L slides at speed v across rails in uniform field B, motional EMF is epsilon equals B L v, driving current I equals B L v over R and creating a magnetic braking force F_B equals B squared L squared v over R opposing velocity. On frictionless horizontal rails, Newton's Second Law gives exponential speed decay v(t) equals v_0 e to the minus B squared L squared t over m R, converting 100 percent of initial kinetic energy into Joule heat."
            ),
            (
                "[3:30 - 5:30] BEAT 3: INDUCED NON-CONSERVATIVE ELECTRIC FIELDS & INDUCTANCE",
                "A time-varying magnetic field inside a solenoid of radius R generates a curly, non-conservative electric field in empty space via the closed loop integral of E dot dl equals minus d Phi_B dt. Inside r less than R, E grows linearly as r over two times dB dt; outside r greater than R where B is zero, E still exists and decays as R squared over two r times dB dt! Dividing total flux linkage N Phi_B by current I gives self-inductance L, with stored magnetic energy U_L equals one-half L I squared."
            ),
            (
                "[5:30 - 7:00] BEAT 4: RL CIRCUITS -- OPPOSITE OF CAPACITORS!",
                "Finally, lock in the Golden Rule of RL circuits: an ideal inductor opposes sudden changes in current! At t equals zero-plus the instant a switch closes, i_L equals zero so the inductor acts like an OPEN BREAK. At t approaching infinity in steady state, di dt equals zero so V_L equals zero -- the ideal inductor acts like a zero-resistance SHORT-CIRCUIT WIRE with time constant tau_L equals L over R."
            ),
        ],
    ),
    (
        "UNIT 14 • LC/RLC OSCILLATIONS & MAXWELL'S EQUATIONS",
        "Video 14: Harmonic Oscillators, Displacement Current & Maxwell Unification",
        "Target Length: 6–8 Min • 4 Visual Beats • Capstone Synthesis Unit",
        [
            (
                "[0:00 - 1:30] BEAT 1: THE MECHANICS-TO-ELECTROMAGNETISM SHM ANALOGY",
                "Welcome to Unit 14, the capstone of AP Physics C Electricity and Magnetism. Every ideal LC and damped RLC circuit is mathematically identical to a Mechanics mass-spring-damper oscillator: charge q maps to position x, current i maps to velocity v, inductance L maps to mass m, inverse capacitance one over C maps to spring constant k, and resistance R maps to damping b. That means natural angular frequency is immediately omega_0 equals one over the square root of L C!"
            ),
            (
                "[1:30 - 3:30] BEAT 2: IDEAL LC ENERGY SLOSHING & DAMPED RLC REGIMES",
                "In an ideal LC loop, total energy U equals q squared over two C plus one-half L i squared sloshes back and forth without loss. Electric and magnetic energies are equal when charge drops to Q_0 over the square root of two at one-eighth of a period. Adding resistance R produces damped oscillations with envelope e to the minus R t over two L, reaching critical damping at R_crit equals two times the square root of L over C."
            ),
            (
                "[3:30 - 5:30] BEAT 3: MAXWELL'S DISPLACEMENT CURRENT INSIDE A CAPACITOR",
                "Inside a charging circular parallel-plate capacitor of radius R, conduction current I_C is zero across the air gap, yet changing electric flux creates Maxwell's displacement current I_D equals epsilon_0 d Phi_E dt, which equals I_C in the wires! Applying the Ampere-Maxwell Law to a circle of radius r less than R encloses fraction r squared over R squared of I_D, so magnetic field B(r) grows linearly as mu_0 I_D r over two pi R squared."
            ),
            (
                "[5:30 - 7:00] BEAT 4: ALL FOUR UNIFIED MAXWELL'S EQUATIONS & SPEED OF LIGHT",
                "Together, Gauss's Law for Electricity, Gauss's Law for Magnetism, Faraday's Law, and the Ampere-Maxwell Law form the four pillars of classical electromagnetism -- predicting transverse electromagnetic waves traveling in vacuum at c equals one over the square root of mu_0 epsilon_0, or three point zero zero times ten to the eighth meters per second. Congratulations on completing all 14 units of AP Physics C!"
            ),
        ],
    ),
]

def main():
    doc = fitz.open()
    for badge, title, meta, beats in EM_SCRIPTS:
        page = doc.new_page(width=612, height=792)
        page.draw_rect(fitz.Rect(36, 36, 576, 114), color=(0.06, 0.09, 0.16), fill=(0.06, 0.09, 0.16))
        page.insert_text((50, 56), ascii_clean(badge), fontsize=10, fontname="helv", color=(0.22, 0.74, 0.97))
        page.insert_text((50, 80), ascii_clean(title), fontsize=14, fontname="helv", color=(1, 1, 1))
        page.insert_text((50, 102), ascii_clean(meta), fontsize=9.5, fontname="helv", color=(0.88, 0.91, 0.94))

        y = 138
        for cue, spoken in beats:
            page.insert_text((44, y), ascii_clean(cue), fontsize=11, fontname="helv", color=(0.85, 0.47, 0.02))
            y += 16
            rect = fitz.Rect(44, y, 568, y + 135)
            overflow = page.insert_textbox(
                rect,
                ascii_clean(spoken),
                fontsize=11.5,
                fontname="helv",
                color=(0.12, 0.16, 0.23),
                lineheight=1.25,
            )
            if overflow < 0:
                print(f"[WARN] Text overflow on {badge} -> {cue}")
            y += 142

    out_path = "assets/AP_Physics_C_EM_Voiceover_Teleprompter.pdf"
    doc.save(out_path)
    doc.close()
    print(f"Saved complete ASCII teleprompter PDF -> {out_path}")

if __name__ == "__main__":
    main()
