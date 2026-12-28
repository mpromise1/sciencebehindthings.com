# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 02)
# Video 2.1: Linear Drag Force (F_d = -bv) & Terminal Velocity
# Render: manim -pqh unit_02_video_1_linear_drag.py Unit02LinearDrag
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
BLUE_ACCENT = "#38BDF8"
RED_NEG = "#EF4444"
GREEN_POS = "#10B981"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"



from manim import *
import numpy as np

config.background_color = NAVY_BG

class Unit02LinearDrag(Scene):
    def construct(self):
        # ====================================================================
        # GARAGEBAND TIMESTAMP CONFIGURATION (UPDATE THESE 4 NUMBERS AFTER RECORDING)
        # ====================================================================
        T2 = 40.0                    # "Before you touch a single integral, grab the easiest two points..."
        T3 = 90.0                    # "Now, if the question asks for velocity as a function of time..."
        T4 = 170.0                   # "Before moving on on exam day, run a two-second boundary check..."
        TOTAL_AUDIO_DURATION = 210.0 # Exact end of your GarageBand .wav export

        # Normalized physics model for visual curve: v(t) = v_T * (1 - exp(-t / tau))
        # Using v_T = 10.0 m/s, tau = 1.5 s so asymptote reaches cleanly across [0, 7.5 s]
        v_T_val = 10.0
        tau_val = 1.5

        def v_drag(t):
            return v_T_val * (1.0 - np.exp(-t / tau_val))

        # ====================================================================
        # [0.0s - T2] SECTION 1: DRAG FORCE FBD & DIFFERENTIAL EQUATION
        # ====================================================================
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 02: FORCES & DYNAMICS",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.25)

        title = Text(
            "Linear Drag Force (Fd = -bv) & Terminal Velocity",
            font="Arial",
            weight=BOLD,
            font_size=26,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.1)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.15
        )

        # 1.5s
        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=1.5)

        # Left Card: Dynamic Free-Body Diagram
        fbd_card = RoundedRectangle(
            corner_radius=0.12,
            width=5.4,
            height=4.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.88,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).move_to(LEFT * 3.75 + DOWN * 0.18)

        fbd_title = Text(
            "Free-Body Diagram (+y Down)",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=GOLD_ACCENT,
        ).move_to(fbd_card.get_top() + DOWN * 0.32)

        # Coordinate indicator (+y downward)
        axis_arrow = Arrow(
            fbd_card.get_left() + RIGHT * 0.55 + UP * 1.1,
            fbd_card.get_left() + RIGHT * 0.55 + DOWN * 0.1,
            color=TEXT_MUTED,
            stroke_width=2.5,
            buff=0,
        )
        axis_lbl = MathTex(r"+y", font_size=20, color=TEXT_MUTED).next_to(axis_arrow, DOWN, buff=0.08)

        # Falling Sphere
        sphere = Circle(radius=0.38, color=BLUE_ACCENT, fill_color=BLUE_ACCENT, fill_opacity=0.35, stroke_width=3).move_to(
            fbd_card.get_center() + DOWN * 0.1
        )
        mass_lbl = MathTex(r"m", font_size=24, color=TEXT_WHITE).move_to(sphere.get_center())

        # Constant downward gravity arrow mg
        mg_arrow = Arrow(
            sphere.get_bottom(),
            sphere.get_bottom() + DOWN * 1.35,
            color=GREEN_POS,
            stroke_width=5,
            buff=0.05,
        )
        mg_lbl = MathTex(r"mg", font_size=24, color=GREEN_POS).next_to(mg_arrow, RIGHT, buff=0.12)

        # Dynamic upward drag arrow Fd = bv (grows from 0 to full mg length)
        drag_scale = ValueTracker(0.25)

        fd_arrow = always_redraw(
            lambda: Arrow(
                sphere.get_top(),
                sphere.get_top() + UP * (1.35 * drag_scale.get_value()),
                color=RED_NEG,
                stroke_width=5,
                buff=0.05,
            )
        )
        fd_lbl = always_redraw(
            lambda: MathTex(r"F_d = bv", font_size=22, color=RED_NEG).next_to(fd_arrow, RIGHT, buff=0.12)
        )

        # Right Card: Calculus Derivation Panel
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=7.3,
            height=4.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.88,
            stroke_color=BLUE_ACCENT,
            stroke_width=1.5,
        ).move_to(RIGHT * 2.8 + DOWN * 0.18)

        m_title = Text(
            "1. Newton's 2nd Law Differential Equation",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=BLUE_ACCENT,
        ).move_to(math_card.get_top() + DOWN * 0.32 + LEFT * 0.85)

        n2_eq1 = MathTex(
            r"\sum F_y = m a_y \;\Rightarrow\; mg - bv = m\frac{dv}{dt}",
            font_size=24,
            color=TEXT_WHITE,
        ).next_to(m_title, DOWN, aligned_edge=LEFT, buff=0.22)

        # 3.0s
        self.play(
            FadeIn(fbd_card, math_card),
            Write(fbd_title),
            Create(axis_arrow),
            FadeIn(axis_lbl),
            DrawBorderThenFill(sphere),
            FadeIn(mass_lbl),
            run_time=1.5,
        )
        self.play(
            GrowArrow(mg_arrow),
            FadeIn(mg_lbl),
            FadeIn(fd_arrow, fd_lbl),
            run_time=1.5,
        )

        # Grow drag arrow slightly as velocity builds & write ODE (2.5s)
        self.play(
            drag_scale.animate.set_value(0.65),
            Write(m_title),
            Write(n2_eq1),
            run_time=2.5,
        )

        # Hold remaining time in Section 1 until T2
        used_sec1 = 1.5 + 1.5 + 1.5 + 2.5
        self.wait(max(1.0, T2 - used_sec1))

        # ====================================================================
        # [T2 - T3] SECTION 2: TERMINAL VELOCITY v_T (NO CALCULUS NEEDED)
        # ====================================================================
        t2_title = Text(
            "2. Terminal Velocity (Set dv/dt = 0 First!)",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=GOLD_ACCENT,
        ).next_to(n2_eq1, DOWN, aligned_edge=LEFT, buff=0.35)

        t2_eq1 = MathTex(
            r"mg - b v_T = 0 \;\Rightarrow\; v_T = \frac{mg}{b}",
            font_size=25,
            color=GOLD_ACCENT,
        ).next_to(t2_title, DOWN, aligned_edge=LEFT, buff=0.18)
        t2_box = SurroundingRectangle(t2_eq1, color=GOLD_ACCENT, buff=0.07, corner_radius=0.05)

        eq_balance_tag = Text(
            "At v = v_T:  bv = mg  (a = 0)",
            font="Arial",
            weight=BOLD,
            font_size=15,
            color=GOLD_ACCENT,
        ).move_to(fbd_card.get_bottom() + UP * 0.35)

        # Grow upward drag arrow to 1.0 (equal to mg) right as you explain terminal balance (3.0s)
        self.play(Write(t2_title), drag_scale.animate.set_value(1.0), run_time=1.5)
        self.play(Write(t2_eq1), Create(t2_box), FadeIn(eq_balance_tag), run_time=1.5)

        # Hold remaining time in Section 2 until T3
        used_sec2 = 3.0
        self.wait(max(1.0, (T3 - T2) - used_sec2))

        # ====================================================================
        # [T3 - T4] SECTION 3: SEPARATING VARIABLES & v(t) CURVE
        # ====================================================================
        # Transition Left Card from FBD to Live v(t) Asymptotic Curve
        self.play(
            FadeOut(fbd_title, axis_arrow, axis_lbl, sphere, mass_lbl, mg_arrow, mg_lbl, fd_arrow, fd_lbl, eq_balance_tag),
            run_time=0.8,
        )

        g_title = Text(
            "Velocity vs. Time: v(t)",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=BLUE_ACCENT,
        ).move_to(fbd_card.get_top() + DOWN * 0.32)

        axes = Axes(
            x_range=[0, 7.5, 1.5],
            y_range=[0, 12.0, 5],
            x_length=4.2,
            y_length=3.1,
            axis_config={"color": TEXT_MUTED, "include_numbers": False},
            tips=False,
        ).move_to(fbd_card.get_center() + DOWN * 0.25 + RIGHT * 0.15)

        ax_labels = axes.get_axis_labels(
            x_label=MathTex(r"t", font_size=20, color=TEXT_WHITE),
            y_label=MathTex(r"v(t)", font_size=20, color=TEXT_WHITE),
        )
        vt_line = DashedLine(
            axes.c2p(0, v_T_val),
            axes.c2p(7.5, v_T_val),
            color=GOLD_ACCENT,
            stroke_width=2.5,
        )
        vt_lbl = MathTex(r"v_T = \frac{mg}{b}", font_size=19, color=GOLD_ACCENT).next_to(vt_line, UP, buff=0.06).shift(RIGHT * 0.8)

        self.play(Write(g_title), Create(axes), FadeIn(ax_labels), Create(vt_line), FadeIn(vt_lbl), run_time=1.5)

        # Write Separation of Variables steps in Right Card
        t3_title = Text(
            "3. Separate Variables for v(t)",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=GREEN_POS,
        ).next_to(t2_box, DOWN, aligned_edge=LEFT, buff=0.32)

        t3_sep = MathTex(
            r"\frac{dv}{dt} = -\frac{b}{m}(v - v_T) \;\Rightarrow\; \int_0^v \frac{dv}{v - v_T} = \int_0^t -\frac{b}{m}\,dt",
            font_size=20,
            color=TEXT_WHITE,
        ).next_to(t3_title, DOWN, aligned_edge=LEFT, buff=0.14)
        t3_ln = MathTex(
            r"\ln!\left(\frac{v_T - v}{v_T}\right) = -\frac{b}{m}t",
            font_size=22,
            color=TEXT_WHITE,
        ).next_to(t3_sep, DOWN, aligned_edge=LEFT, buff=0.16)
        t3_final = MathTex(
            r"v(t) = v_T!\left(1 - e^{-t/\tau}\right),\quad \tau = \frac{m}{b}",
            font_size=23,
            color=GREEN_POS,
        ).next_to(t3_ln, DOWN, aligned_edge=LEFT, buff=0.18)
        t3_box = SurroundingRectangle(t3_final, color=GREEN_POS, buff=0.07, corner_radius=0.05)
        sec3_budget = max(15.0, T4 - T3)
        self.play(Write(t3_title), Write(t3_sep), run_time=2.5)
        self.wait(sec3_budget * 0.25)
        self.play(Write(t3_ln), run_time=1.8)
        self.wait(sec3_budget * 0.20)
