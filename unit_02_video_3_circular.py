from manim import *
import numpy as np

# ==============================================================================
# GARAGEBAND AUDIO SYNC CONFIGURATION (Edit T2 & T3 after exporting .wav)
# ==============================================================================
T1 = 0.0    # Scene 1 Start: Centripetal Acceleration Vector Geometry
T2 = 45.0   # Scene 2 Start: Conical Pendulum Tension Decomposition
T3 = 90.0   # Scene 3 Start: Frictionless Banked Curve Equation
TOTAL_DURATION = 135.0
# ==============================================================================

class Unit02Circular(Scene):
    def construct(self):
        self.camera.background_color = "#0E1117"

        title_1 = Text("Centripetal Acceleration Geometry", font_size=36, color=BLUE_B).to_edge(UP)
        center = LEFT * 2.5 + DOWN * 0.3
        radius = 2.2
        orbit = Circle(radius=radius, color=GREY_B, stroke_width=3).move_to(center)
        center_dot = Dot(center, color=WHITE)

        angle_tracker = ValueTracker(0.0)

        puck = always_redraw(
            lambda: Dot(
                center + radius * np.array([np.cos(angle_tracker.get_value()), np.sin(angle_tracker.get_value()), 0]),
                color=BLUE_C,
                radius=0.12,
            )
        )

        vel_arrow = always_redraw(
            lambda: Arrow(
                puck.get_center(),
                puck.get_center()
                + 1.5 * np.array([-np.sin(angle_tracker.get_value()), np.cos(angle_tracker.get_value()), 0]),
                buff=0,
                color=GREEN_C,
                stroke_width=4,
            )
        )

        acc_arrow = always_redraw(
            lambda: Arrow(
                puck.get_center(),
                puck.get_center()
                - 1.3 * np.array([np.cos(angle_tracker.get_value()), np.sin(angle_tracker.get_value()), 0]),
                buff=0,
                color=RED_C,
                stroke_width=4,
            )
        )

        legend = VGroup(
            MathTex(r"\vec{v} \perp \vec{r}\text{ (Tangential)}", font_size=28, color=GREEN_C),
            MathTex(r"\vec{a}_c \text{ points inward}", font_size=28, color=RED_C),
            MathTex(r"a_c = \frac{v^2}{r} = \omega^2 r", font_size=36, color=YELLOW),
            MathTex(r"\Sigma F_r = m\frac{v^2}{r}", font_size=36, color=BLUE_B),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.4).to_edge(RIGHT, buff=0.8)

        self.play(Write(title_1), Create(orbit), FadeIn(center_dot), FadeIn(puck), run_time=2.0)
        self.play(GrowArrow(vel_arrow), GrowArrow(acc_arrow), Write(legend), run_time=2.5)
        self.play(angle_tracker.animate.set_value(2 * PI), run_time=6.0, rate_func=linear)

        elapsed_1 = self.renderer.time
        if T2 > elapsed_1 + 1.0:
            self.wait(T2 - elapsed_1 - 1.0)
        self.play(FadeOut(Group(*self.mobjects)), run_time=1.0)

        title_2 = Text("Conical Pendulum Forces", font_size=36, color=BLUE_B).to_edge(UP)
        pivot = np.array([-2.8, 2.2, 0])
        L = 3.4
        phi = 30 * DEGREES
        bob_pos = pivot + np.array([L * np.sin(phi), -L * np.cos(phi), 0])
        orbit_center = np.array([pivot[0], bob_pos[1], 0])

        ceiling = Line(pivot + LEFT * 1.2, pivot + RIGHT * 1.2, color=GREY_B, stroke_width=4)
        string = Line(pivot, bob_pos, color=WHITE, stroke_width=3)
        vertical_ref = DashedLine(pivot, orbit_center, color=GREY_C)
        radial_ref = DashedLine(orbit_center, bob_pos, color=GREY_C)
        bob = Dot(bob_pos, radius=0.15, color=BLUE_C)

        t_vec = Arrow(bob_pos, bob_pos + np.array([-np.sin(phi), np.cos(phi), 0]) * 2.1, buff=0, color=YELLOW, stroke_width=5)
        t_lbl = MathTex(r"\vec{T}", font_size=28, color=YELLOW).next_to(t_vec.get_end(), LEFT, buff=0.1)

        ty_vec = DashedLine(bob_pos, bob_pos + UP * 2.1 * np.cos(phi), color=TEAL_C, stroke_width=3)
        tx_vec = DashedLine(bob_pos + UP * 2.1 * np.cos(phi), t_vec.get_end(), color=PURPLE_B, stroke_width=3)

        mg_vec = Arrow(bob_pos, bob_pos + DOWN * 2.1 * np.cos(phi), buff=0, color=RED_C, stroke_width=5)
        mg_lbl = MathTex(r"m\vec{g}", font_size=28, color=RED_C).next_to(mg_vec.get_end(), RIGHT, buff=0.1)

        eqs_2 = VGroup(
            MathTex(r"\Sigma F_y = T\cos\theta - mg = 0", font_size=28, color=TEAL_C),
            MathTex(r"\Sigma F_r = T\sin\theta = m\frac{v^2}{r}", font_size=28, color=PURPLE_B),
            MathTex(r"\tan\theta = \frac{v^2}{rg}", font_size=34, color=GREEN_C),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.4).to_edge(RIGHT, buff=0.7)

        self.play(Write(title_2), Create(ceiling), Create(string), Create(vertical_ref), Create(radial_ref), FadeIn(bob), run_time=2.0)
        self.play(GrowArrow(t_vec), Write(t_lbl), GrowArrow(mg_vec), Write(mg_lbl), run_time=2.0)
        self.play(Create(ty_vec), Create(tx_vec), Write(eqs_2), run_time=2.5)

        elapsed_2 = self.renderer.time
        if T3 > elapsed_2 + 1.0:
            self.wait(T3 - elapsed_2 - 1.0)
        self.play(FadeOut(Group(*self.mobjects)), run_time=1.0)

        title_3 = Text("Frictionless Banked Curve", font_size=36, color=BLUE_B).to_edge(UP)

        eqs_3 = VGroup(
            MathTex(r"\text{Horizontal axis points toward center of turn:}", font_size=28, color=GREY_A),
            MathTex(r"N\cos\theta = mg", font_size=34, color=TEAL_C),
            MathTex(r"N\sin\theta = m\frac{v^2}{r}", font_size=34, color=PURPLE_B),
            MathTex(r"\tan\theta = \frac{v^2}{rg} \implies v_{\text{design}} = \sqrt{rg\tan\theta}", font_size=36, color=GREEN_C),
        ).arrange(DOWN, buff=0.5).shift(DOWN * 0.2)

        box_3 = SurroundingRectangle(eqs_3[-1], color=GREEN_C, buff=0.2)

        for eq in eqs_3:
            self.play(Write(eq), run_time=2.0)
        self.play(Create(box_3), run_time=1.5)

        elapsed_3 = self.renderer.time
        if TOTAL_DURATION > elapsed_3:
            self.wait(TOTAL_DURATION - elapsed_3)
