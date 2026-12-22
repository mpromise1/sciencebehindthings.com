from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 07)
# Video 7: Hohmann Transfer Ellipse, Two-Burn Delta-v & Vis-Viva Mechanics
# Render: manim -pqh unit_07_hohmann_transfer.py Unit07HohmannTransfer
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
BLUE_INNER = "#38BDF8"
GREEN_OUTER = "#10B981"
RED_BURN = "#EF4444"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"

config.background_color = NAVY_BG

class Unit07HohmannTransfer(Scene):
    def construct(self):
        # Orbital geometry in scene units:
        # Inner circular orbit r1 = R -> 0.65 units
        # Outer circular orbit r2 = 4R -> 2.60 units
        # Transfer ellipse: a = 2.5R -> 1.625 units, c = 1.5R -> 0.975 units, b = 2R -> 1.30 units
        r1 = 0.48
        r2 = 1.85
        a_trans = 0.5 * (r1 + r2)         # 1.165
        c_trans = 0.5 * (r2 - r1)         # 0.685
        b_trans = np.sqrt(r1 * r2)        # 0.942

        # --------------------------------------------------------------------
        # 1. HEADER BANNER
        # --------------------------------------------------------------------
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 07: GRAVITATION & ORBITS",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.22)

        title = Text(
            "Hohmann Transfer Orbit: Vis-Viva Equation & Two-Burn Delta-v",
            font="Arial",
            weight=BOLD,
            font_size=24,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.08)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.12
        )

        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=0.9)

        # --------------------------------------------------------------------
        # 2. LEFT PANEL: ORBITAL TRAJECTORY SIMULATOR
        # --------------------------------------------------------------------
        orbit_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DL, buff=0.35)

        orbit_title = Text("Two-Impulse Orbital Transfer (R -> 4R)", font="Arial", weight=BOLD, font_size=15, color=TEXT_WHITE).move_to(
            [orbit_card.get_center()[0], orbit_card.get_top()[1] - 0.28, 0]
        )

        # Shift planet focus slightly right so the 4R apoapsis on the left fits cleanly
        focus = np.array([orbit_card.get_center()[0], orbit_card.get_center()[1] - 0.18, 0.0])

        planet = Circle(radius=0.22, fill_color=GOLD_ACCENT, fill_opacity=0.95, stroke_color=TEXT_WHITE, stroke_width=1.5).move_to(
            focus
        )
        planet_lbl = Text("M", font="Arial", weight=BOLD, font_size=13, color=NAVY_BG).move_to(focus)

        inner_orbit = Circle(radius=r1, color=BLUE_INNER, stroke_width=2.2).move_to(focus)
        outer_orbit = Circle(radius=r2, color=GREEN_OUTER, stroke_width=2.2).move_to(focus)

        # Hohmann transfer half-ellipse: periapsis at focus + RIGHT*r1, apoapsis at focus + LEFT*r2
        ellipse_center = focus + LEFT * c_trans
        transfer_arc = ParametricFunction(
            lambda t: ellipse_center + np.array([a_trans * np.cos(t), b_trans * np.sin(t), 0.0]),
            t_range=[0.0, np.pi],
            color=GOLD_ACCENT,
            stroke_width=2.8,
        )
        transfer_dashed = DashedVMobject(transfer_arc, num_dashes=28)

        r1_lbl = MathTex(r"r_1 = R", font_size=15, color=BLUE_INNER).move_to(focus + DOWN * (r1 + 0.18))
        r2_lbl = MathTex(r"r_2 = 4R", font_size=15, color=GREEN_OUTER).move_to(focus + DOWN * (r2 + 0.18))

        self.play(
            FadeIn(orbit_card, orbit_title, planet, planet_lbl),
            Create(inner_orbit),
            Create(outer_orbit),
            FadeIn(r1_lbl, r2_lbl),
            run_time=1.2,
        )

        # --------------------------------------------------------------------
        # 3. TOP-RIGHT PANEL: ORBITAL ENERGY LADDER E = -GMm / (2a)
        # --------------------------------------------------------------------
        energy_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=2.65,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(UR, buff=0.35).shift(DOWN * 0.92)

        energy_title = Text("Total Mechanical Energy Ladder: E = -GMm / (2a)", font="Arial", weight=BOLD, font_size=14, color=TEXT_WHITE).move_to(
            [energy_card.get_center()[0], energy_card.get_top()[1] - 0.26, 0]
        )

        e_stage = ValueTracker(0.0)  # 0: Inner E1, 1: Transfer E_trans, 2: Outer E2

        zero_line = Line(
            [energy_card.get_left()[0] + 0.5, energy_card.get_top()[1] - 0.62, 0],
            [energy_card.get_right()[0] - 0.5, energy_card.get_top()[1] - 0.62, 0],
            color=TEXT_MUTED,
            stroke_width=1.5,
        )
        zero_lbl = MathTex(r"E = 0\text{ (Escape)}", font_size=14, color=TEXT_MUTED).next_to(zero_line, UP, buff=0.04).shift(RIGHT * 1.6)

        # Energy levels visually mapped below zero_line
        y_e1 = energy_card.get_bottom()[1] + 0.35
        y_et = energy_card.get_bottom()[1] + 1.05
        y_e2 = energy_card.get_bottom()[1] + 1.48

        lvl1 = DashedLine([zero_line.get_left()[0], y_e1, 0], [zero_line.get_right()[0], y_e1, 0], color=BLUE_INNER, stroke_width=1.6)
        lvlt = DashedLine([zero_line.get_left()[0], y_et, 0], [zero_line.get_right()[0], y_et, 0], color=GOLD_ACCENT, stroke_width=1.6)
        lvl2 = DashedLine([zero_line.get_left()[0], y_e2, 0], [zero_line.get_right()[0], y_e2, 0], color=GREEN_OUTER, stroke_width=1.6)

        lbl_e1 = MathTex(r"E_1 = -\frac{GMm}{2R}", font_size=15, color=BLUE_INNER).move_to([zero_line.get_left()[0] + 1.1, y_e1 + 0.18, 0])
        lbl_et = MathTex(r"E_{\text{trans}} = -\frac{GMm}{5R}", font_size=15, color=GOLD_ACCENT).move_to([energy_card.get_center()[0], y_et + 0.18, 0])
        lbl_e2 = MathTex(r"E_2 = -\frac{GMm}{8R}", font_size=15, color=GREEN_OUTER).move_to([zero_line.get_right()[0] - 1.1, y_e2 + 0.18, 0])

        energy_marker = always_redraw(
            lambda: Dot(
                [
                    zero_line.get_left()[0] + 1.1 + 1.8 * e_stage.get_value(),
                    y_e1 if e_stage.get_value() < 0.5 else (y_et if e_stage.get_value() < 1.5 else y_e2),
                    0.0,
                ],
                color=RED_BURN,
                radius=0.10,
            )
        )

        self.play(
            FadeIn(energy_card, energy_title, zero_lbl),
            Create(zero_line),
            Create(lvl1),
            Create(lvlt),
            Create(lvl2),
            FadeIn(lbl_e1, lbl_et, lbl_e2, energy_marker),
            run_time=1.1,
        )

        # --------------------------------------------------------------------
        # 4. BOTTOM-RIGHT PANEL: VIS-VIVA & KEPLER EQUATIONS
        # --------------------------------------------------------------------
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=3.02,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DR, buff=0.35)

        eq1 = MathTex(
            r"1.\;\text{Vis-Viva: } v(r) = \sqrt{GM\left(\frac{2}{r} - \frac{1}{a}\right)},\quad a = \frac{R + 4R}{2} = 2.5R",
            font_size=18,
            color=TEXT_WHITE,
        ).move_to([math_card.get_center()[0], math_card.get_top()[1] - 0.42, 0])

        eq2 = MathTex(
            r"2.\;\text{Burn 1 (Periapsis): } \Delta v_1 = \sqrt{\frac{1.6\,GM}{R}} - \sqrt{\frac{GM}{R}} = +0.265\sqrt{\frac{GM}{R}}",
            font_size=17,
            color=GOLD_ACCENT,
        ).next_to(eq1, DOWN, buff=0.22)

        eq3 = MathTex(
            r"3.\;\text{Burn 2 (Apoapsis): } \Delta v_2 = \sqrt{\frac{GM}{4R}} - \sqrt{\frac{0.4\,GM}{R}} = +0.184\sqrt{\frac{GM}{R}}",
            font_size=17,
            color=GREEN_OUTER,
        ).next_to(eq2, DOWN, buff=0.22)

        eq4 = MathTex(
            r"4.\;\text{Transfer Time: } t_{\text{trans}} = \frac{1}{2}T_{\text{ellipse}} = \pi\sqrt{\frac{(2.5R)^3}{GM}}",
            font_size=17,
            color=BLUE_INNER,
        ).next_to(eq3, DOWN, buff=0.22)

        self.play(FadeIn(math_card), Write(eq1), run_time=1.1)

        # --------------------------------------------------------------------
        # 5. ANIMATE SPACECRAFT & TWO PROGRADE BURNS
        # --------------------------------------------------------------------
        # Mode tracker: 0..1 = inner orbit, 1..2 = transfer ellipse, 2..3 = outer orbit
        orbit_phase = ValueTracker(0.0)

        def get_ship_pos():
            p = orbit_phase.get_value()
            if p <= 1.0:
                ang = -np.pi + p * np.pi  # Sweeps bottom semicircle to periapsis (angle = 0)
                return focus + np.array([r1 * np.cos(ang), r1 * np.sin(ang), 0.0])
            elif p <= 2.0:
                ang = (p - 1.0) * np.pi     # Sweeps upper half-ellipse from 0 to pi
                return ellipse_center + np.array([a_trans * np.cos(ang), b_trans * np.sin(ang), 0.0])
            else:
                ang = np.pi + (p - 2.0) * np.pi  # Sweeps lower semicircle of outer orbit
                return focus + np.array([r2 * np.cos(ang), r2 * np.sin(ang), 0.0])

        def get_vel_vec():
            p = orbit_phase.get_value()
            pos = get_ship_pos()
            if p <= 1.0:
                ang = -np.pi + p * np.pi
                tangent = np.array([-np.sin(ang), np.cos(ang), 0.0])
                speed_len = 0.65
            elif p <= 2.0:
                ang = (p - 1.0) * np.pi
                raw_t = np.array([-a_trans * np.sin(ang), b_trans * np.cos(ang), 0.0])
                tangent = raw_t / np.linalg.norm(raw_t)
                # Speed drops smoothly from periapsis (0.82) to apoapsis (0.21)
                speed_len = 0.82 - 0.61 * (p - 1.0)
            else:
                ang = np.pi + (p - 2.0) * np.pi
                tangent = np.array([-np.sin(ang), np.cos(ang), 0.0])
                speed_len = 0.36
            return Arrow(pos, pos + tangent * speed_len, buff=0, color=RED_BURN, stroke_width=4)

        ship = always_redraw(lambda: Dot(get_ship_pos(), color=TEXT_WHITE, radius=0.09).set_z_index(6))
        vel_arrow = always_redraw(get_vel_vec)

        self.play(FadeIn(ship, vel_arrow), run_time=0.6)

        # Coast to periapsis
        self.play(orbit_phase.animate.set_value(1.0), run_time=1.8, rate_func=linear)

        # Burn 1 flash at periapsis
        burn1_ring = Circle(radius=0.25, color=RED_BURN, stroke_width=3).move_to(get_ship_pos())
        burn1_lbl = Text("Burn 1 (+Dv1)", font="Arial", weight=BOLD, font_size=12, color=RED_BURN).next_to(
            get_ship_pos(), RIGHT, buff=0.14
        )
        self.play(
            Create(transfer_dashed),
            FadeIn(burn1_ring, burn1_lbl),
            e_stage.animate.set_value(1.0),
            Write(eq2),
            run_time=1.1,
        )
        self.play(FadeOut(burn1_ring), run_time=0.3)

        # Coast along Hohmann transfer ellipse to apoapsis
        self.play(orbit_phase.animate.set_value(2.0), run_time=2.8, rate_func=rate_functions.ease_in_out_sine)

        # Burn 2 flash at apoapsis
        burn2_ring = Circle(radius=0.25, color=RED_BURN, stroke_width=3).move_to(get_ship_pos())
        burn2_lbl = Text("Burn 2 (+Dv2)", font="Arial", weight=BOLD, font_size=12, color=RED_BURN).next_to(
            get_ship_pos(), LEFT, buff=0.14
        )
        self.play(
            FadeIn(burn2_ring, burn2_lbl),
            e_stage.animate.set_value(2.0),
            Write(eq3),
            run_time=1.1,
        )
        self.play(FadeOut(burn2_ring), run_time=0.3)

        # Coast in final outer circular orbit + show Kepler transfer time
        self.play(
            orbit_phase.animate.set_value(3.0),
            Write(eq4),
            run_time=2.2,
            rate_func=linear,
        )
        self.wait(2.5)