# Draw asymptotic v(t) curve simultaneously with final exponential equation
        v_curve = axes.plot(v_drag, x_range=[0, 7.2], color=GREEN_POS, stroke_width=3.5)
        tau_dot = Dot(axes.c2p(tau_val, v_drag(tau_val)), color=BLUE_ACCENT, radius=0.07)
        tau_lbl = MathTex(r"t=\tau:;0.63,v_T", font_size=16, color=BLUE_ACCENT).next_to(tau_dot, RIGHT + DOWN * 0.2, buff=0.08)
        self.play(
        Write(t3_final),
        Create(t3_box),
        Create(v_curve),
        run_time=2.5,
        )
        self.play(FadeIn(tau_dot, tau_lbl), run_time=0.8)
        used_sec3 = 0.8 + 1.5 + 2.5 + (sec3_budget * 0.25) + 1.8 + (sec3_budget * 0.20) + 2.5 + 0.8
        self.wait(max(1.0, (T4 - T3) - used_sec3))
# ====================================================================
# [T4 - END] SECTION 4: BOUNDARY CHECK & EXAM ROUTINE
# ====================================================================
        left_all = VGroup(fbd_card, g_title, axes, ax_labels, vt_line, vt_lbl, v_curve, tau_dot, tau_lbl)
        right_all = VGroup(math_card, m_title, n2_eq1, t2_title, t2_eq1, t2_box, t3_title, t3_sep, t3_ln, t3_final, t3_box)
        self.play(
        left_all.animate.scale(0.84).shift(UP * 0.45),
        right_all.animate.scale(0.84).shift(UP * 0.45),
        run_time=1.2,
        )
        recap_card = RoundedRectangle(
        corner_radius=0.10,
        width=12.95,
        height=0.95,
        fill_color=SLATE_CARD,
        fill_opacity=0.95,
        stroke_color=GOLD_ACCENT,
        stroke_width=2.0,
        ).to_edge(DOWN, buff=0.22)
        recap_text = MathTex(
        r"\textbf{BOUNDARY CHECK:}\quad t = 0 \Rightarrow v(0) = 0\text{ (Starts at rest)}\qquad|\qquad t \to \infty \Rightarrow v(\infty) = v_T = \frac{mg}{b}",
        font_size=21,
        color=TEXT_WHITE,
        ).move_to(recap_card.get_center())
        self.play(FadeIn(recap_card), Write(recap_text), run_time=2.5)
# Hold cleanly until exact end of GarageBand audio
        used_sec4 = 1.2 + 2.5
        self.wait(max(1.0, (TOTAL_AUDIO_DURATION - T4) - used_sec4))