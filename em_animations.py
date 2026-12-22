from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: E&M MANIM ANIMATION SUITE (UNITS 08–14)
# Render command: manim -qh em_animations.py Unit08GaussSphere
# python build_em_teleprompter_pdf.py
# ============================================================================

NAVY_BG = "#0F172A"
GOLD_ACCENT = "#F59E0B"
CYAN_ACCENT = "#38BDF8"
SLATE_LIGHT = "#E2E8F0"

def make_header(unit_tag: str, title_text: str) -> VGroup:
    tag = Text(unit_tag, font="Inter", weight=BOLD, font_size=18, color=GOLD_ACCENT)
    title = Text(title_text, font="Inter", weight=BOLD, font_size=28, color=WHITE)
    header = VGroup(tag, title).arrange(DOWN, aligned_edge=LEFT, buff=0.12)
    header.to_corner(UL, buff=0.45)
    return header


# ============================================================================
# SCENE 1 (UNIT 08): NON-UNIFORM INSULATING SPHERE & GAUSSIAN SURFACE EXPANSION
# ============================================================================
class Unit08GaussSphere(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 08 • ELECTROSTATICS & GAUSS'S LAW", "Non-Uniform Sphere: E(r) Inside vs. Outside")
        self.play(FadeIn(header))

        # Left: Insulating sphere + expanding Gaussian sphere
        sphere = Circle(radius=1.8, color=CYAN_ACCENT, fill_opacity=0.22, stroke_width=3).shift(LEFT * 3.2 + DOWN * 0.3)
        sphere_lbl = MathTex(r"R,\ \rho(r)=\rho_0(r/R)", font_size=24, color=SLATE_LIGHT).next_to(sphere, DOWN, buff=0.25)

        r_tracker = ValueTracker(0.5)
        gauss_circle = always_redraw(
            lambda: DashedVMobject(
                Circle(radius=r_tracker.get_value(), color=GOLD_ACCENT, stroke_width=3).move_to(sphere.get_center()),
                num_dashes=28,
            )
        )
        r_label = always_redraw(
            lambda: MathTex(
                f"r = {r_tracker.get_value()/1.8:.2f}R", font_size=24, color=GOLD_ACCENT
            ).next_to(gauss_circle, UP, buff=0.15)
        )

        # Right: E(r) vs r plot (r^2 inside, 1/r^2 outside)
        axes = Axes(
            x_range=[0, 2.2, 0.5],
            y_range=[0, 1.3, 0.5],
            x_length=5.2,
            y_length=3.6,
            axis_config={"color": SLATE_LIGHT, "include_tip": True},
        ).shift(RIGHT * 2.8 + DOWN * 0.4)
        x_lbl = axes.get_x_axis_label(MathTex("r/R", font_size=24))
        y_lbl = axes.get_y_axis_label(MathTex("E(r)", font_size=24))

        e_in = axes.plot(lambda x: x**2, x_range=[0, 1], color=CYAN_ACCENT, stroke_width=4)
        e_out = axes.plot(lambda x: 1 / (x**2), x_range=[1, 2.1], color=GOLD_ACCENT, stroke_width=4)
        eq_in = MathTex(r"E_{\text{in}} \propto r^2", font_size=26, color=CYAN_ACCENT).move_to(axes.c2p(0.45, 0.75))
        eq_out = MathTex(r"E_{\text{out}} \propto 1/r^2", font_size=26, color=GOLD_ACCENT).move_to(axes.c2p(1.65, 0.75))

        self.play(Create(sphere), Write(sphere_lbl), Create(axes), Write(x_lbl), Write(y_lbl))
        self.add(gauss_circle, r_label)
        self.play(r_tracker.animate.set_value(1.8), Create(e_in), Write(eq_in), run_time=3)
        self.play(r_tracker.animate.set_value(2.6), Create(e_out), Write(eq_out), run_time=3)
        self.wait(1.5)


# ============================================================================
# SCENE 2 (UNIT 09): ELECTRIC POTENTIAL V(r) & FIELD E(r) ACROSS A UNIFORM SPHERE
# ============================================================================
class Unit09PotentialProfile(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 09 • ELECTRIC POTENTIAL & ENERGY", "Potential Profile V(r) = -∫ E · dr Across a Sphere")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 3.0, 1.0],
            y_range=[0, 1.7, 0.5],
            x_length=7.8,
            y_length=4.2,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 0.6)
        x_lbl = axes.get_x_axis_label(MathTex("r / R", font_size=26))
        y_lbl = axes.get_y_axis_label(MathTex("V(r) / V_R", font_size=26))

        v_in = axes.plot(lambda x: 0.5 * (3 - x**2), x_range=[0, 1], color=GOLD_ACCENT, stroke_width=4.5)
        v_out = axes.plot(lambda x: 1.0 / x, x_range=[1, 2.9], color=CYAN_ACCENT, stroke_width=4.5)

        center_dot = Dot(axes.c2p(0, 1.5), color=GOLD_ACCENT)
        center_lbl = MathTex(r"V(0) = \frac{3kQ}{2R} = 1.5 V_R", font_size=24, color=GOLD_ACCENT).move_to(axes.c2p(0.75, 1.58))
        surf_dot = Dot(axes.c2p(1, 1.0), color=WHITE)
        surf_lbl = MathTex(r"V(R) = \frac{kQ}{R}", font_size=25, color=CYAN_ACCENT).next_to(surf_dot, UR, buff=0.15)
        grad_note = MathTex(r"E_r = -\frac{dV}{dr}", font_size=28, color=SLATE_LIGHT).to_corner(UR, buff=0.6)

        self.play(Create(axes), Write(x_lbl), Write(y_lbl), Write(grad_note))
        self.play(Create(v_in), FadeIn(center_dot), Write(center_lbl), run_time=2.5)
        self.play(Create(v_out), FadeIn(surf_dot), Write(surf_lbl), run_time=2.5)
        self.wait(1.5)


# ============================================================================
# SCENE 3 (UNIT 10): DIELECTRIC SLAB INSERTION (ISOLATED VS. BATTERY-CONNECTED)
# ============================================================================
class Unit10DielectricInsert(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 10 • CAPACITORS & DIELECTRICS", "Dielectric Insertion (κ = 3): Isolated vs. Connected")
        self.play(FadeIn(header))

        top_plate = Rectangle(width=3.6, height=0.22, color=SLATE_LIGHT, fill_opacity=0.9).shift(LEFT * 3.2 + UP * 0.8)
        bot_plate = Rectangle(width=3.6, height=0.22, color=SLATE_LIGHT, fill_opacity=0.9).shift(LEFT * 3.2 + DOWN * 1.2)
        slab = Rectangle(width=3.5, height=1.72, color=CYAN_ACCENT, fill_opacity=0.35, stroke_width=2).shift(LEFT * 7.5 + DOWN * 0.2)
        slab_lbl = MathTex(r"\kappa = 3", font_size=28, color=WHITE).move_to(slab.get_center())
        slab_group = VGroup(slab, slab_lbl)

        table_box = VGroup(
            MathTex(r"\text{Isolated } (Q = Q_0 \text{ Fixed}):", font_size=25, color=GOLD_ACCENT),
            MathTex(r"C \to \kappa C_0,\quad \Delta V \to \Delta V_0 / \kappa,\quad U \to U_0 / \kappa", font_size=23, color=SLATE_LIGHT),
            MathTex(r"\text{Battery Connected } (\Delta V = V_0 \text{ Fixed}):", font_size=25, color=CYAN_ACCENT),
            MathTex(r"C \to \kappa C_0,\quad Q \to \kappa Q_0,\quad U \to \kappa U_0", font_size=23, color=SLATE_LIGHT),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.32).shift(RIGHT * 2.5 + DOWN * 0.2)

        self.play(FadeIn(top_plate), FadeIn(bot_plate), FadeIn(slab_group))
        self.play(slab_group.animate.shift(RIGHT * 4.3), run_time=2.5)
        self.play(Write(table_box), run_time=2.5)
        self.wait(1.5)

# ============================================================================
# SCENE 4 (UNIT 11): RC CHARGING q(t) & i(t) EXPONENTIAL TRANSIENTS
# ============================================================================
class Unit11RCTransient(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 11 • ELECTRIC CIRCUITS & RC ODEs", "RC Charging Curves: q(t) and i(t) = dq/dt")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 5.2, 1.0],
            y_range=[0, 1.2, 0.5],
            x_length=7.5,
            y_length=4.0,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 0.8)
        x_lbl = axes.get_x_axis_label(MathTex(r"t / \tau", font_size=26))

        q_curve = axes.plot(lambda t: 1 - np.exp(-t), x_range=[0, 5], color=GOLD_ACCENT, stroke_width=4.5)
        i_curve = axes.plot(lambda t: np.exp(-t), x_range=[0, 5], color=CYAN_ACCENT, stroke_width=4.5)

        q_lbl = MathTex(r"q(t) = C\varepsilon(1 - e^{-t/\tau})", font_size=25, color=GOLD_ACCENT).move_to(axes.c2p(3.2, 1.12))
        i_lbl = MathTex(r"i(t) = \frac{\varepsilon}{R}e^{-t/\tau}", font_size=25, color=CYAN_ACCENT).move_to(axes.c2p(2.7, 0.52))
        tau_line = DashedLine(axes.c2p(1, 0), axes.c2p(1, 0.632), color=WHITE)
        tau_txt = MathTex(r"t = \tau:\ 63.2\%\ Q_{\max}", font_size=22, color=WHITE).move_to(axes.c2p(1.15, 0.96))

        self.play(Create(axes), Write(x_lbl))
        self.play(Create(q_curve), Write(q_lbl), Create(i_curve), Write(i_lbl), run_time=3)
        self.play(Create(tau_line), Write(tau_txt))
        self.wait(1.5)


# ============================================================================
# SCENE 5 (UNIT 12): AMPERE'S LAW COAXIAL CABLE B(r) PROFILE
# ============================================================================
class Unit12AmpereCylinder(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 12 • MAGNETISM & AMPERE'S LAW", "Thick Wire + Return Sheath: B(r) via Ampere's Law")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 3.0, 1.0],
            y_range=[0, 1.3, 0.5],
            x_length=7.6,
            y_length=4.0,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 0.7)
        x_lbl = axes.get_x_axis_label(MathTex("r / R_1", font_size=26))
        y_lbl = axes.get_y_axis_label(MathTex("B(r)", font_size=26))

        b_in = axes.plot(lambda x: x, x_range=[0, 1], color=GOLD_ACCENT, stroke_width=4.5)
        b_mid = axes.plot(lambda x: 1.0 / x, x_range=[1, 2], color=CYAN_ACCENT, stroke_width=4.5)
        b_out = axes.plot(lambda x: 0, x_range=[2, 2.9], color=RED_C, stroke_width=4.5)

        lbl_in = MathTex(r"B \propto r", font_size=24, color=GOLD_ACCENT).move_to(axes.c2p(0.45, 0.75))
        lbl_mid = MathTex(r"B = \frac{\mu_0 I_0}{2\pi r}", font_size=24, color=CYAN_ACCENT).move_to(axes.c2p(1.55, 0.88))
        lbl_out = MathTex(r"I_{\text{enc}} = 0 \Rightarrow B = 0\ (r > R_2)", font_size=23, color=RED_C).move_to(axes.c2p(2.35, 0.28))

        self.play(Create(axes), Write(x_lbl), Write(y_lbl))
        self.play(Create(b_in), Write(lbl_in), run_time=2)
        self.play(Create(b_mid), Write(lbl_mid), run_time=2)
        self.play(Create(b_out), Write(lbl_out), run_time=1.5)
        self.wait(1.5)


# ============================================================================
# SCENE 6 (UNIT 13): SLIDING MOTIONAL EMF RAIL & BRAKING DECAY
# ============================================================================
class Unit13LenzSlidingRail(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 13 • ELECTROMAGNETIC INDUCTION", "Motional EMF Rail: Braking Force F_B = B²L²v / R")
        self.play(FadeIn(header))

        top_rail = Line(LEFT * 5.0 + UP * 0.7, RIGHT * 0.5 + UP * 0.7, color=SLATE_LIGHT, stroke_width=4)
        bot_rail = Line(LEFT * 5.0 + DOWN * 1.1, RIGHT * 0.5 + DOWN * 1.1, color=SLATE_LIGHT, stroke_width=4)
        resistor = Rectangle(width=0.35, height=1.8, color=GOLD_ACCENT, fill_opacity=0.3).move_to(LEFT * 5.0 + DOWN * 0.2)
        r_lbl = MathTex("R", font_size=26, color=GOLD_ACCENT).next_to(resistor, LEFT, buff=0.15)

        bar = Rectangle(width=0.22, height=2.1, color=CYAN_ACCENT, fill_opacity=0.85).move_to(LEFT * 3.8 + DOWN * 0.2)
        v_arrow = Arrow(bar.get_right(), bar.get_right() + RIGHT * 1.1, color=GOLD_ACCENT, buff=0.05)
        f_arrow = Arrow(bar.get_left(), bar.get_left() + LEFT * 0.9, color=RED_C, buff=0.05)
        bar_grp = VGroup(bar, v_arrow, f_arrow)

        eqs = VGroup(
            MathTex(r"|\varepsilon| = BLv,\quad I = \frac{BLv}{R}", font_size=25, color=CYAN_ACCENT),
            MathTex(r"m\frac{dv}{dt} = -\frac{B^2 L^2}{R} v", font_size=26, color=GOLD_ACCENT),
            MathTex(r"v(t) = v_0 e^{-(B^2 L^2 / mR)t}", font_size=26, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).shift(RIGHT * 3.2 + DOWN * 0.2)

        self.play(Create(top_rail), Create(bot_rail), FadeIn(resistor), Write(r_lbl), FadeIn(bar_grp))
        self.play(bar_grp.animate.shift(RIGHT * 3.0), Write(eqs), run_time=3.5, rate_func=rate_functions.ease_out_expo)
        self.wait(1.5)


# ============================================================================
# SCENE 7 (UNIT 14): IDEAL LC ENERGY SLOSHING & MAXWELL DISPLACEMENT CURRENT
# ============================================================================
class Unit14LCMaxwell(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 14 • LC OSCILLATIONS & MAXWELL'S EQUATIONS", "LC Energy Conservation: U_C(t) + U_L(t) = Constant")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 6.4, 1.57],
            y_range=[0, 1.2, 0.5],
            x_length=7.6,
            y_length=3.9,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 0.6)
        x_lbl = axes.get_x_axis_label(MathTex(r"\omega_0 t", font_size=26))

        uc_curve = axes.plot(lambda t: np.cos(t) ** 2, x_range=[0, 2 * np.pi], color=GOLD_ACCENT, stroke_width=4)
        ul_curve = axes.plot(lambda t: np.sin(t) ** 2, x_range=[0, 2 * np.pi], color=CYAN_ACCENT, stroke_width=4)
        tot_line = DashedLine(axes.c2p(0, 1.0), axes.c2p(2 * np.pi, 1.0), color=WHITE)

        lbl_uc = MathTex(r"U_C(t) = \frac{Q_0^2}{2C}\cos^2(\omega_0 t)", font_size=23, color=GOLD_ACCENT).to_corner(UR, buff=0.55)
        lbl_ul = MathTex(r"U_L(t) = \frac{Q_0^2}{2C}\sin^2(\omega_0 t)", font_size=23, color=CYAN_ACCENT).next_to(lbl_uc, DOWN, aligned_edge=LEFT, buff=0.18)
        lbl_c = MathTex(r"c = \frac{1}{\sqrt{\mu_0 \varepsilon_0}} = 3.00 \times 10^8\ \text{m/s}", font_size=24, color=WHITE).next_to(lbl_ul, DOWN, aligned_edge=LEFT, buff=0.25)

        self.play(Create(axes), Write(x_lbl), Create(tot_line))
        self.play(Create(uc_curve), Write(lbl_uc), Create(ul_curve), Write(lbl_ul), run_time=3)
        self.play(Write(lbl_c))
        self.wait(1.5)
