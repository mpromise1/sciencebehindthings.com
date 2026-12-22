from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 03)
# Video 3: Potential Energy Well U(x) = 2x^4 - 16x^2 + 32 & Equilibrium Stability
# Render: manim -pqh unit_03_potential_well.py Unit03PotentialWell
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
BLUE_ACCENT = "#38BDF8"
RED_UNSTABLE = "#EF4444"
GREEN_STABLE = "#10B981"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"

config.background_color = NAVY_BG

class Unit03PotentialWell(Scene):
    def construct(self):
        # Physics: m = 0.50 kg, U(x) = 2x^4 - 16x^2 + 32, F(x) = -dU/dx = 32x - 8x^3
        m = 0.50
        E_tot = 18.0  # Released from rest at x_0 = 1.0 m -> U(1) = 18 J

        def u_func(x):
            return 2.0 * x**4 - 16.0 * x**2 + 32.0

        def f_func(x):
            return 32.0 * x - 8.0 * x**3

        # Turning points for E = 18 J in right well: 2x^4 - 16x^2 + 14 = 0 -> x^2 = 1 or 7
        x_left_turn = 1.0
        x_right_turn = np.sqrt(7.0)  # ~2.646 m

        # --------------------------------------------------------------------
        # 1. HEADER BANNER
        # --------------------------------------------------------------------
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 03: WORK, ENERGY & POWER",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.25)

        title = Text(
            "Potential Energy Curves U(x), Force F = -dU/dx & Stability",
            font="Arial",
            weight=BOLD,
            font_size=25,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.1)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.15
        )

        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=1.0)

        # --------------------------------------------------------------------
        # 2. LEFT PANEL: DOUBLE-WELL POTENTIAL GRAPH U(x)
        # --------------------------------------------------------------------
        well_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.65,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DL, buff=0.35)

        axes = Axes(
            x_range=[-3.2, 3.2, 1],
            y_range=[0, 42, 10],
            x_length=5.5,
            y_length=4.35,
            axis_config={"color": TEXT_MUTED, "include_numbers": True, "font_size": 17},
            tips=False,
        ).move_to(well_card.get_center() + DOWN * 0.15 + RIGHT * 0.1)
        axes.x_axis.numbers.set_color(TEXT_WHITE)
        axes.y_axis.numbers.set_color(TEXT_WHITE)

        ax_labels = axes.get_axis_labels(
            x_label=MathTex(r"x\text{ (m)}", font_size=19, color=TEXT_WHITE),
            y_label=MathTex(r"U(x)\text{ (J)}", font_size=19, color=TEXT_WHITE),
        )

        u_curve = axes.plot(u_func, x_range=[-2.88, 2.88], color=BLUE_ACCENT, stroke_width=3.5)

        # Equilibrium markers
        unstable_dot = Dot(axes.c2p(0, 32), color=RED_UNSTABLE, radius=0.09)
        unstable_lbl = Text("Unstable (x=0)", font="Arial", weight=BOLD, font_size=13, color=RED_UNSTABLE).next_to(
            unstable_dot, UP, buff=0.08
        )

        stable_r_dot = Dot(axes.c2p(2.0, 0), color=GREEN_STABLE, radius=0.09)
        stable_l_dot = Dot(axes.c2p(-2.0, 0), color=GREEN_STABLE, radius=0.09)
        stable_r_lbl = Text("Stable (x=+2m)", font="Arial", weight=BOLD, font_size=13, color=GREEN_STABLE).next_to(
            stable_r_dot, UP, buff=0.12
        ).shift(RIGHT * 0.25)

        # Total Energy Line E = 18 J
        energy_line = DashedLine(
            axes.c2p(-3.0, E_tot),
            axes.c2p(3.0, E_tot),
            color=GOLD_ACCENT,
            stroke_width=2.2,
        )
        energy_lbl = MathTex(r"E_{\text{tot}} = 18.0\text{ J}", font_size=18, color=GOLD_ACCENT).next_to(
            energy_line, UP, buff=0.05
        ).shift(LEFT * 1.45)

        self.play(
            FadeIn(well_card),
            Create(axes),
            FadeIn(ax_labels),
            Create(u_curve),
            run_time=1.3,
        )
        self.play(
            FadeIn(unstable_dot, unstable_lbl, stable_r_dot, stable_l_dot, stable_r_lbl),
            Create(energy_line),
            FadeIn(energy_lbl),
            run_time=1.0,
        )

        # --------------------------------------------------------------------
        # 3. PARTICLE TRACKER & LIVE FORCE VECTOR F_x = -dU/dx
        # --------------------------------------------------------------------
        x_tracker = ValueTracker(1.0)

        bead = always_redraw(
            lambda: Dot(
                axes.c2p(x_tracker.get_value(), u_func(x_tracker.get_value())),
                color=GOLD_ACCENT,
                radius=0.11,
            ).set_z_index(6)
        )

        force_arrow = always_redraw(
            lambda: Arrow(
                axes.c2p(x_tracker.get_value(), u_func(x_tracker.get_value())),
                axes.c2p(x_tracker.get_value(), u_func(x_tracker.get_value()))
                + RIGHT * np.clip(f_func(x_tracker.get_value()) * 0.032, -1.1, 1.1),
                buff=0,
                color=RED_UNSTABLE,
                stroke_width=5,
            ).set_z_index(5)
            if abs(f_func(x_tracker.get_value())) > 0.8
            else VGroup()
        )

        self.play(FadeIn(bead, force_arrow), run_time=0.6)

        # --------------------------------------------------------------------
        # 4. TOP-RIGHT PANEL: LIVE KINETIC VS. POTENTIAL ENERGY BARS
        # --------------------------------------------------------------------
        bar_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.05,
            height=2.65,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(UR, buff=0.35).shift(DOWN * 0.92)

        bar_title = Text("Live Energy Conservation (K + U = 18.0 J)", font="Arial", weight=BOLD, font_size=16, color=TEXT_WHITE).move_to(
            bar_card.get_top() + DOWN * 0.28
        )

        max_bar_w = 3.6
        u_row_y = bar_card.get_center()[1] + 0.32
        k_row_y = bar_card.get_center()[1] - 0.18
        bar_left_x = bar_card.get_left()[0] + 1.65

        u_bar_lbl = always_redraw(
            lambda: MathTex(
                rf"U = {u_func(x_tracker.get_value()):.1f}\text{{ J}}",
                font_size=18,
                color=BLUE_ACCENT,
            ).move_to([bar_card.get_left()[0] + 0.85, u_row_y, 0])
        )

        k_bar_lbl = always_redraw(
            lambda: MathTex(
                rf"K = {max(0.0, E_tot - u_func(x_tracker.get_value())):.1f}\text{{ J}}",
                font_size=18,
                color=GREEN_STABLE,
            ).move_to([bar_card.get_left()[0] + 0.85, k_row_y, 0])
        )

        u_bar = always_redraw(
            lambda: Rectangle(
                width=max(0.03, max_bar_w * (u_func(x_tracker.get_value()) / E_tot)),
                height=0.32,
                fill_color=BLUE_ACCENT,
                fill_opacity=0.85,
                stroke_width=0,
            ).move_to([
                bar_left_x + 0.5 * max(0.03, max_bar_w * (u_func(x_tracker.get_value()) / E_tot)),
                u_row_y,
                0,
            ])
        )

        k_bar = always_redraw(
            lambda: Rectangle(
                width=max(0.03, max_bar_w * (max(0.0, E_tot - u_func(x_tracker.get_value())) / E_tot)),
                height=0.32,
                fill_color=GREEN_STABLE,
                fill_opacity=0.85,
                stroke_width=0,
            ).move_to([
                bar_left_x + 0.5 * max(0.03, max_bar_w * (max(0.0, E_tot - u_func(x_tracker.get_value())) / E_tot)),
                k_row_y,
                0,
            ])
        )

        live_state = always_redraw(
            lambda: MathTex(
                rf"x = {x_tracker.get_value():.2f}\text{{ m}}\quad|\quad v = {np.sqrt(max(0.0, 2*(E_tot - u_func(x_tracker.get_value()))/m)):.2f}\text{{ m/s}}",
                font_size=19,
                color=GOLD_ACCENT,
            ).move_to(bar_card.get_bottom() + UP * 0.30)
        )

        self.play(FadeIn(bar_card, bar_title, u_bar, k_bar, u_bar_lbl, k_bar_lbl, live_state), run_time=1.0)

        # --------------------------------------------------------------------
        # 5. BOTTOM-RIGHT PANEL: CALCULUS DERIVATIONS
        # --------------------------------------------------------------------
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.05,
            height=3.02,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DR, buff=0.35)

        step1 = MathTex(
            r"1.\;F_x(x) = -\frac{dU}{dx} = 32x - 8x^3 = 0 \;\Rightarrow\; x = 0,\, \pm 2\text{ m}",
            font_size=19,
            color=TEXT_WHITE,
        ).move_to(math_card.get_top() + DOWN * 0.45)

        step2 = MathTex(
            r"2.\;U''(\pm 2) = +64 > 0 \text{ (Stable)} \quad|\quad U''(0) = -32 < 0 \text{ (Unstable)}",
            font_size=18,
            color=GREEN_STABLE,
        ).next_to(step1, DOWN, buff=0.22)

        step3 = MathTex(
            r"3.\;\text{At } x = 2\text{ m: } K_{\max} = 18\text{ J} \;\Rightarrow\; v_{\max} = \sqrt{\frac{2(18)}{0.50}} = 8.49\text{ m/s}",
            font_size=19,
            color=GOLD_ACCENT,
        ).next_to(step2, DOWN, buff=0.22)

        step4 = Text(
            "Trapped in right well: E = 18 J < 32 J central barrier!",
            font="Arial",
            weight=BOLD,
            font_size=14,
            color=RED_UNSTABLE,
        ).next_to(step3, DOWN, buff=0.22)

        self.play(FadeIn(math_card), Write(step1), run_time=1.2)
        self.play(Write(step2), run_time=1.1)
# --------------------------------------------------------------------
# 6. ANIMATE OSCILLATION BETWEEN TURNING POINTS x = 1.0 m <-> 2.65 m
# --------------------------------------------------------------------
# Sweep from x = 1.0 -> 2.0 (bottom of well) -> 2.646 (right turning point) -> back
        self.play(x_tracker.animate.set_value(2.0), run_time=1.8, rate_func=rate_functions.ease_in_sine)
        self.play(Write(step3), run_time=1.0)
        self.play(x_tracker.animate.set_value(x_right_turn), run_time=1.8, rate_func=rate_functions.ease_out_sine)
        self.play(x_tracker.animate.set_value(2.0), run_time=1.8, rate_func=rate_functions.ease_in_sine)
        self.play(x_tracker.animate.set_value(x_left_turn), run_time=1.8, rate_func=rate_functions.ease_out_sine)
        self.play(Write(step4), run_time=1.0)
        self.wait(2.5)