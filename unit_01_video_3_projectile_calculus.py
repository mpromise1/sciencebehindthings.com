from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 01)
# Video 1.3: 2D Projectile Calculus & Parametric Trajectories
# Render: manim -pqh unit_01_video_3_projectile_calculus.py Unit01ProjectileCalculus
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


class Unit01ProjectileCalculus(Scene):
    def construct(self):
        # ====================================================================
        # GARAGEBAND TIMESTAMP CONFIGURATION (UPDATE THESE 4 NUMBERS AFTER RECORDING)
        # ====================================================================
        T2 = 55.0                    # "Let's trace a classic AP Physics C example..."
        T3 = 135.0                   # "Now watch how cleanly calculus answers..."
        T4 = 235.0                   # "Before moving on from Unit 1 Kinematics..."
        TOTAL_AUDIO_DURATION = 300.0 # Exact end of your GarageBand .wav export

        # Parametric trajectory functions: r(t) = (4t^2) i + (30t - 5t^2) j
        def x_func(t):
            return 4.0 * t**2

        def y_func(t):
            return 30.0 * t - 5.0 * t**2

        def vx_func(t):
            return 8.0 * t

        def vy_func(t):
            return 30.0 - 10.0 * t

        # ====================================================================
        # [0.0s - T2] SECTION 1: VECTOR CALCULUS SETUP & INDEPENDENCE
        # ====================================================================
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 01: KINEMATICS",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.25)

        title = Text(
            "2D Projectile Calculus & Parametric Trajectories",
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

        setup_card = RoundedRectangle(
            corner_radius=0.14,
            width=11.2,
            height=4.4,
            fill_color=SLATE_CARD,
            fill_opacity=0.9,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).move_to(DOWN * 0.35)

        setup_header = Text(
            "GOLDEN RULE OF 2D VECTOR KINEMATICS",
            font="Arial",
            weight=BOLD,
            font_size=18,
            color=GOLD_ACCENT,
        ).move_to(setup_card.get_top() + DOWN * 0.42)

        r_vec = MathTex(
            r"\vec{r}(t) = x(t)\,\hat{i} + y(t)\,\hat{j}",
            font_size=34,
            color=TEXT_WHITE,
        ).next_to(setup_header, DOWN, buff=0.38)

        v_vec = MathTex(
            r"\vec{v}(t) = \frac{d\vec{r}}{dt} = v_x(t)\,\hat{i} + v_y(t)\,\hat{j}",
            font_size=30,
            color=BLUE_ACCENT,
        ).next_to(r_vec, DOWN, buff=0.32)

        a_vec = MathTex(
            r"\vec{a}(t) = \frac{d\vec{v}}{dt} = a_x(t)\,\hat{i} + a_y(t)\,\hat{j}",
            font_size=30,
            color=GREEN_POS,
        ).next_to(v_vec, DOWN, buff=0.28)

        rule_note = Text(
            "Horizontal (i) and Vertical (j) motions are independent — linked only by scalar time t",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=TEXT_MUTED,
        ).move_to(setup_card.get_bottom() + UP * 0.38)

        # 5.5s total animation inside Section 1
        self.play(FadeIn(setup_card), Write(setup_header), run_time=1.2)
        self.play(Write(r_vec), run_time=1.5)
        self.wait(2.0)
        self.play(Write(v_vec), run_time=1.4)
        self.play(Write(a_vec), FadeIn(rule_note), run_time=1.4)

        # Total elapsed in Sec 1 = 1.5 + 1.2 + 1.5 + 2.0 + 1.4 + 1.4 = 9.0s
        # Reserve 1.0s at the end to clear setup_card cleanly before T2
        self.wait(max(0.5, T2 - 10.0))
        self.play(
            FadeOut(setup_card, setup_header, r_vec, v_vec, a_vec, rule_note),
            run_time=1.0,
        )

        # ====================================================================
        # [T2 - T3] SECTION 2: PARAMETRIC DERIVATIVE TABLE & LIVE TRAJECTORY
        # ====================================================================
        # Left Card: Live 2D Parametric Trajectory Graph
        graph_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=4.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.88,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).move_to(LEFT * 3.3 + DOWN * 0.18)

        g_title = Text(
            "Parametric Trajectory: r(t)",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=GOLD_ACCENT,
        ).move_to(graph_card.get_top() + DOWN * 0.30)

        axes = Axes(
            x_range=[0, 160, 40],
            y_range=[0, 55, 15],
            x_length=5.15,
            y_length=3.15,
            axis_config={"color": TEXT_MUTED, "include_numbers": True, "font_size": 17},
            tips=False,
        ).move_to(graph_card.get_center() + DOWN * 0.15 + RIGHT * 0.1)
        axes.x_axis.numbers.set_color(TEXT_WHITE)
        axes.y_axis.numbers.set_color(TEXT_WHITE)

        ax_labels = axes.get_axis_labels(
            x_label=MathTex(r"x\text{ (m)}", font_size=19, color=TEXT_WHITE),
            y_label=MathTex(r"y\text{ (m)}", font_size=19, color=TEXT_WHITE),
        )

        t_tracker = ValueTracker(0.0)

        traj_curve = always_redraw(
            lambda: axes.plot_parametric_curve(
                lambda t: np.array([x_func(t), y_func(t), 0]),
                t_range=[0, max(0.01, t_tracker.get_value())],
                color=BLUE_ACCENT,
                stroke_width=3.5,
            )
            if t_tracker.get_value() > 0.01
            else VGroup()
        )

        rocket_dot = always_redraw(
            lambda: Dot(
                axes.c2p(x_func(t_tracker.get_value()), y_func(t_tracker.get_value())),
                color=GOLD_ACCENT,
                radius=0.09,
            ).set_z_index(5)
        )

        live_t_lbl = always_redraw(
            lambda: MathTex(
                f"t = {t_tracker.get_value():.1f}\\text{{ s}}\\quad|\\quad x = {x_func(t_tracker.get_value()):.0f}\\text{{ m}}\\quad|\\quad y = {y_func(t_tracker.get_value()):.1f}\\text{{ m}}",
                font_size=18,
                color=TEXT_WHITE,
            ).move_to(graph_card.get_top() + DOWN * 0.62)
        )

        # Right Card: Isolated Component Derivative Table
        math_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=4.85,
            fill_color=SLATE_CARD,
            fill_opacity=0.88,
            stroke_color=BLUE_ACCENT,
            stroke_width=1.5,
        ).move_to(RIGHT * 3.3 + DOWN * 0.18)

        m_title = Text(
            "Component Derivative Table",
            font="Arial",
            weight=BOLD,
            font_size=17,
            color=BLUE_ACCENT,
        ).move_to(math_card.get_top() + DOWN * 0.30)

        r_given = MathTex(
            r"\vec{r}(t) = (4t^2)\,\hat{i} + (30t - 5t^2)\,\hat{j}\text{ m}",
            font_size=21,
            color=GOLD_ACCENT,
        ).next_to(m_title, DOWN, buff=0.18)

        # 2.5s
        self.play(
            FadeIn(graph_card, math_card),
            Write(g_title),
            Write(m_title),
            Create(axes),
            FadeIn(ax_labels, rocket_dot, traj_curve, live_t_lbl),
            Write(r_given),
            run_time=2.5,
        )

        # Split Horizontal (i-hat) vs Vertical (j-hat) columns
        col_i_hdr = MathTex(r"\hat{i}\text{ (Horizontal)}", font_size=20, color=BLUE_ACCENT).move_to(
            math_card.get_center() + LEFT * 1.5 + UP * 0.72
        )
        col_j_hdr = MathTex(r"\hat{j}\text{ (Vertical)}", font_size=20, color=GREEN_POS).move_to(
            math_card.get_center() + RIGHT * 1.5 + UP * 0.72
        )
        col_div = Line(
            math_card.get_center() + UP * 0.9 + DOWN * 0.0,
            math_card.get_center() + DOWN * 1.85,
            color=BORDER_SLATE,
            stroke_width=1.5,
        )

        ix_eq = MathTex(r"x(t) = 4t^2", font_size=20, color=TEXT_WHITE).next_to(col_i_hdr, DOWN, buff=0.22)
        iv_eq = MathTex(r"v_x(t) = 8t", font_size=20, color=TEXT_WHITE).next_to(ix_eq, DOWN, buff=0.20)
        ia_eq = MathTex(r"a_x = +8\text{ m/s}^2", font_size=20, color=GOLD_ACCENT).next_to(iv_eq, DOWN, buff=0.20)

        jy_eq = MathTex(r"y(t) = 30t - 5t^2", font_size=20, color=TEXT_WHITE).next_to(col_j_hdr, DOWN, buff=0.22)
        jv_eq = MathTex(r"v_y(t) = 30 - 10t", font_size=20, color=TEXT_WHITE).next_to(jy_eq, DOWN, buff=0.20)
        ja_eq = MathTex(r"a_y = -10\text{ m/s}^2", font_size=20, color=RED_NEG).next_to(jv_eq, DOWN, buff=0.20)

        self.wait(3.0)
        self.play(FadeIn(col_i_hdr, col_j_hdr, col_div), run_time=1.0)
        self.play(Write(ix_eq), Write(iv_eq), Write(ia_eq), run_time=2.5)
        self.wait(2.5)
        self.play(Write(jy_eq), Write(jv_eq), Write(ja_eq), run_time=2.5)

        # Total elapsed in Sec 2 = 2.5 + 3.0 + 1.0 + 2.5 + 2.5 + 2.5 = 14.0s
        self.wait(max(1.0, (T3 - T2) - 14.0))
        
