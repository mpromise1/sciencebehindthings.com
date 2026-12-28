from manim import *
import numpy as np

# ==============================================================================
# GARAGEBAND AUDIO SYNC CONFIGURATION (Edit T2 & T3 after exporting .wav)
# ==============================================================================
T1 = 0.0    # Scene 1 Start: Free-Body Diagram & Differential Equation Setup
T2 = 45.0   # Scene 2 Start: Terminal Velocity Derivation (v_t)
T3 = 85.0   # Scene 3 Start: v(t) Asymptotic Curve vs. Free Fall
TOTAL_DURATION = 135.0
# ==============================================================================

class Unit02Drag(Scene):
    def construct(self):
        self.camera.background_color = "#0E1117"

        title_1 = Text("Velocity-Dependent Drag Force", font_size=36, color=BLUE_B).to_edge(UP)

        sphere = Circle(radius=0.45, color=BLUE_C, fill_color=BLUE_E, fill_opacity=0.85).shift(LEFT * 3.5)
        vec_mg = Arrow(sphere.get_center(), sphere.get_center() + DOWN * 2.2, buff=0, color=RED_C, stroke_width=5)
        lbl_mg = MathTex(r"m\vec{g}", font_size=30, color=RED_C).next_to(vec_mg.get_end(), RIGHT, buff=0.15)

        vec_fd = Arrow(sphere.get_center(), sphere.get_center() + UP * 1.4, buff=0, color=YELLOW, stroke_width=5)
        lbl_fd = MathTex(r"\vec{F}_d = -cv^2\hat{v}", font_size=30, color=YELLOW).next_to(vec_fd.get_end(), RIGHT, buff=0.15)

        ode_group = VGroup(
            MathTex(r"\Sigma F_y = mg - cv^2 = ma", font_size=34, color=WHITE),
            MathTex(r"m\frac{dv}{dt} = mg - cv^2", font_size=36, color=TEAL_C),
            MathTex(r"\frac{dv}{dt} = g - \frac{c}{m}v^2", font_size=36, color=PURPLE_B),
            MathTex(r"\text{Linear drag (low } v\text{): } m\frac{dv}{dt} = mg - bv", font_size=28, color=GREY_B),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.45).shift(RIGHT * 1.5)

        self.play(Write(title_1), FadeIn(sphere), run_time=1.5)
        self.play(GrowArrow(vec_mg), Write(lbl_mg), GrowArrow(vec_fd), Write(lbl_fd), run_time=2.0)
        for line in ode_group:
            self.play(Write(line), run_time=2.0)

        elapsed_1 = self.renderer.time
        if T2 > elapsed_1 + 1.0:
            self.wait(T2 - elapsed_1 - 1.0)
        self.play(FadeOut(Group(*self.mobjects)), run_time=1.0)

        title_2 = Text("Terminal Velocity Equilibrium", font_size=36, color=BLUE_B).to_edge(UP)

        deriv_2 = VGroup(
            MathTex(r"\text{As } t \to \infty, \quad \frac{dv}{dt} \to 0 \quad \text{and} \quad v \to v_t", font_size=30, color=GREY_A),
            MathTex(r"mg - c v_t^2 = 0", font_size=36, color=YELLOW),
            MathTex(r"v_t = \sqrt{\frac{mg}{c}} = \sqrt{\frac{2mg}{\rho C_d A}}", font_size=40, color=GREEN_C),
            MathTex(r"\text{Analytical solution: } v(t) = v_t \tanh!\left(\frac{gt}{v_t}\right)", font_size=32, color=TEAL_C),
        ).arrange(DOWN, buff=0.5).shift(DOWN * 0.2)

        box_2 = SurroundingRectangle(deriv_2[2], color=GREEN_C, buff=0.2)

        for item in deriv_2:
            self.play(Write(item), run_time=2.0)
        self.play(Create(box_2), run_time=1.5)

        elapsed_2 = self.renderer.time
        if T3 > elapsed_2 + 1.0:
            self.wait(T3 - elapsed_2 - 1.0)
        self.play(FadeOut(Group(*self.mobjects)), run_time=1.0)

        title_3 = Text("Velocity vs. Time: Drag vs. Ideal Free Fall", font_size=34, color=BLUE_B).to_edge(UP)

        axes = Axes(
            x_range=[0, 10, 2],
            y_range=[0, 60, 10],
            x_length=7.0,
            y_length=4.5,
            axis_config={"color": GREY_B, "include_tip": True},
        ).shift(DOWN * 0.4 + LEFT * 1.2)

        x_lbl = axes.get_x_axis_label(MathTex(r"t\text{ (s)}"), edge=DOWN, direction=DOWN)
        y_lbl = axes.get_y_axis_label(MathTex(r"v\text{ (m/s)}"), edge=LEFT, direction=LEFT)

        vt_val = 40.0
        g_val = 9.81

        free_fall_curve = axes.plot(lambda t: g_val * t, x_range=[0, 58.0 / g_val], color=RED_B, stroke_width=3)
        drag_curve = axes.plot(lambda t: vt_val * np.tanh(g_val * t / vt_val), x_range=[0, 9.8], color=GREEN_C, stroke_width=4)
        asymptote = DashedLine(axes.c2p(0, vt_val), axes.c2p(9.8, vt_val), color=YELLOW, stroke_width=3)

        vt_label = MathTex(r"v_t = \sqrt{\frac{mg}{c}}", font_size=28, color=YELLOW).next_to(asymptote, UP, buff=0.15)
        ff_label = MathTex(r"v = gt\text{ (no drag)}", font_size=26, color=RED_B).to_edge(RIGHT, buff=0.5).shift(UP * 1.2)
        dr_label = MathTex(r"v(t) = v_t \tanh!\left(\frac{gt}{v_t}\right)", font_size=26, color=GREEN_C).next_to(ff_label, DOWN, buff=0.5, aligned_edge=LEFT)

        self.play(Write(title_3), Create(axes), Write(x_lbl), Write(y_lbl), run_time=2.0)
        self.play(Create(asymptote), Write(vt_label), run_time=1.5)
        self.play(Create(free_fall_curve), Write(ff_label), run_time=2.0)
        self.play(Create(drag_curve), Write(dr_label), run_time=3.0)

        elapsed_3 = self.renderer.time
        if TOTAL_DURATION > elapsed_3:
            self.wait(TOTAL_DURATION - elapsed_3)
