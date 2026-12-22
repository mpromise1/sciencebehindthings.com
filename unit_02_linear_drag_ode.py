from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 02)
# Video 2: Falling Sphere with Linear Drag ODE & Asymptotic Terminal Velocity
# Render: manim -pqh unit_02_linear_drag_ode.py Unit02LinearDragODE
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
BLUE_ACCENT = "#38BDF8"
RED_FORCE = "#EF4444"
GREEN_ACCENT = "#10B981"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"

config.background_color = NAVY_BG

class Unit02LinearDragODE(Scene):
    def construct(self):
        # Physical parameters: m = 0.40 kg, b = 0.80 N*s/m, g = 10 m/s^2
        # -> v_t = mg/b = 5.0 m/s, tau = m/b = 0.50 s
        m = 0.40
        b = 0.80
        g = 10.0
        v_t = (m * g) / b   # 5.0 m/s
        tau = m / b         # 0.50 s

        def v_func(t):
            return v_t * (1.0 - np.exp(-t / tau))

        def a_func(t):
            return g * np.exp(-t / tau)

        # --------------------------------------------------------------------
        # 1. HEADER BANNER
        # --------------------------------------------------------------------
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 02: FORCES & DRAG",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.25)

        title = Text(
            "Linear Resistive Drag ODE & Terminal Velocity",
            font="Arial",
            weight=BOLD,
            font_size=26,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.1)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.15
        )

        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=1.0)

        # --------------------------------------------------------------------
        # 2. LEFT PANEL: LIVE DYNAMIC FREE-BODY DIAGRAM
        # --------------------------------------------------------------------
        fbd_card = RoundedRectangle(
            corner_radius=0.12,
            width=4.35,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DL, buff=0.35)

        fbd_title = Text("Live Free-Body Diagram", font="Arial", weight=BOLD, font_size=18, color=TEXT_WHITE).move_to(
            fbd_card.get_top() + DOWN * 0.35
        )
        params_tex = MathTex(
            r"m = 0.40\text{ kg},\; b = 0.80\text{ N}\cdot\text{s/m}",
            font_size=19,
            color=TEXT_MUTED,
        ).next_to(fbd_title, DOWN, buff=0.12)

        t_tracker = ValueTracker(0.0)
        sphere_center = fbd_card.get_center() + DOWN * 0.15

        sphere = Circle(radius=0.32, fill_color=BLUE_ACCENT, fill_opacity=0.9, stroke_color=TEXT_WHITE, stroke_width=2).move_to(
            sphere_center
        )

        # Constant downward gravity vector (mg = 4.0 N -> length 1.65 units)
        max_arrow_len = 1.65
        mg_arrow = Arrow(
            sphere_center + DOWN * 0.32,
            sphere_center + DOWN * (0.32 + max_arrow_len),
            buff=0,
            color=RED_FORCE,
            stroke_width=6,
        )
        mg_label = MathTex(r"mg = 4.0\text{ N}", font_size=20, color=RED_FORCE).next_to(mg_arrow, RIGHT, buff=0.12)

        # Dynamic upward drag vector (F_d = b*v -> grows from 0 to 1.65 units)
        drag_arrow = always_redraw(
            lambda: Arrow(
                sphere_center + UP * 0.32,
                sphere_center + UP * (0.32 + max(0.02, max_arrow_len * (v_func(t_tracker.get_value()) / v_t))),
                buff=0,
                color=GOLD_ACCENT,
                stroke_width=6,
            )
            if t_tracker.get_value() > 0.01
            else VGroup()
        )

        drag_label = always_redraw(
            lambda: MathTex(
                rf"F_d = bv = {b * v_func(t_tracker.get_value()):.2f}\text{{ N}}",
                font_size=20,
                color=GOLD_ACCENT,
            ).move_to(sphere_center + UP * 1.15 + RIGHT * 1.18)
            if t_tracker.get_value() > 0.05
            else VGroup()
        )

        live_readout = always_redraw(
            lambda: VGroup(
                MathTex(rf"t = {t_tracker.get_value():.2f}\text{{ s}}", font_size=21, color=TEXT_WHITE),
                MathTex(rf"v(t) = {v_func(t_tracker.get_value()):.2f}\text{{ m/s}}", font_size=21, color=BLUE_ACCENT),
                MathTex(rf"a(t) = {a_func(t_tracker.get_value()):.2f}\text{{ m/s}}^2", font_size=21, color=GREEN_ACCENT),
            )
            .arrange(DOWN, buff=0.08)
            .move_to(fbd_card.get_bottom() + UP * 0.65)
        )

        self.play(
            FadeIn(fbd_card, fbd_title, params_tex),
            FadeIn(sphere),
            GrowArrow(mg_arrow),
            FadeIn(mg_label, live_readout),
            FadeIn(drag_arrow, drag_label),
            run_time=1.2,
        )

        # --------------------------------------------------------------------
        # 3. TOP-RIGHT PANEL: ASYMPTOTIC v(t) & a(t) CURVES
        # --------------------------------------------------------------------
        graph_card = RoundedRectangle(
            corner_radius=0.12,
            width=8.35,
            height=3.05,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(UR, buff=0.35).shift(DOWN * 0.92)

        axes = Axes(
            x_range=[0, 2.6, 0.5],
            y_range=[0, 11.0, 2.5],
            x_length=6.9,
            y_length=2.25,
            axis_config={"color": TEXT_MUTED, "include_numbers": True, "font_size": 17},
            tips=False,
        ).move_to(graph_card.get_center() + DOWN * 0.1 + RIGHT * 0.15)
        axes.x_axis.numbers.set_color(TEXT_WHITE)
        axes.y_axis.numbers.set_color(TEXT_WHITE)

        x_lbl = MathTex(r"t\text{ (s)}", font_size=19, color=TEXT_WHITE).next_to(axes.x_axis, RIGHT, buff=0.12)

        # Asymptote line at v_t = 5.0 m/s
        vt_line = DashedLine(
            axes.c2p(0, v_t),
            axes.c2p(2.5, v_t),
            color=GOLD_ACCENT,
            stroke_width=2,
        )
        vt_tag = MathTex(r"v_t = \frac{mg}{b} = 5.0\text{ m/s}", font_size=19, color=GOLD_ACCENT).next_to(
            vt_line, UP, buff=0.06
        ).shift(RIGHT * 1.4)

        v_curve = always_redraw(
            lambda: axes.plot(v_func, x_range=[0, max(0.01, t_tracker.get_value())], color=BLUE_ACCENT, stroke_width=3.5)
        )
        a_curve = always_redraw(
            lambda: axes.plot(a_func, x_range=[0, max(0.01, t_tracker.get_value())], color=GREEN_ACCENT, stroke_width=3.0)
        )

        v_dot = always_redraw(
            lambda: Dot(axes.c2p(t_tracker.get_value(), v_func(t_tracker.get_value())), color=BLUE_ACCENT, radius=0.07)
        )
        a_dot = always_redraw(
            lambda: Dot(axes.c2p(t_tracker.get_value(), a_func(t_tracker.get_value())), color=GREEN_ACCENT, radius=0.07)
        )

        legend = VGroup(
            VGroup(Line(ORIGIN, RIGHT * 0.35, color=BLUE_ACCENT, stroke_width=3.5), Text("v(t) Speed", font="Arial", font_size=14, color=BLUE_ACCENT)).arrange(RIGHT, buff=0.08),
            VGroup(Line(ORIGIN, RIGHT * 0.35, color=GREEN_ACCENT, stroke_width=3.0), Text("a(t) Accel", font="Arial", font_size=14, color=GREEN_ACCENT)).arrange(RIGHT, buff=0.08),
        ).arrange(RIGHT, buff=0.35).move_to(graph_card.get_top() + DOWN * 0.25 + LEFT * 1.5)

        self.play(
            FadeIn(graph_card, legend, x_lbl),
            Create(axes),
            Create(vt_line),
            FadeIn(vt_tag),
            FadeIn(v_curve, a_curve, v_dot, a_dot),
            run_time=1.2,
        )

        # --------------------------------------------------------------------
        # 4. BOTTOM-RIGHT PANEL: CALCULUS ODE DERIVATION
        # --------------------------------------------------------------------
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=8.35,
            height=2.62,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DR, buff=0.35)

        ode_step1 = MathTex(
            r"1.\;\text{Newton's 2nd Law:}\quad m\frac{dv}{dt} = mg - bv \;\Longrightarrow\; \int_0^v \frac{dv'}{g - \frac{b}{m}v'} = \int_0^t dt'",
            font_size=20,
            color=TEXT_WHITE,
        ).move_to(math_card.get_top() + DOWN * 0.45)

        ode_step2 = MathTex(
            r"2.\;\text{Integrate \& Solve:}\quad v(t) = v_t\left(1 - e^{-t/\tau}\right),\quad \tau = \frac{m}{b} = 0.50\text{ s}",
            font_size=21,
            color=BLUE_ACCENT,
        ).next_to(ode_step1, DOWN, buff=0.25)

        ode_step3 = MathTex(
            r"3.\;\text{At } t = 1\tau:\; v(0.50\text{ s}) = 5.0(1 - e^{-1}) = 3.16\text{ m/s } (63.2\%\,v_t)",
            font_size=20,
            color=GOLD_ACCENT,
        ).next_to(ode_step2, DOWN, buff=0.25)

        self.play(FadeIn(math_card), Write(ode_step1), run_time=1.4)

        # --------------------------------------------------------------------
        # 5. ANIMATE FALL TO t = 1*tau (0.50 s) THEN TO ASYMPTOTE (2.50 s)
        # --------------------------------------------------------------------
        self.play(Write(ode_step2), t_tracker.animate.set_value(0.50), run_time=3.2, rate_func=linear)

        tau_marker = DashedLine(axes.c2p(0.50, 0), axes.c2p(0.50, v_func(0.50)), color=TEXT_MUTED, stroke_width=1.8)
        tau_dot = Dot(axes.c2p(0.50, v_func(0.50)), color=GOLD_ACCENT, radius=0.08)
        self.play(Create(tau_marker), FadeIn(tau_dot), Write(ode_step3), run_time=1.2)
        # Continue fall to t = 2.50 s (5 time constants -> 99.3% of terminal speed)
        self.play(t_tracker.animate.set_value(2.50), run_time=4.5, rate_func=linear)
        eq_badge = Text(
            "Dynamic Equilibrium Reached: F_d = mg  (a = 0)",
            font="Arial",
            weight=BOLD,
            font_size=15,
            color=GREEN_ACCENT,
        ).next_to(fbd_title, DOWN, buff=0.38)
        self.play(FadeIn(eq_badge), run_time=0.8)
        self.wait(3.0)