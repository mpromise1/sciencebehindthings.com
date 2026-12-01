from manim import *

class KinematicsSecret(Scene):
    def construct(self):
        # Scene 1: Title & The 3-Step Setup
        title = Text("The 1 Secret to Solving ANY Kinematics Problem", font_size=36, color=BLUE)
        self.play(Write(title))
        self.wait(1.5)
        self.play(title.animate.to_edge(UP))

        steps = VGroup(
            Text("1. Lock your coordinate axes (+x, +y)", font_size=28),
            Text("2. Split 2D into independent x and y tables (linked by t)", font_size=28),
            Text("3. Test: Is acceleration a constant, or a(t), a(v), a(x)?", font_size=28, color=YELLOW)
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.5).next_to(title, DOWN, buff=0.8)

        for step in steps:
            self.play(FadeIn(step, shift=RIGHT))
            self.wait(1.5)
        self.wait(2)
        self.play(FadeOut(steps))

        # Scene 2: The Calculus Ladder
        pos = MathTex("x(t)", font_size=48)
        vel = MathTex("v(t)", font_size=48)
        acc = MathTex("a(t)", font_size=48)
        ladder = VGroup(pos, vel, acc).arrange(DOWN, buff=1.5).shift(LEFT * 2)

        down_1 = Arrow(pos.get_bottom(), vel.get_top(), color=RED)
        down_2 = Arrow(vel.get_bottom(), acc.get_top(), color=RED)
        deriv_lbl1 = MathTex(r"\frac{d}{dt}", color=RED, font_size=32).next_to(down_1, LEFT)
        deriv_lbl2 = MathTex(r"\frac{d}{dt}", color=RED, font_size=32).next_to(down_2, LEFT)

        up_1 = Arrow(acc.get_right() + UP*0.2, vel.get_right() + DOWN*0.2, color=GREEN)
        up_2 = Arrow(vel.get_right() + UP*0.2, pos.get_right() + DOWN*0.2, color=GREEN)
        int_lbl1 = MathTex(r"\int_{t_0}^{t} a(t)\,dt", color=GREEN, font_size=32).next_to(up_1, RIGHT)
        int_lbl2 = MathTex(r"\int_{t_0}^{t} v(t)\,dt", color=GREEN, font_size=32).next_to(up_2, RIGHT)

        self.play(Write(ladder))
        self.play(GrowArrow(down_1), Write(deriv_lbl1), GrowArrow(down_2), Write(deriv_lbl2))
        self.wait(1.5)
        self.play(GrowArrow(up_1), Write(int_lbl1), GrowArrow(up_2), Write(int_lbl2))
        self.wait(2.5)
        self.play(FadeOut(VGroup(ladder, down_1, down_2, deriv_lbl1, deriv_lbl2, up_1, up_2, int_lbl1, int_lbl2)))

        # Scene 3: Worked Non-Constant Acceleration Example
        prob = MathTex(r"a(t) = 4t\text{ m/s}^2, \quad v(0) = 0\text{ m/s}", font_size=36, color=YELLOW).to_edge(UP, buff=1.3)
        step1 = MathTex(r"v(t) = \int_0^t 4t\,dt = 2t^2\text{ m/s}", font_size=36).next_to(prob, DOWN, buff=0.7)
        step2 = MathTex(r"\Delta x = \int_0^3 2t^2\,dt = \left[\frac{2}{3}t^3\right]_0^3 = 18\text{ m}", font_size=36, color=GREEN).next_to(step1, DOWN, buff=0.7)

        self.play(Write(prob))
        self.wait(1.5)
        self.play(Write(step1))
        self.wait(1.5)
        self.play(Write(step2))
        self.wait(3)