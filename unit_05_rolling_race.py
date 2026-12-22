from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 05)
# Video 5: Rolling Race on an Incline (Solid Sphere vs. Cylinder vs. Hoop)
# Render: manim -pqh unit_05_rolling_race.py Unit05RollingRace
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
SPHERE_COLOR = "#10B981"
CYL_COLOR = "#38BDF8"
HOOP_COLOR = "#EF4444"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"

config.background_color = NAVY_BG

class Unit05RollingRace(Scene):
    def construct(self):
        # Physics parameters: theta = 30 deg -> g*sin(theta) = 5.0 m/s^2
        # beta = I_cm / (M R^2): Sphere = 0.4, Cylinder = 0.5, Hoop = 1.0
        theta = 30.0 * DEGREES
        g_sin = 5.0
        a_sphere = g_sin / (1.0 + 0.4)   # 3.571 m/s^2
        a_cyl = g_sin / (1.0 + 0.5)      # 3.333 m/s^2
        a_hoop = g_sin / (1.0 + 1.0)     # 2.500 m/s^2

        # Ramp geometry inside Left Card
        ramp_length = 4.6
        t_win = np.sqrt(2.0 * ramp_length / a_sphere)  # ~1.605 s physical race time

        # --------------------------------------------------------------------
        # 1. HEADER BANNER
        # --------------------------------------------------------------------
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 05: ROTATIONAL DYNAMICS",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.22)

        title = Text(
            "Rolling Without Slipping Race: Sphere vs. Cylinder vs. Hoop",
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
        # 2. LEFT PANEL: 30-DEGREE INCLINE & THREE ROLLING BODIES
        # --------------------------------------------------------------------
        race_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=5.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DL, buff=0.35)

        race_title = Text("Simultaneous Release from Rest (Same M, R)", font="Arial", weight=BOLD, font_size=15, color=TEXT_WHITE).move_to(
            [race_card.get_center()[0], race_card.get_top()[1] - 0.28, 0]
        )

        # Three parallel lanes (staggered slightly vertically so all 3 are visible)
        u_down = np.array([np.cos(theta), -np.sin(theta), 0.0])
        u_perp = np.array([np.sin(theta), np.cos(theta), 0.0])
        wheel_r = 0.24

        lane_starts = [
            np.array([-5.55, 1.55, 0.0]),   # Top lane: Solid Sphere
            np.array([-5.55, 0.25, 0.0]),   # Middle lane: Solid Cylinder
            np.array([-5.55, -1.05, 0.0]),  # Bottom lane: Hollow Hoop
        ]
        lane_colors = [SPHERE_COLOR, CYL_COLOR, HOOP_COLOR]
        lane_names = ["1. Solid Sphere (I = 2/5 MR²)", "2. Solid Cylinder (I = 1/2 MR²)", "3. Hollow Hoop (I = MR²)"]

        ramps = VGroup()
        labels = VGroup()
        for start_pt, col, name in zip(lane_starts, lane_colors, lane_names):
            end_pt = start_pt + u_down * ramp_length
            ramp_line = Line(start_pt, end_pt, color=TEXT_MUTED, stroke_width=2.5)
            finish_tick = Line(end_pt - u_perp * 0.12, end_pt + u_perp * 0.45, color=GOLD_ACCENT, stroke_width=2.5)
            lbl = Text(name, font="Arial", weight=BOLD, font_size=13, color=col).move_to(
                start_pt + u_down * 1.65 + u_perp * 0.48
            ).rotate(-theta)
            ramps.add(ramp_line, finish_tick)
            labels.add(lbl)

        t_tracker = ValueTracker(0.0)

        def make_wheel(start_pt, accel, color, hollow=False):
            def builder():
                t = t_tracker.get_value()
                s = min(ramp_length, 0.5 * accel * t**2)
                angle = -s / wheel_r
                center = start_pt + u_down * s + u_perp * wheel_r
                body = Circle(
                    radius=wheel_r,
                    color=color,
                    stroke_width=5 if hollow else 2.5,
                    fill_color=color,
                    fill_opacity=0.15 if hollow else 0.75,
                ).move_to(center)
                spoke1 = Line(
                    center + wheel_r * np.array([np.cos(angle), np.sin(angle), 0]),
                    center - wheel_r * np.array([np.cos(angle), np.sin(angle), 0]),
                    color=TEXT_WHITE,
                    stroke_width=2,
                )
                spoke2 = Line(
                    center + wheel_r * np.array([-np.sin(angle), np.cos(angle), 0]),
                    center - wheel_r * np.array([-np.sin(angle), np.cos(angle), 0]),
                    color=TEXT_WHITE,
                    stroke_width=2,
                )
                return VGroup(body, spoke1, spoke2)
            return always_redraw(builder)

        wheel_sphere = make_wheel(lane_starts[0], a_sphere, SPHERE_COLOR, hollow=False)
        wheel_cyl = make_wheel(lane_starts[1], a_cyl, CYL_COLOR, hollow=False)
        wheel_hoop = make_wheel(lane_starts[2], a_hoop, HOOP_COLOR, hollow=True)

        self.play(
            FadeIn(race_card, race_title),
            Create(ramps),
            FadeIn(labels),
            FadeIn(wheel_sphere, wheel_cyl, wheel_hoop),
            run_time=1.3,
        )

        # --------------------------------------------------------------------
        # 3. TOP-RIGHT PANEL: ENERGY PARTITION BARS (K_trans vs. K_rot)
        # --------------------------------------------------------------------
        bar_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=2.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(UR, buff=0.35).shift(DOWN * 0.92)

        bar_title = Text("Kinetic Energy Split at Bottom (K_trans + K_rot = MgH)", font="Arial", weight=BOLD, font_size=14, color=TEXT_WHITE).move_to(
            [bar_card.get_center()[0], bar_card.get_top()[1] - 0.26, 0]
        )

        legend = VGroup(
            VGroup(Square(side_length=0.18, fill_color=GOLD_ACCENT, fill_opacity=0.9, stroke_width=0), Text("Translational K_trans", font="Arial", font_size=13, color=GOLD_ACCENT)).arrange(RIGHT, buff=0.08),
            VGroup(Square(side_length=0.18, fill_color=CYL_COLOR, fill_opacity=0.9, stroke_width=0), Text("Rotational K_rot", font="Arial", font_size=13, color=CYL_COLOR)).arrange(RIGHT, buff=0.08),
        ).arrange(RIGHT, buff=0.4).move_to([bar_card.get_center()[0], bar_card.get_top()[1] - 0.58, 0])

        # Energy ratios: Sphere (5/7, 2/7), Cylinder (2/3, 1/3), Hoop (1/2, 1/2)
        bar_specs = [
            ("Sphere", 5.0 / 7.0, 2.0 / 7.0, SPHERE_COLOR, 0.15),
            ("Cylinder", 2.0 / 3.0, 1.0 / 3.0, CYL_COLOR, -0.45),
            ("Hoop", 0.50, 0.50, HOOP_COLOR, -1.05),
        ]

        total_w = 4.1
        bar_left = bar_card.get_left()[0] + 1.55
        bars_group = VGroup()

        for name, f_trans, f_rot, col, y_off in bar_specs:
            row_y = bar_card.get_center()[1] + y_off
            name_lbl = Text(name, font="Arial", weight=BOLD, font_size=14, color=col).move_to(
                [bar_card.get_left()[0] + 0.78, row_y, 0]
            )
            w_t = total_w * f_trans
            w_r = total_w * f_rot
            rect_t = Rectangle(width=w_t, height=0.34, fill_color=GOLD_ACCENT, fill_opacity=0.85, stroke_width=1, stroke_color=NAVY_BG).move_to(
                [bar_left + 0.5 * w_t, row_y, 0]
            )
            rect_r = Rectangle(width=w_r, height=0.34, fill_color=CYL_COLOR, fill_opacity=0.85, stroke_width=1, stroke_color=NAVY_BG).move_to(
                [bar_left + w_t + 0.5 * w_r, row_y, 0]
            )
            pct_t = Text(f"{int(round(f_trans*100))}%", font="Arial", weight=BOLD, font_size=12, color=NAVY_BG).move_to(rect_t.get_center())
            pct_r = Text(f"{int(round(f_rot*100))}%", font="Arial", weight=BOLD, font_size=12, color=NAVY_BG).move_to(rect_r.get_center())
            bars_group.add(name_lbl, rect_t, rect_r, pct_t, pct_r)

        self.play(FadeIn(bar_card, bar_title, legend, bars_group), run_time=1.2)

        # --------------------------------------------------------------------
        # 4. BOTTOM-RIGHT PANEL: FIRST-PRINCIPLES DERIVATION
        # --------------------------------------------------------------------
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=2.82,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_corner(DR, buff=0.35)

        eq1 = MathTex(
            r"1.\;\text{Rolling Acceleration:}\quad a_{\text{cm}} = \frac{g\sin\theta}{1 + \beta},\quad \beta = \frac{I_{\text{cm}}}{MR^2}",
            font_size=20,
            color=TEXT_WHITE,
        ).move_to([math_card.get_center()[0], math_card.get_top()[1] - 0.45, 0])

        eq2 = MathTex(
            r"a_{\text{sphere}} = \frac{5}{7}g\sin\theta \;>\; a_{\text{cyl}} = \frac{2}{3}g\sin\theta \;>\; a_{\text{hoop}} = \frac{1}{2}g\sin\theta",
            font_size=19,
            color=GOLD_ACCENT,
        ).move_to([math_card.get_center()[0], math_card.get_center()[1] - 0.05, 0])

        eq3 = Text(
            "Independent of M and R! Smaller rotational inertia beta wins.",
            font="Arial",
            weight=BOLD,
            font_size=14,
            color=SPHERE_COLOR,
        ).move_to([math_card.get_center()[0], math_card.get_bottom()[1] + 0.42, 0])

        self.play(FadeIn(math_card), Write(eq1), run_time=1.2)

        # --------------------------------------------------------------------
        # 5. RUN THE RACE!
        # --------------------------------------------------------------------
        # Animate until the slowest object (Hoop) finishes at t = sqrt(2*L / a_hoop)
        t_hoop_finish = np.sqrt(2.0 * ramp_length / a_hoop)  # ~1.918 s
        self.play(t_tracker.animate.set_value(t_hoop_finish), run_time=3.6, rate_func=linear)

        winner_tag = Text("1st PLACE!", font="Arial", weight=BOLD, font_size=14, color=SPHERE_COLOR).next_to(
            lane_starts[0] + u_down * ramp_length + u_perp * 0.45, UP, buff=0.05
        )
        self.play(FadeIn(winner_tag), Write(eq2), run_time=1.2)
        self.play(Write(eq3), run_time=1.0)
        self.wait(2.5)