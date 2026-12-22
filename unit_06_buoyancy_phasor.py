from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 06)
# Video 6: Archimedes Buoyancy Oscillator & Reference Phasor Circle
# Render: manim -pqh unit_06_buoyancy_phasor.py Unit06BuoyancyPhasor
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
BLUE_WATER = "#0284C7"
CYAN_ACCENT = "#38BDF8"
RED_FORCE = "#EF4444"
GREEN_ACCENT = "#10B981"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"

config.background_color = NAVY_BG

class Unit06BuoyancyPhasor(Scene):
    def construct(self):
        # Physics parameters (FRQ 16): M = 2.0 kg, A = 0.025 m^2, rho = 1000 kg/m^3, g = 10 m/s^2
        # omega = sqrt(rho * A * g / M) = sqrt(125) = 11.18 rad/s -> T = 0.562 s
        omega = np.sqrt(125.0)
        T_period = 2.0 * np.pi / omega
        amp_visual = 0.85  # Visual amplitude in scene units representing y_0 = 8.0 cm

        # --------------------------------------------------------------------
        # 1. HEADER BANNER
        # --------------------------------------------------------------------
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 06: SIMPLE HARMONIC MOTION",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.22)

        title = Text(
            "Buoyancy Oscillator ODE & Reference Phasor Projection",
            font="Arial",
            weight=BOLD,
            font_size=25,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.08)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.12
        )

        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=0.9)

        # --------------------------------------------------------------------
        # 2. LEFT PANEL: ARCHIMEDES BUOYANCY TANK
        # --------------------------------------------------------------------
        tank_card = RoundedRectangle(
            corner_radius=0.12,
            width=3.65,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DL, buff=0.35)

        tank_title = Text("Buoyancy Oscillator", font="Arial", weight=BOLD, font_size=16, color=TEXT_WHITE).move_to(
            [tank_card.get_center()[0], tank_card.get_top()[1] - 0.28, 0]
        )

        tank_cx = tank_card.get_center()[0] - 0.15
        eq_y = tank_card.get_center()[1] - 0.10

        # Water basin
        water_box = Rectangle(
            width=2.55,
            height=2.35,
            fill_color=BLUE_WATER,
            fill_opacity=0.35,
            stroke_color=CYAN_ACCENT,
            stroke_width=1.5,
        ).move_to([tank_cx, eq_y - 1.15, 0])

        eq_line = DashedLine(
            [tank_cx - 1.4, eq_y, 0],
            [tank_cx + 1.4, eq_y, 0],
            color=GOLD_ACCENT,
            stroke_width=1.8,
        )
        eq_lbl = Text("y = 0", font="Arial", weight=BOLD, font_size=12, color=GOLD_ACCENT).next_to(eq_line, RIGHT, buff=0.06)

        phase_tracker = ValueTracker(0.0)  # theta = omega * t (0 to 4*pi for 2 full cycles)

        def get_y_vis():
            # +y downward in physical setup -> visual vertical offset = -amp_visual * cos(phi)
            return -amp_visual * np.cos(phase_tracker.get_value())

        cylinder = always_redraw(
            lambda: Rectangle(
                width=0.95,
                height=1.75,
                fill_color=GOLD_ACCENT,
                fill_opacity=0.85,
                stroke_color=TEXT_WHITE,
                stroke_width=2,
            ).move_to([tank_cx, eq_y + get_y_vis(), 0])
        )

        cyl_dot = always_redraw(
            lambda: Dot([tank_cx, eq_y + get_y_vis(), 0], color=NAVY_BG, radius=0.06)
        )

        # Force arrows on cylinder: constant Mg down, varying F_B up
        mg_arrow = always_redraw(
            lambda: Arrow(
                [tank_cx - 0.18, eq_y + get_y_vis(), 0],
                [tank_cx - 0.18, eq_y + get_y_vis() - 0.95, 0],
                buff=0,
                color=RED_FORCE,
                stroke_width=4.5,
            )
        )
        fb_arrow = always_redraw(
            lambda: Arrow(
                [tank_cx + 0.18, eq_y + get_y_vis(), 0],
                [tank_cx + 0.18, eq_y + get_y_vis() + (0.95 + 0.45 * np.cos(phase_tracker.get_value())), 0],
                buff=0,
                color=CYAN_ACCENT,
                stroke_width=4.5,
            )
        )

        force_legend = VGroup(
            MathTex(r"F_B = \rho A(h_{\text{eq}}+y)g", font_size=15, color=CYAN_ACCENT),
            MathTex(r"Mg = \rho A h_{\text{eq}} g", font_size=15, color=RED_FORCE),
        ).arrange(DOWN, buff=0.06).move_to([tank_card.get_center()[0], tank_card.get_bottom()[1] + 0.42, 0])

        self.play(
            FadeIn(tank_card, tank_title, water_box, force_legend),
            Create(eq_line),
            FadeIn(eq_lbl, cylinder, cyl_dot, mg_arrow, fb_arrow),
            run_time=1.2,
        )

        # --------------------------------------------------------------------
        # 3. MIDDLE PANEL: UNIFORM CIRCULAR MOTION PHASOR PROJECTION
        # --------------------------------------------------------------------
        phasor_card = RoundedRectangle(
            corner_radius=0.12,
            width=3.25,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).next_to(tank_card, RIGHT, buff=0.25)

        phasor_title = Text("Reference Phasor", font="Arial", weight=BOLD, font_size=16, color=GOLD_ACCENT).move_to(
            [phasor_card.get_center()[0], phasor_card.get_top()[1] - 0.28, 0]
        )

        phasor_center = np.array([phasor_card.get_center()[0], eq_y, 0])
        phasor_circle = Circle(radius=amp_visual, color=TEXT_MUTED, stroke_width=2).move_to(phasor_center)
        v_axis = Line(phasor_center + DOWN * 1.15, phasor_center + UP * 1.15, color=BORDER_SLATE, stroke_width=1.5)
        h_axis = Line(phasor_center + LEFT * 1.15, phasor_center + RIGHT * 1.15, color=BORDER_SLATE, stroke_width=1.5)

        # Phasor tip at angle (-pi/2 + phi) so its vertical projection equals -amp_visual * cos(phi)
        def get_phasor_tip():
            ang = -np.pi / 2.0 + phase_tracker.get_value()
            return phasor_center + amp_visual * np.array([np.cos(ang), np.sin(ang), 0])

        phasor_arm = always_redraw(
            lambda: Line(phasor_center, get_phasor_tip(), color=GOLD_ACCENT, stroke_width=3.5)
        )
        phasor_dot = always_redraw(
            lambda: Dot(get_phasor_tip(), color=GREEN_ACCENT, radius=0.09)
        )
        proj_line = always_redraw(
            lambda: DashedLine(
                [tank_cx + 0.48, eq_y + get_y_vis(), 0],
                get_phasor_tip(),
                color=GREEN_ACCENT,
                stroke_width=2.0,
            )
        )

        phasor_note = MathTex(
            r"y(t) = y_0\cos(\omega t)",
            font_size=18,
            color=GREEN_ACCENT,
        ).move_to([phasor_card.get_center()[0], phasor_card.get_bottom()[1] + 0.48, 0])

        self.play(
            FadeIn(phasor_card, phasor_title, phasor_note),
            Create(phasor_circle),
            Create(v_axis),
            Create(h_axis),
            FadeIn(phasor_arm, phasor_dot, proj_line),
            run_time=1.1,
        )

        # --------------------------------------------------------------------
        # 4. RIGHT PANEL: LIVE y(t) WAVEFORM & ARCHIMEDES ODE DERIVATION
        # --------------------------------------------------------------------
        right_card = RoundedRectangle(
            corner_radius=0.12,
            width=5.65,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).next_to(phasor_card, RIGHT, buff=0.25)

        axes = Axes(
            x_range=[0, 4.1 * np.pi, np.pi],
            y_range=[-1.15, 1.15, 0.5],
            x_length=4.55,
            y_length=2.15,
            axis_config={"color": TEXT_MUTED, "include_numbers": False},
            tips=False,
        ).move_to([right_card.get_center()[0] + 0.1, right_card.get_top()[1] - 1.55, 0])

        t_lbl = MathTex(r"\omega t", font_size=18, color=TEXT_WHITE).next_to(axes.x_axis, RIGHT, buff=0.08)
        y_lbl = MathTex(r"y(t)", font_size=18, color=TEXT_WHITE).next_to(axes.y_axis, UP, buff=0.06)

        wave_curve = always_redraw(
            lambda: axes.plot(
                lambda u: -0.85 * np.cos(u),
                x_range=[0, max(0.02, phase_tracker.get_value())],
                color=GREEN_ACCENT,
                stroke_width=3.2,
            )
        )
        wave_dot = always_redraw(
            lambda: Dot(
                axes.c2p(phase_tracker.get_value(), -0.85 * np.cos(phase_tracker.get_value())),
                color=GOLD_ACCENT,
                radius=0.08,
            )
        )

        # Calculus ODE Steps in lower half of Right Card
        ode1 = MathTex(
            r"1.\;\sum F_y = Mg - \rho A(h_{\text{eq}}+y)g = -\rho A g\,y",
            font_size=18,
            color=TEXT_WHITE,
        ).move_to([right_card.get_center()[0], right_card.get_center()[1] - 0.25, 0])

        ode2 = MathTex(
            r"2.\;M\frac{d^2y}{dt^2} = -\rho A g\,y \;\Longrightarrow\; \omega = \sqrt{\frac{\rho A g}{M}}",
            font_size=19,
            color=CYAN_ACCENT,
        ).next_to(ode1, DOWN, buff=0.25)

        ode3 = MathTex(r"3.;T = 2\pi\sqrt{\frac{M}{\rho A g}} = 2\pi\sqrt{\frac{2.0}{(1000)(0.025)(10)}} = 0.562\text{ s}",
            font_size=17,
            color=GOLD_ACCENT,
        ).next_to(ode2, DOWN, buff=0.25)
        self.play(
            FadeIn(right_card, t_lbl, y_lbl),
            Create(axes),
            FadeIn(wave_curve, wave_dot),
            Write(ode1),
            run_time=1.2,
        )
# --------------------------------------------------------------------
# 5. ANIMATE TWO FULL HARMONIC OSCILLATION CYCLES (0 -> 4*pi)
# --------------------------------------------------------------------
        self.play(
            Write(ode2),
            phase_tracker.animate.set_value(2.0 * np.pi),
            run_time=3.5,
            rate_func=linear,
        )
        self.play(
            Write(ode3),
            phase_tracker.animate.set_value(4.0 * np.pi),
            run_time=3.5,
            rate_func=linear,
        )
        self.wait(2.5)