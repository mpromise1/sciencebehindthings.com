from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 01)
# Video 1.2: Variable Acceleration — a(t) vs. a(v)
# Render: manim -pqh unit_01_video_2_variable_accel.py Unit01VariableAcceleration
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

config.background_color = NAVY_BG


class Unit01VariableAcceleration(Scene):
    def construct(self):
        # ====================================================================
        # [0.0s - 22.0s] SECTION 1: THE "BIG 3" KINEMATICS TRAP (22.0s total)
        # ====================================================================
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 01: KINEMATICS",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.25)

        title = Text(
            "Variable Acceleration: a(t) vs. a(v)",
            font="Arial",
            weight=BOLD,
            font_size=28,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.1)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.15
        )

        # 0.0 -> 1.5s
        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=1.5)

        # Central Trap Card
        trap_card = RoundedRectangle(
            corner_radius=0.14,
            width=10.5,
            height=4.3,
            fill_color=SLATE_CARD,
            fill_opacity=0.9,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).move_to(DOWN * 0.35)

        trap_header = Text(
            'ALGEBRA "BIG THREE" EQUATIONS (CONSTANT a ONLY)',
            font="Arial",
            weight=BOLD,
            font_size=18,
            color=BLUE_ACCENT,
        ).move_to(trap_card.get_top() + DOWN * 0.45)

        eq1 = MathTex(r"v = v_0 + a t", font_size=34, color=TEXT_WHITE)
        eq2 = MathTex(r"\Delta x = v_0 t + \frac{1}{2} a t^2", font_size=34, color=TEXT_WHITE)
        eq3 = MathTex(r"v^2 = v_0^2 + 2 a \Delta x", font_size=34, color=TEXT_WHITE)
        eq_group = VGroup(eq1, eq2, eq3).arrange(DOWN, buff=0.45).move_to(trap_card.get_center() + DOWN * 0.1)

        # 1.5 -> 5.0s
        self.play(FadeIn(trap_card), Write(trap_header), run_time=1.2)
        self.play(Write(eq_group), run_time=2.3)

        # Hold while introducing the equations (5.0 -> 11.0s)
        self.wait(6.0)

        # Red strikethrough & warning badge right as you say "completely invalid" (11.0 -> 13.0s)
        strike1 = Line(eq1.get_left() + LEFT * 0.3, eq1.get_right() + RIGHT * 0.3, color=RED_NEG, stroke_width=4.5)
        strike2 = Line(eq2.get_left() + LEFT * 0.3, eq2.get_right() + RIGHT * 0.3, color=RED_NEG, stroke_width=4.5)
        strike3 = Line(eq3.get_left() + LEFT * 0.3, eq3.get_right() + RIGHT * 0.3, color=RED_NEG, stroke_width=4.5)

        invalid_banner = Text(
            "INVALID FOR a(t) OR a(v) — USE CALCULUS!",
            font="Arial",
            weight=BOLD,
            font_size=20,
            color=RED_NEG,
        ).move_to(trap_card.get_bottom() + UP * 0.45)

        self.play(
            Create(strike1),
            Create(strike2),
            Create(strike3),
            FadeIn(invalid_banner, scale=1.1),
            run_time=2.0,
        )

        # Hold until T2 = 22.0s (13.0 -> 21.0s)
        self.wait(8.0)

        # Clear Trap Card smoothly right before T2 (21.0 -> 22.0s)
        self.play(
            FadeOut(trap_card, trap_header, eq_group, strike1, strike2, strike3, invalid_banner),
            run_time=1.0,
        )

        # ====================================================================
        # [22.0s - 60.5s] SECTION 2: CASE 1 — a(t) = 6t - 4 (38.5s total)
        # ====================================================================
        left_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=4.75,
            fill_color=SLATE_CARD,
            fill_opacity=0.88,
            stroke_color=BLUE_ACCENT,
            stroke_width=1.5,
        ).move_to(LEFT * 3.3 + DOWN * 0.15)

        c1_title = Text(
            "CASE 1: Time-Dependent a(t)",
            font="Arial",
            weight=BOLD,
            font_size=19,
            color=BLUE_ACCENT,
        ).move_to(left_card.get_top() + DOWN * 0.35)

        c1_given = MathTex(
            r"a(t) = 6t - 4,\quad v(0)=2,\quad x(0)=0",
            font_size=22,
            color=GOLD_ACCENT,
        ).next_to(c1_title, DOWN, buff=0.18)

        # 22.0 -> 24.5s
        self.play(FadeIn(left_card), Write(c1_title), Write(c1_given), run_time=2.5)

        # Hold while stating initial conditions (24.5 -> 30.0s)
        self.wait(5.5)

        # First integration: dv/dt = a(t) -> v(t) (30.0 -> 34.0s)
        c1_step1 = MathTex(
            r"v(t) = \int (6t - 4)\,dt = 3t^2 - 4t + C_1",
            font_size=23,
            color=TEXT_WHITE,
        ).next_to(c1_given, DOWN, aligned_edge=LEFT, buff=0.35).shift(LEFT * 0.15)

        c1_ic1 = MathTex(
            r"v(0) = 2 \;\Rightarrow\; C_1 = 2",
            font_size=22,
            color=GREEN_POS,
        ).next_to(c1_step1, DOWN, aligned_edge=LEFT, buff=0.16)

        c1_v_final = MathTex(
            r"v(t) = 3t^2 - 4t + 2\text{ m/s}",
            font_size=24,
            color=BLUE_ACCENT,
        ).next_to(c1_ic1, DOWN, aligned_edge=LEFT, buff=0.18)

        self.play(Write(c1_step1), run_time=2.0)
        self.wait(2.0)
        self.play(Write(c1_ic1), run_time=1.2)
        self.play(Write(c1_v_final), run_time=1.3)

        # Hold while explaining v(t) (36.5 -> 44.5s)
        self.wait(8.0)

        # Second integration: dx/dt = v(t) -> x(t) (44.5 -> 51.0s)
        c1_step2 = MathTex(
            r"x(t) = \int (3t^2 - 4t + 2)\,dt = t^3 - 2t^2 + 2t + C_2",
            font_size=21,
            color=TEXT_WHITE,
        ).next_to(c1_v_final, DOWN, aligned_edge=LEFT, buff=0.32)

        c1_ic2 = MathTex(
            r"x(0) = 0 \;\Rightarrow\; C_2 = 0",
            font_size=22,
            color=GREEN_POS,
        ).next_to(c1_step2, DOWN, aligned_edge=LEFT, buff=0.16)

        c1_x_final = MathTex(
            r"x(t) = t^3 - 2t^2 + 2t\text{ m}",
            font_size=24,
            color=GOLD_ACCENT,
        ).next_to(c1_ic2, DOWN, aligned_edge=LEFT, buff=0.18)
        c1_box = SurroundingRectangle(c1_x_final, color=GOLD_ACCENT, buff=0.07, corner_radius=0.05)

        self.play(Write(c1_step2), run_time=2.2)
        self.wait(1.8)
        self.play(Write(c1_ic2), run_time=1.0)
        self.play(Write(c1_x_final), Create(c1_box), run_time=1.5)

        # Hold until T3 = 60.5s (51.0 -> 60.5s)
        self.wait(9.5)

        # ====================================================================
        # [60.5s - 97.4s] SECTION 3: CASE 2 — a(v) = -kv (36.9s total)
        # ====================================================================
        right_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=4.75,
            fill_color=SLATE_CARD,
            fill_opacity=0.88,
            stroke_color=RED_NEG,
            stroke_width=1.5,
        ).move_to(RIGHT * 3.3 + DOWN * 0.15)

        c2_title = Text(
            "CASE 2: Velocity-Dependent a(v)",
            font="Arial",
            weight=BOLD,
            font_size=19,
            color=RED_NEG,
        ).move_to(right_card.get_top() + DOWN * 0.35)

        c2_given = MathTex(
            r"a(v) = -kv,\quad v(0) = v_0",
            font_size=22,
            color=GOLD_ACCENT,
        ).next_to(c2_title, DOWN, buff=0.18)

        # 60.5 -> 63.0s
        self.play(FadeIn(right_card), Write(c2_title), Write(c2_given), run_time=2.5)

        # Show why direct dt integration fails (63.0 -> 71.0s)
        c2_trap = MathTex(
            r"\frac{dv}{dt} = -kv \;\;\neq\;\; \int (-kv)\,dt",
            font_size=23,
            color=RED_NEG,
        ).next_to(c2_given, DOWN, buff=0.28)

        self.wait(3.0)
        self.play(Write(c2_trap), run_time=2.0)
        self.wait(3.0)

        # Separate variables (71.0 -> 78.5s)
        c2_sep_lbl = Text(
            "Separate Variables:",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GREEN_POS,
        ).next_to(c2_trap, DOWN, aligned_edge=LEFT, buff=0.28).shift(LEFT * 0.3)

        c2_sep = MathTex(
            r"\frac{dv}{v} = -k\,dt \;\Rightarrow\; \int_{v_0}^{v} \frac{dv}{v} = \int_{0}^{t} -k\,dt",
            font_size=22,
            color=TEXT_WHITE,
        ).next_to(c2_sep_lbl, DOWN, aligned_edge=LEFT, buff=0.14)

        self.play(Write(c2_sep_lbl), run_time=1.0)
        self.play(Write(c2_sep), run_time=2.5)
        self.wait(4.0)

        # Integrate to ln and exponentiate (78.5 -> 89.0s)
        c2_ln = MathTex(
            r"\ln\!\left(\frac{v}{v_0}\right) = -kt",
            font_size=23,
            color=TEXT_WHITE,
        ).next_to(c2_sep, DOWN, aligned_edge=LEFT, buff=0.24)

        c2_exp = MathTex(
            r"v(t) = v_0 e^{-kt}",
            font_size=26,
            color=GREEN_POS,
        ).next_to(c2_ln, DOWN, aligned_edge=LEFT, buff=0.22)
        c2_box = SurroundingRectangle(c2_exp, color=GREEN_POS, buff=0.07, corner_radius=0.05)

        self.play(Write(c2_ln), run_time=1.8)
        self.wait(3.2)
        self.play(Write(c2_exp), Create(c2_box), run_time=2.0)

        # Hold until T4 = 97.4s (85.5 -> 97.4s)
        self.wait(11.9)
        # ====================================================================
        # [97.4s - 116.2s] SECTION 4: FRQ EXAM CHECKLIST & RECAP (18.8s total)
        # ====================================================================
        # Shrink both cards up slightly to make room for the bottom Exam Rule bar
        left_all = VGroup(
            left_card, c1_title, c1_given, c1_step1, c1_ic1, c1_v_final, c1_step2, c1_ic2, c1_x_final, c1_box
        )
        right_all = VGroup(
            right_card, c2_title, c2_given, c2_trap, c2_sep_lbl, c2_sep, c2_ln, c2_exp, c2_box
        )

        # 97.4 -> 98.6s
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
            r"\textbf{EXAM RULE:}\quad a(t)\;\Rightarrow\;\text{Integrate }dt\text{ directly + IC}\qquad|\qquad a(v)\;\Rightarrow\;\text{Separate }\frac{dv}{a(v)} = dt\text{ first!}",
            font_size=22,
            color=TEXT_WHITE,
        ).move_to(recap_card.get_center())

        # 98.6 -> 101.6s
        self.play(FadeIn(recap_card), Write(recap_text), run_time=3.0)

        # Hold cleanly to 116.2s exact end of narration (101.6 -> 116.2s)
        self.wait(14.6)