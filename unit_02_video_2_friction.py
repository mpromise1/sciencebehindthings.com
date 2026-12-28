from manim import *
import numpy as np

# ==============================================================================
# GARAGEBAND AUDIO SYNC CONFIGURATION (Edit T2 & T3 after exporting .wav)
# ==============================================================================
T1 = 0.0    # Scene 1 Start: Static vs. Kinetic Friction Breakaway Graph
T2 = 42.0   # Scene 2 Start: Inclined Plane Force Vector Decomposition
T3 = 88.0   # Scene 3 Start: Critical Slip Angle Derivation (tan(theta) = mu_s)
TOTAL_DURATION = 130.0
# ==============================================================================

class Unit02Friction(Scene):
    def construct(self):
        self.camera.background_color = "#0E1117"

        title_1 = Text("Static vs. Kinetic Friction", font_size=36, color=BLUE_B).to_edge(UP)
        axes = Axes(
            x_range=[0, 10, 2],
            y_range=[0, 10, 2],
            x_length=6.5,
            y_length=4.5,
            axis_config={"color": GREY_B, "include_tip": True},
        ).shift(DOWN * 0.4 + LEFT * 1.5)

        x_label = axes.get_x_axis_label(MathTex(r"F_{\text{applied}}\text{ (N)}"), edge=DOWN, direction=DOWN)
        y_label = axes.get_y_axis_label(MathTex(r"f\text{ (N)}"), edge=LEFT, direction=LEFT)

        static_line = axes.plot(lambda x: 1.5 * x, x_range=[0, 5], color=YELLOW, stroke_width=4)
        kinetic_line = axes.plot(lambda x: 4.5, x_range=[5, 9.5], color=GREEN_C, stroke_width=4)
        drop_dash = DashedLine(axes.c2p(5, 7.5), axes.c2p(5, 4.5), color=RED_B, stroke_width=3)

        peak_dot = Dot(axes.c2p(5, 7.5), color=RED)
        peak_label = MathTex(r"f_{s,\max} = \mu_s N", font_size=28, color=RED_B).next_to(peak_dot, UP + RIGHT, buff=0.15)
        kin_label = MathTex(r"f_k = \mu_k N", font_size=28, color=GREEN_C).next_to(kinetic_line, UP, buff=0.2)

        formulas_1 = VGroup(
            MathTex(r"f_s \le \mu_s N", font_size=32, color=YELLOW),
            MathTex(r"f_k = \mu_k N", font_size=32, color=GREEN_C),
            MathTex(r"\mu_s > \mu_k", font_size=32, color=RED_B),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.4).to_edge(RIGHT, buff=0.8)

        self.play(Write(title_1), Create(axes), Write(x_label), Write(y_label), run_time=2.0)
        self.play(Create(static_line), Write(formulas_1[0]), run_time=2.5)
        self.play(FadeIn(peak_dot), Write(peak_label), Write(formulas_1[2]), run_time=2.0)
        self.play(Create(drop_dash), Create(kinetic_line), Write(kin_label), Write(formulas_1[1]), run_time=2.5)

        elapsed_1 = self.renderer.time
        if T2 > elapsed_1 + 1.0:
            self.wait(T2 - elapsed_1 - 1.0)
        self.play(FadeOut(Group(*self.mobjects)), run_time=1.0)

        title_2 = Text("Inclined Plane Vector Decomposition", font_size=34, color=BLUE_B).to_edge(UP)
        theta = 28 * DEGREES

        p_bl = np.array([-4.5, -2.2, 0])
        p_br = np.array([1.5, -2.2, 0])
        p_tr = np.array([1.5, -2.2 + 6.0 * np.tan(theta), 0])
        ramp = Polygon(p_bl, p_br, p_tr, color=GREY_B, fill_color=GREY_E, fill_opacity=0.5)

        block_center = np.array([-1.2, -2.2 + 3.3 * np.tan(theta) + 0.45 / np.cos(theta), 0])
        block = Square(side_length=0.9, color=BLUE_C, fill_color=BLUE_E, fill_opacity=0.8)
        block.rotate(theta).move_to(block_center)

        u_par = np.array([np.cos(theta), np.sin(theta), 0])
        u_perp = np.array([-np.sin(theta), np.cos(theta), 0])

        vec_mg = Arrow(block_center, block_center + DOWN * 2.3, buff=0, color=RED_C, stroke_width=5)
        lbl_mg = MathTex(r"m\vec{g}", font_size=28, color=RED_C).next_to(vec_mg.get_end(), RIGHT, buff=0.1)

        vec_n = Arrow(block_center, block_center + u_perp * 2.3 * np.cos(theta), buff=0, color=TEAL_C, stroke_width=5)
        lbl_n = MathTex(r"\vec{N}", font_size=28, color=TEAL_C).next_to(vec_n.get_end(), UP + LEFT, buff=0.1)

        vec_fs = Arrow(block_center, block_center + u_par * 2.3 * np.sin(theta), buff=0, color=YELLOW, stroke_width=5)
        lbl_fs = MathTex(r"\vec{f}_s", font_size=28, color=YELLOW).next_to(vec_fs.get_end(), UP + RIGHT, buff=0.1)

        comp_perp = DashedLine(block_center, block_center - u_perp * 2.3 * np.cos(theta), color=ORANGE, stroke_width=3)
        comp_par = DashedLine(
            block_center - u_perp * 2.3 * np.cos(theta),
            block_center + DOWN * 2.3,
            color=PURPLE_B,
            stroke_width=3,
        )

        eq_box = VGroup(
            MathTex(r"\Sigma F_{\perp} = N - mg\cos\theta = 0", font_size=28, color=TEAL_C),
            MathTex(r"N = mg\cos\theta", font_size=30, color=TEAL_C),
            MathTex(r"\Sigma F_{\parallel} = mg\sin\theta - f_s = ma", font_size=28, color=PURPLE_B),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).to_edge(RIGHT, buff=0.6)

        self.play(Write(title_2), Create(ramp), FadeIn(block), run_time=2.0)
        self.play(GrowArrow(vec_mg), Write(lbl_mg), GrowArrow(vec_n), Write(lbl_n), GrowArrow(vec_fs), Write(lbl_fs), run_time=2.5)
        self.play(Create(comp_perp), Create(comp_par), run_time=2.0)
        self.play(Write(eq_box), run_time=2.5)

        elapsed_2 = self.renderer.time
        if T3 > elapsed_2 + 1.0:
            self.wait(T3 - elapsed_2 - 1.0)
        self.play(FadeOut(Group(*self.mobjects)), run_time=1.0)

        title_3 = Text("Critical Angle of Repose", font_size=36, color=BLUE_B).to_edge(UP)

        steps = VGroup(
            MathTex(r"\text{At the verge of slipping: } a = 0 \text{ and } f_s = f_{s,\max}", font_size=30, color=GREY_A),
            MathTex(r"mg\sin\theta_c = \mu_s N", font_size=34, color=YELLOW),
            MathTex(r"mg\sin\theta_c = \mu_s (mg\cos\theta_c)", font_size=34, color=TEAL_C),
            MathTex(r"\frac{\sin\theta_c}{\cos\theta_c} = \mu_s", font_size=34, color=PURPLE_B),
            MathTex(r"\tan\theta_c = \mu_s", font_size=44, color=GREEN_C),
        ).arrange(DOWN, buff=0.45).shift(DOWN * 0.2)

        box = SurroundingRectangle(steps[-1], color=GREEN_C, buff=0.2)

        for step in steps:
            self.play(Write(step), run_time=2.0)
        self.play(Create(box), run_time=1.5)

        elapsed_3 = self.renderer.time
        if TOTAL_DURATION > elapsed_3:
            self.wait(TOTAL_DURATION - elapsed_3)
