from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 01)
# Video 1: Turning-Point Distance vs. Displacement (v(t) = 3t^2 - 12t + 9)
# Render: manim -pqh unit_01_distance_vs_displacement.py Unit01DistanceVsDisplacement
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


class Unit01DistanceVsDisplacement(Scene):
    def construct(self):
        # Physics functions: x(0) = 2, v(t) = 3t^2 - 12t + 9
        def v_func(t):
            return 3 * t**2 - 12 * t + 9

        def x_func(t):
            return t**3 - 6 * t**2 + 9 * t + 2

        # ====================================================================
        # [0:00 - 0:18] INTRO & GRAPH SETUP (18.0s total)
        # ====================================================================
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 01: KINEMATICS",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.25)

        title = Text(
            "Displacement vs. Total Distance (Turning-Point Calculus)",
            font="Arial",
            weight=BOLD,
            font_size=26,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.1)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.15
        )

        # 0:00 -> 0:01.2
        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=1.2)

        # Top Panel: 1D Track & Particle
        track_card = RoundedRectangle(
            corner_radius=0.12,
            width=13.0,
            height=1.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).next_to(header_line, DOWN, buff=0.2)

        num_line = NumberLine(
            x_range=[0, 8, 1],
            length=10.5,
            color=TEXT_MUTED,
            include_numbers=True,
            label_direction=DOWN,
            font_size=20,
        ).move_to(track_card.get_center() + DOWN * 0.30)
        num_line.numbers.set_color(TEXT_WHITE)

        x_label = MathTex("x\\text{ (m)}", font_size=24, color=TEXT_MUTED).next_to(num_line, RIGHT, buff=0.25)

        t_tracker = ValueTracker(0.0)

        particle = always_redraw(
            lambda: Dot(
                point=num_line.n2p(x_func(t_tracker.get_value())),
                radius=0.14,
                color=GOLD_ACCENT,
            ).set_z_index(5)
        )

        particle_glow = always_redraw(
            lambda: Dot(
                point=num_line.n2p(x_func(t_tracker.get_value())),
                radius=0.26,
                color=GOLD_ACCENT,
                fill_opacity=0.25,
            ).set_z_index(4)
        )

        readout_group = always_redraw(
            lambda: MathTex(
                f"t = {t_tracker.get_value():.2f}\\text{{ s}}",
                "\\quad|\\quad",
                f"x(t) = {x_func(t_tracker.get_value()):.2f}\\text{{ m}}",
                "\\quad|\\quad",
                f"v(t) = {v_func(t_tracker.get_value()):+.2f}\\text{{ m/s}}",
                font_size=24,
                color=TEXT_WHITE,
            ).move_to(track_card.get_top() + DOWN * 0.24)
        )

        start_pin = DashedLine(
            num_line.n2p(2) + UP * 0.28,
            num_line.n2p(2) + DOWN * 0.42,
            color=BLUE_ACCENT,
            stroke_width=2,
        )
        start_tag = Text("Start x(0)=2m", font="Arial", font_size=14, color=BLUE_ACCENT).next_to(
            start_pin, DOWN, buff=0.05
        )

        # 0:01.2 -> 0:02.7
        self.play(
            FadeIn(track_card),
            Create(num_line),
            FadeIn(x_label),
            Create(start_pin),
            FadeIn(start_tag),
            FadeIn(particle, particle_glow, readout_group),
            run_time=1.5,
        )

        # Bottom-Left Panel: Velocity-Time Graph
        graph_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=3.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DL, buff=0.35)

        axes = Axes(
            x_range=[0, 4.3, 1],
            y_range=[-4.5, 10.5, 3],
            x_length=5.1,
            y_length=2.85,
            axis_config={"color": TEXT_MUTED, "include_numbers": True, "font_size": 18},
            tips=False,
        ).move_to(graph_card.get_center() + DOWN * 0.12 + RIGHT * 0.1)
        axes.x_axis.numbers.set_color(TEXT_WHITE)
        axes.y_axis.numbers.set_color(TEXT_WHITE)

        ax_labels = axes.get_axis_labels(
            x_label=MathTex("t\\text{ (s)}", font_size=20, color=TEXT_WHITE),
            y_label=MathTex("v(t)", font_size=20, color=TEXT_WHITE),
        )

        v_curve = axes.plot(v_func, x_range=[0, 4.0], color=BLUE_ACCENT, stroke_width=3.5)

        area_seg1 = always_redraw(
            lambda: axes.get_area(
                v_curve,
                x_range=[0, min(1.0, max(0.001, t_tracker.get_value()))],
                color=GREEN_POS,
                opacity=0.35,
            )
            if t_tracker.get_value() > 0.01
            else VGroup()
        )

        area_seg2 = always_redraw(
            lambda: axes.get_area(
                v_curve,
                x_range=[1.0, min(3.0, max(1.001, t_tracker.get_value()))],
                color=RED_NEG,
                opacity=0.35,
            )
            if t_tracker.get_value() > 1.01
            else VGroup()
        )

        area_seg3 = always_redraw(
            lambda: axes.get_area(
                v_curve,
                x_range=[3.0, min(4.0, max(3.001, t_tracker.get_value()))],
                color=GREEN_POS,
                opacity=0.35,
            )
            if t_tracker.get_value() > 3.01
            else VGroup()
        )

        graph_dot = always_redraw(
            lambda: Dot(
                axes.c2p(t_tracker.get_value(), v_func(t_tracker.get_value())),
                color=GOLD_ACCENT,
                radius=0.08,
            )
        )

        # 0:02.7 -> 0:04.2
        self.play(
            FadeIn(graph_card),
            Create(axes),
            FadeIn(ax_labels),
            Create(v_curve),
            FadeIn(area_seg1, area_seg2, area_seg3, graph_dot),
            run_time=1.5,
        )

        # Hold until T2 = 18.0s
        self.wait(13.8)

        # ====================================================================
        # [0:18 - 0:30] FINDING TURNING POINTS (12.0s total)
        # ====================================================================
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=3.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DR, buff=0.35)

        step1_title = Text("1. Find Turning Points: v(t) = 0", font="Arial", weight=BOLD, font_size=17, color=GOLD_ACCENT)
        step1_eq = MathTex("3t^2 - 12t + 9 = 3(t-1)(t-3) = 0 \\Rightarrow t = 1\\text{ s},\\, 3\\text{ s}", font_size=21, color=TEXT_WHITE)

        step1_group = VGroup(step1_title, step1_eq).arrange(DOWN, aligned_edge=LEFT, buff=0.08)
        step1_group.move_to(math_card.get_top() + DOWN * 0.55 + LEFT * 0.15)

        # 0:18.0 -> 0:20.5
        self.play(FadeIn(math_card), Write(step1_group), run_time=2.5)

        # 0:20.5 -> 0:21.3: Highlight turning points on the t-axis
        turn1_dot = Dot(axes.c2p(1.0, 0), color=RED_NEG, radius=0.09)
        turn2_dot = Dot(axes.c2p(3.0, 0), color=RED_NEG, radius=0.09)
        self.play(FadeIn(turn1_dot, turn2_dot, scale=1.4), run_time=0.8)

        # Hold until T3 = 30.0s
        self.wait(8.7)

        # ====================================================================
        # [0:30 - 0:47] WATCHING THE 3 SEGMENTS (17.0s total)
        # ====================================================================
        # Segment 1: t = 0 -> 1 s (5.5s) -> [0:30.0 - 0:35.5]
        self.play(t_tracker.animate.set_value(1.0), run_time=5.0, rate_func=linear)
        lbl_a1 = MathTex("+4\\text{ m}", font_size=20, color=GREEN_POS).move_to(axes.c2p(0.5, 2.2))
        self.play(FadeIn(lbl_a1), run_time=0.5)

        # Segment 2: t = 1 -> 3 s (6.0s) -> [0:35.5 - 0:41.5]
        self.play(t_tracker.animate.set_value(3.0), run_time=5.5, rate_func=linear)
        lbl_a2 = MathTex("-4\\text{ m}", font_size=20, color=RED_NEG).move_to(axes.c2p(2.0, -1.5))
        self.play(FadeIn(lbl_a2), run_time=0.5)

        # Segment 3: t = 3 -> 4 s (5.5s) -> [0:41.5 - 0:47.0]
        self.play(t_tracker.animate.set_value(4.0), run_time=5.0, rate_func=linear)
        lbl_a3 = MathTex("+4\\text{ m}", font_size=20, color=GREEN_POS).move_to(axes.c2p(3.5, 2.2))
        self.play(FadeIn(lbl_a3), run_time=0.5)

        # ====================================================================
        # [0:47 - 1:05] FINAL INTEGRAL TAKEAWAY (18.0s total)
        # ====================================================================
        disp_arrow = Arrow(
            num_line.n2p(2) + UP * 0.25,
            num_line.n2p(6) + UP * 0.25,
            buff=0,
            color=GOLD_ACCENT,
            stroke_width=5,
        )
        disp_tag = MathTex(r"\Delta x = +4\text{ m}", font_size=20, color=GOLD_ACCENT).next_to(
            disp_arrow, UP, buff=0.05
        )

        step2_title = Text("2. Net Displacement (Signed Integral)", font="Arial", weight=BOLD, font_size=17, color=BLUE_ACCENT)
        step2_eq = MathTex(r"\Delta x = \int_0^4 v(t)\,dt = (+4) + (-4) + (+4) = +4.0\text{ m}", font_size=21, color=TEXT_WHITE)
        step2_group = VGroup(step2_title, step2_eq).arrange(DOWN, aligned_edge=LEFT, buff=0.08)
        step2_group.next_to(step1_group, DOWN, aligned_edge=LEFT, buff=0.28)

        # 0:47.0 -> 0:49.5: Show Net Displacement
        self.play(GrowArrow(disp_arrow), FadeIn(disp_tag), run_time=1.0)
        self.play(Write(step2_group), run_time=1.5)


        # Hold until ~0:55.0 ("To get total distance...")
        self.wait(5.5)

        step3_title = Text("3. Total Distance (Absolute Integral)", font="Arial", weight=BOLD, font_size=17, color=GREEN_POS)
        step3_eq = MathTex(r"d = \int_0^4 |v(t)|\,dt = |+4| + |-4| + |+4| = 12.0\text{ m}", font_size=21, color=TEXT_WHITE)
        step3_box = SurroundingRectangle(step3_eq, color=GREEN_POS, buff=0.08, corner_radius=0.06)
        step3_group = VGroup(step3_title, VGroup(step3_eq, step3_box)).arrange(DOWN, aligned_edge=LEFT, buff=0.08)
        step3_group.next_to(step2_group, DOWN, aligned_edge=LEFT, buff=0.28)

        # 0:55.0 -> 0:57.5: Show Total Distance & highlight box
        self.play(Write(step3_group), run_time=2.5)

        # Hold cleanly until 1:05.0 end of narration
        self.wait(7.5)