# ====================================================================
# [T3 - T4] SECTION 3: MAX HEIGHT, IMPACT TIME & IMPACT SPEED
# ====================================================================
# Clear derivative table contents inside math_card to show the 3 FRQ solutions
self.play(
FadeOut(col_i_hdr, col_j_hdr, col_div, ix_eq, iv_eq, ia_eq, jy_eq, jv_eq, ja_eq),
run_time=0.8,
)
# Step 1: Max Height (v_y = 0 -> t = 3s, y_max = 45m)
s1_hdr = Text("1. Max Height (Set v_y = 0, NOT speed = 0):", font="Arial", weight=BOLD, font_size=15, color=GOLD_ACCENT).move_to(
math_card.get_center() + UP * 0.72 + LEFT * 0.15
)
s1_eq = MathTex(
r"30 - 10t = 0 \Rightarrow t = 3\text{ s} \Rightarrow y_{\max} = 45\text{ m}",
font_size=20,
color=TEXT_WHITE,
).next_to(s1_hdr, DOWN, aligned_edge=LEFT, buff=0.10)
# Animate rocket climbing from t=0 to peak t=3.0s
self.play(Write(s1_hdr), run_time=1.2)
self.play(t_tracker.animate.set_value(3.0), Write(s1_eq), run_time=3.5, rate_func=linear)
peak_dot = Dot(axes.c2p(36.0, 45.0), color=GREEN_POS, radius=0.09)
peak_lbl = MathTex(r"(36\text{ m},, 45\text{ m})", font_size=17, color=GREEN_POS).next_to(peak_dot, UP, buff=0.08)
self.play(FadeIn(peak_dot, peak_lbl), run_time=0.8)
# Pause briefly while explaining peak height
sec3_remaining = max(12.0, T4 - T3)
self.wait(sec3_remaining * 0.22)
# Step 2: Ground Impact Time (y(t) = 0 -> t = 6s)
s2_hdr = Text("2. Ground Impact Time (Set y(t) = 0):", font="Arial", weight=BOLD, font_size=15, color=BLUE_ACCENT).next_to(
s1_eq, DOWN, aligned_edge=LEFT, buff=0.22
)
s2_eq = MathTex(
r"t(30 - 5t) = 0 \Rightarrow t = 6\text{ s}\quad (x = 144\text{ m})",
font_size=20,
color=TEXT_WHITE,
).next_to(s2_hdr, DOWN, aligned_edge=LEFT, buff=0.10)
# Animate rocket descending from t=3.0s to ground impact t=6.0s
self.play(Write(s2_hdr), run_time=1.2)
self.play(t_tracker.animate.set_value(6.0), Write(s2_eq), run_time=3.5, rate_func=linear)
impact_dot = Dot(axes.c2p(144.0, 0.0), color=RED_NEG, radius=0.09)
impact_lbl = MathTex(r"t=6\text{ s}", font_size=17, color=RED_NEG).next_to(impact_dot, UP + LEFT * 0.2, buff=0.08)
self.play(FadeIn(impact_dot, impact_lbl), run_time=0.8)
self.wait(sec3_remaining * 0.22)
# Step 3: Impact Speed (Pythagorean Theorem at t = 6s)
s3_hdr = Text("3. Impact Speed (Pythagorean Magnitude at t = 6 s):", font="Arial", weight=BOLD, font_size=15, color=GREEN_POS).next_to(
s2_eq, DOWN, aligned_edge=LEFT, buff=0.22
)
s3_comp = MathTex(
r"v_x(6) = 48\text{ m/s},\quad v_y(6) = -30\text{ m/s}",
font_size=19,
color=TEXT_MUTED,
).next_to(s3_hdr, DOWN, aligned_edge=LEFT, buff=0.08)
s3_eq = MathTex(
r"|\vec{v}(6)| = \sqrt{48^2 + (-30)^2} \approx 56.6\text{ m/s}",
font_size=21,
color=GREEN_POS,
).next_to(s3_comp, DOWN, aligned_edge=LEFT, buff=0.10)
s3_box = SurroundingRectangle(s3_eq, color=GREEN_POS, buff=0.06, corner_radius=0.05)
self.play(Write(s3_hdr), Write(s3_comp), run_time=1.8)
self.play(Write(s3_eq), Create(s3_box), run_time=1.8)
# Hold remaining time in Section 3 until T4
used_sec3 = 0.8 + 1.2 + 3.5 + 0.8 + (sec3_remaining * 0.22) + 1.2 + 3.5 + 0.8 + (sec3_remaining * 0.22) + 1.8 + 1.8
self.wait(max(1.0, (T4 - T3) - used_sec3))
# ====================================================================
# [T4 - END] SECTION 4: 3-STEP EXAM CHECKLIST & UNIT 1 WRAP-UP
# ====================================================================
left_all = VGroup(
graph_card, g_title, axes, ax_labels, traj_curve, rocket_dot, live_t_lbl, peak_dot, peak_lbl, impact_dot, impact_lbl
)
right_all = VGroup(
math_card, m_title, r_given, s1_hdr, s1_eq, s2_hdr, s2_eq, s3_hdr, s3_comp, s3_eq, s3_box
)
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
r"\textbf{UNIT 1 RULE:}\quad \text{Isolate }\hat{i},\hat{j}\quad|\quad \text{Peak: }v_y=0\quad|\quad \text{Ground: }y=0\quad|\quad \text{Speed: }\sqrt{v_x^2+v_y^2}",
font_size=21,
color=TEXT_WHITE,
).move_to(recap_card.get_center())
self.play(FadeIn(recap_card), Write(recap_text), run_time=2.5)
# Hold cleanly until exact end of GarageBand audio
used_sec4 = 1.2 + 2.5
self.wait(max(1.0, (TOTAL_AUDIO_DURATION - T4) - used_sec4))