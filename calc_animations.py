from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP CALCULUS AB & BC MANIM ANIMATION SUITE (UNITS 01-10)
# Render command: manim -qh calc_animations.py Unit01SqueezeLimit
# ============================================================================

NAVY_BG = "#0F172A"
GOLD_ACCENT = "#F59E0B"
CYAN_ACCENT = "#38BDF8"
SLATE_LIGHT = "#E2E8F0"

def make_header(unit_tag: str, title_text: str) -> VGroup:
    tag = Text(unit_tag, font="Inter", weight=BOLD, font_size=18, color=GOLD_ACCENT)
    title = Text(title_text, font="Inter", weight=BOLD, font_size=26, color=WHITE)
    header = VGroup(tag, title).arrange(DOWN, aligned_edge=LEFT, buff=0.1)
    header.to_corner(UL, buff=0.4)
    return header

# ============================================================================
# SCENE 1 (UNIT 01): SQUEEZE THEOREM — -x^2 <= x^2 cos(1/x^2) <= x^2
# ============================================================================
class Unit01SqueezeLimit(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 01 • LIMITS & CONTINUITY", "Squeeze Theorem: -x² ≤ x² cos(1/x²) ≤ x²")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[-1.2, 1.2, 0.5],
            y_range=[-1.2, 1.2, 0.5],
            x_length=6.8,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.4)

        upper = axes.plot(lambda x: x**2, x_range=[-1.05, 1.05], color=GOLD_ACCENT, stroke_width=3.5)
        lower = axes.plot(lambda x: -(x**2), x_range=[-1.05, 1.05], color=GOLD_ACCENT, stroke_width=3.5)
        osc = axes.plot(
            lambda x: (x**2) * np.cos(1.0 / (x**2)) if abs(x) > 0.04 else 0.0,
            x_range=[-1.05, 1.05],
            color=CYAN_ACCENT,
            stroke_width=3,
            use_smoothing=False,
        )

        notes = VGroup(
            MathTex(r"y = x^2 \to 0", font_size=26, color=GOLD_ACCENT),
            MathTex(r"y = x^2 \cos(1/x^2)", font_size=26, color=CYAN_ACCENT),
            MathTex(r"y = -x^2 \to 0", font_size=26, color=GOLD_ACCENT),
            MathTex(r"\lim_{x \to 0} x^2 \cos(1/x^2) = 0", font_size=26, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).to_edge(RIGHT, buff=0.45).shift(DOWN * 0.3)

        self.play(Create(axes), Create(upper), Create(lower), Write(notes[0]), Write(notes[2]))
        self.play(Create(osc), Write(notes[1]), run_time=3)
        self.play(Write(notes[3]))
        self.wait(1.5)

# ============================================================================
# SCENE 2 (UNIT 02): SECANT SLOPE LIMIT CONVERGING TO TANGENT LINE (h -> 0)
# ============================================================================
class Unit02SecantToTangent(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 02 • DIFFERENTIATION FUNDAMENTALS", "Limit Definition: Secant Line → Tangent Line as h → 0")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 4.5, 1],
            y_range=[0, 6.0, 1],
            x_length=6.6,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.5)

        f = lambda x: 0.3 * (x**2) + 0.8
        curve = axes.plot(f, x_range=[0.2, 4.1], color=CYAN_ACCENT, stroke_width=4)
        a_val = 1.5
        h_tracker = ValueTracker(2.0)

        dot_a = Dot(axes.c2p(a_val, f(a_val)), color=GOLD_ACCENT, radius=0.08)
        dot_b = always_redraw(
            lambda: Dot(axes.c2p(a_val + h_tracker.get_value(), f(a_val + h_tracker.get_value())), color=WHITE, radius=0.07)
        )
        secant = always_redraw(
            lambda: Line(
                axes.c2p(0.4, f(a_val) + ((f(a_val + h_tracker.get_value()) - f(a_val)) / h_tracker.get_value()) * (0.4 - a_val)),
                axes.c2p(4.0, f(a_val) + ((f(a_val + h_tracker.get_value()) - f(a_val)) / h_tracker.get_value()) * (4.0 - a_val)),
                color=GOLD_ACCENT,
                stroke_width=3.5,
            )
        )

        eq_box = VGroup(
            MathTex(r"m_{\text{sec}} = \frac{f(a+h) - f(a)}{h}", font_size=26, color=GOLD_ACCENT),
            MathTex(r"f'(a) = \lim_{h \to 0} \frac{f(a+h) - f(a)}{h}", font_size=26, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.4).to_edge(RIGHT, buff=0.45)

        self.play(Create(axes), Create(curve), FadeIn(dot_a), Write(eq_box[0]))
        self.add(dot_b, secant)
        self.play(h_tracker.animate.set_value(0.02), run_time=3.5)
        self.play(Write(eq_box[1]))
        self.wait(1.5)

# ============================================================================
# SCENE 3 (UNIT 03): IMPLICIT CURVE x^2 - xy + y^2 = 3 & HORIZONTAL TANGENTS
# ============================================================================
class Unit03ImplicitCurve(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 03 • CHAIN RULE & IMPLICIT CURVES", "Implicit Curve x² - xy + y² = 3: Horizontal Tangents")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[-3, 3, 1],
            y_range=[-3, 3, 1],
            x_length=5.0,
            y_length=4.5,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 2.4)

        curve = axes.plot_implicit_curve(lambda x, y: x**2 - x * y + y**2 - 3, color=CYAN_ACCENT, stroke_width=4)
        top_pt = Dot(axes.c2p(1, 2), color=GOLD_ACCENT, radius=0.09)
        bot_pt = Dot(axes.c2p(-1, -2), color=GOLD_ACCENT, radius=0.09)
        top_tan = Line(axes.c2p(-0.3, 2), axes.c2p(2.3, 2), color=GOLD_ACCENT, stroke_width=3)
        bot_tan = Line(axes.c2p(-2.3, -2), axes.c2p(0.3, -2), color=GOLD_ACCENT, stroke_width=3)

        info = VGroup(
            MathTex(r"2x - (y + x y') + 2y y' = 0", font_size=24, color=SLATE_LIGHT),
            MathTex(r"\frac{dy}{dx} = \frac{y - 2x}{2y - x}", font_size=28, color=CYAN_ACCENT),
            MathTex(r"\text{Horizontal Tangents } (y = 2x):", font_size=24, color=GOLD_ACCENT),
            MathTex(r"(1, 2) \text{ and } (-1, -2)", font_size=26, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).to_edge(RIGHT, buff=0.45).shift(DOWN * 0.2)

        self.play(Create(axes), Create(curve), Write(info[0]), Write(info[1]))
        self.play(FadeIn(top_pt), FadeIn(bot_pt), Create(top_tan), Create(bot_tan), Write(info[2]), Write(info[3]))
        self.wait(1.5)

# ============================================================================
# SCENE 4 (UNIT 04): RELATED RATES CONICAL TANK (r/h = 1/3 SIMILAR TRIANGLES)
# ============================================================================
class Unit04RelatedRatesCone(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 04 • RELATED RATES", "Conical Tank Filling: Similar Triangles r/h = R/H")
        self.play(FadeIn(header))

        apex = LEFT * 3.2 + DOWN * 2.2
        top_l = apex + UP * 4.0 + LEFT * 1.4
        top_r = apex + UP * 4.0 + RIGHT * 1.4
        cone_walls = VGroup(Line(apex, top_l, color=SLATE_LIGHT, stroke_width=3.5), Line(apex, top_r, color=SLATE_LIGHT, stroke_width=3.5))

        h_tracker = ValueTracker(1.2)
        water = always_redraw(
            lambda: Polygon(
                apex,
                apex + UP * h_tracker.get_value() + LEFT * (0.35 * h_tracker.get_value()),
                apex + UP * h_tracker.get_value() + RIGHT * (0.35 * h_tracker.get_value()),
                color=CYAN_ACCENT,
                fill_opacity=0.45,
                stroke_width=2,
            )
        )

        eqs = VGroup(
            MathTex(r"\frac{r}{h} = \frac{4}{12} = \frac{1}{3} \Rightarrow r = \frac{h}{3}", font_size=26, color=GOLD_ACCENT),
            MathTex(r"V = \frac{1}{3}\pi r^2 h = \frac{\pi}{27} h^3", font_size=26, color=CYAN_ACCENT),
            MathTex(r"\frac{dV}{dt} = \frac{\pi}{9} h^2 \frac{dh}{dt}", font_size=28, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.42).to_edge(RIGHT, buff=0.55)

        self.play(Create(cone_walls), Write(eqs[0]))
        self.add(water)
        self.play(h_tracker.animate.set_value(3.4), Write(eqs[1]), Write(eqs[2]), run_time=3.5)
        self.wait(1.5)

# ============================================================================
# SCENE 5 (UNIT 05): READING THE GRAPH OF f'(x) — EXTREMA & INFLECTION
# ============================================================================
class Unit05GraphOfFPrime(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 05 • ANALYTICAL APPLICATIONS", "Reading the Graph of f'(x): Extrema & Inflection Points")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[-3, 3, 1],
            y_range=[-4.5, 5.5, 2],
            x_length=6.4,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.7)

        fp_curve = axes.plot(lambda x: x**2 - 4, x_range=[-2.6, 2.6], color=CYAN_ACCENT, stroke_width=4)
        max_dot = Dot(axes.c2p(-2, 0), color=GOLD_ACCENT, radius=0.09)
        min_dot = Dot(axes.c2p(2, 0), color=GOLD_ACCENT, radius=0.09)
        inf_dot = Dot(axes.c2p(0, -4), color=RED_C, radius=0.09)

        legend = VGroup(
            MathTex(r"y = f'(x) = x^2 - 4", font_size=25, color=CYAN_ACCENT),
            MathTex(r"x = -2:\ f' \text{ goes } + \to - \text{ (Rel Max)}", font_size=22, color=GOLD_ACCENT),
            MathTex(r"x = +2:\ f' \text{ goes } - \to + \text{ (Rel Min)}", font_size=22, color=GOLD_ACCENT),
            MathTex(r"x = 0:\ \text{Valley of } f' \text{ (Inflection)}", font_size=22, color=RED_C),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).to_edge(RIGHT, buff=0.35)
        self.play(Create(axes), Create(fp_curve), Write(legend[0]))
        self.play(FadeIn(max_dot), Write(legend[1]), FadeIn(min_dot), Write(legend[2]))
        self.play(FadeIn(inf_dot), Write(legend[3]))
        self.wait(1.5)
# ============================================================================
# SCENE 6 (UNIT 06): FTC PART 1 ACCUMULATION AREA g(x) = \int_0^x f(t) dt
# ============================================================================
class Unit06FTCAccumulation(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 06 • INTEGRATION & FTC", "FTC Accumulation Function: g(x) = ∫₀ˣ f(t) dt")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 4.5, 1],
            y_range=[0, 4.5, 1],
            x_length=6.4,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.7)

        f = lambda t: 0.4 * (t - 2) ** 2 + 1.2
        curve = axes.plot(f, x_range=[0, 4.2], color=CYAN_ACCENT, stroke_width=4)
        x_tracker = ValueTracker(0.5)

        shaded = always_redraw(
            lambda: axes.get_area(curve, x_range=[0, x_tracker.get_value()], color=GOLD_ACCENT, opacity=0.45)
        )
        sweep_line = always_redraw(
            lambda: Line(
                axes.c2p(x_tracker.get_value(), 0),
                axes.c2p(x_tracker.get_value(), f(x_tracker.get_value())),
                color=GOLD_ACCENT,
                stroke_width=3,
            )
        )

        notes = VGroup(
            MathTex(r"g(x) = \int_0^x f(t)\,dt", font_size=26, color=GOLD_ACCENT),
            MathTex(r"g'(x) = f(x) > 0", font_size=26, color=CYAN_ACCENT),
            MathTex(r"g''(x) = f'(x)", font_size=26, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.42).to_edge(RIGHT, buff=0.6)

        self.play(Create(axes), Create(curve), Write(notes[0]))
        self.add(shaded, sweep_line)
        self.play(x_tracker.animate.set_value(3.8), Write(notes[1]), Write(notes[2]), run_time=3.5)
        self.wait(1.5)

# ============================================================================
# SCENE 7 (UNIT 07): LOGISTIC GROWTH CURVE P(t) = L / (1 + A e^{-kt}) & P = L/2
# ============================================================================
class Unit07LogisticSlopeField(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 07 • DIFFERENTIAL EQUATIONS (BC)", "Logistic Growth: Carrying Capacity L & Inflection at P = L/2")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[0, 6.5, 1],
            y_range=[0, 1.25, 0.5],
            x_length=6.6,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.6)

        cap_line = DashedLine(axes.c2p(0, 1.0), axes.c2p(6.2, 1.0), color=GOLD_ACCENT, stroke_width=3)
        p_curve = axes.plot(lambda t: 1.0 / (1.0 + 9.0 * np.exp(-1.1 * t)), x_range=[0, 6.2], color=CYAN_ACCENT, stroke_width=4)
        inf_pt = Dot(axes.c2p(np.log(9) / 1.1, 0.5), color=RED_C, radius=0.09)

        notes = VGroup(
            MathTex(r"\frac{dP}{dt} = kP\left(1 - \frac{P}{L}\right)", font_size=25, color=CYAN_ACCENT),
            MathTex(r"\lim_{t \to \infty} P(t) = L", font_size=25, color=GOLD_ACCENT),
            MathTex(r"\text{Max Rate at } P = L/2", font_size=24, color=RED_C),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.4).to_edge(RIGHT, buff=0.45)

        self.play(Create(axes), Create(cap_line), Write(notes[0]), Write(notes[1]))
        self.play(Create(p_curve), FadeIn(inf_pt), Write(notes[2]), run_time=3)
        self.wait(1.5)

# ============================================================================
# SCENE 8 (UNIT 08): WASHER VOLUME REGION (y = 4 AND y = x^2 AROUND y = 5)
# ============================================================================
class Unit08WasherRevolution(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 08 • APPLICATIONS OF INTEGRATION", "Shifted-Axis Washer: R(x) = 5 - x² vs. r(x) = 5 - 4")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[-2.5, 2.5, 1],
            y_range=[0, 6.2, 1],
            x_length=6.4,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.7)

        parab = axes.plot(lambda x: x**2, x_range=[-2.1, 2.1], color=CYAN_ACCENT, stroke_width=4)
        top_ln = axes.plot(lambda x: 4.0, x_range=[-2.1, 2.1], color=SLATE_LIGHT, stroke_width=3.5)
        axis_ln = DashedLine(axes.c2p(-2.4, 5.0), axes.c2p(2.4, 5.0), color=GOLD_ACCENT, stroke_width=3)
        region = axes.get_area(top_ln, x_range=[-2, 2], bounded_graph=parab, color=CYAN_ACCENT, opacity=0.35)

        notes = VGroup(
            MathTex(r"\text{Axis: } y = 5", font_size=25, color=GOLD_ACCENT),
            MathTex(r"R(x) = 5 - x^2", font_size=25, color=CYAN_ACCENT),
            MathTex(r"r(x) = 5 - 4 = 1", font_size=25, color=SLATE_LIGHT),
            MathTex(r"V = \pi \int_{-2}^2 [R^2 - r^2]\,dx", font_size=24, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).to_edge(RIGHT, buff=0.4)

        self.play(Create(axes), Create(parab), Create(top_ln), FadeIn(region), Create(axis_ln))
        self.play(Write(notes), run_time=2.5)
        self.wait(1.5)

# ============================================================================
# SCENE 9 (UNIT 09): POLAR SECTOR AREA — CIRCLE r = 3 cos(θ) & CARDIOID r = 1 + cos(θ)
# ============================================================================
class Unit09PolarAreaCurves(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 09 • POLAR CALCULUS (BC)", "Polar Sector Area: A = ½ ∫ (R(θ)² - r(θ)²) dθ")
        self.play(FadeIn(header))

        plane = PolarPlane(radius_max=3.2, size=4.6).shift(DOWN * 0.45 + LEFT * 2.1)
        circle = plane.plot_polar_graph(lambda t: 3 * np.cos(t), [0, np.pi], color=GOLD_ACCENT, stroke_width=4)
        cardioid = plane.plot_polar_graph(lambda t: 1 + np.cos(t), [0, 2 * np.pi], color=CYAN_ACCENT, stroke_width=4)

        notes = VGroup(
            MathTex(r"r_1 = 3\cos\theta", font_size=26, color=GOLD_ACCENT),
            MathTex(r"r_2 = 1 + \cos\theta", font_size=26, color=CYAN_ACCENT),
            MathTex(r"\text{Intersect: } \theta = \pi/3", font_size=25, color=WHITE),
            MathTex(r"A = \frac{1}{2}\int_0^{\pi/3} [r_1^2 - r_2^2]\,d\theta", font_size=24, color=WHITE),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.38).to_edge(RIGHT, buff=0.45)

        self.play(Create(plane), Create(circle), Create(cardioid), Write(notes[0]), Write(notes[1]))
        self.play(Write(notes[2]), Write(notes[3]), run_time=2)
        self.wait(1.5)

# ============================================================================
# SCENE 10 (UNIT 10): MACLAURIN POLYNOMIALS P_1, P_3, P_5 CONVERGING TO sin(x)
# ============================================================================
class Unit10TaylorConvergence(Scene):
    def construct(self):
        self.camera.background_color = NAVY_BG
        header = make_header("UNIT 10 • INFINITE SERIES & TAYLOR (BC)", "Maclaurin Polynomials P₁, P₃, P₅ Converging to sin(x)")
        self.play(FadeIn(header))

        axes = Axes(
            x_range=[-4.5, 4.5, 1.57],
            y_range=[-2.0, 2.0, 1.0],
            x_length=6.8,
            y_length=4.4,
            axis_config={"color": SLATE_LIGHT},
        ).shift(DOWN * 0.45 + LEFT * 1.5)

        sin_g = axes.plot(np.sin, x_range=[-4.3, 4.3], color=WHITE, stroke_width=4)
        p1 = axes.plot(lambda x: x, x_range=[-2.0, 2.0], color=RED_C, stroke_width=3)
        p3 = axes.plot(lambda x: x - (x**3) / 6.0, x_range=[-3.2, 3.2], color=GOLD_ACCENT, stroke_width=3.5)
        p5 = axes.plot(lambda x: x - (x**3) / 6.0 + (x**5) / 120.0, x_range=[-4.1, 4.1], color=CYAN_ACCENT, stroke_width=4)

        legend = VGroup(
            MathTex(r"y = \sin x", font_size=25, color=WHITE),
            MathTex(r"P_1(x) = x", font_size=24, color=RED_C),
            MathTex(r"P_3(x) = x - x^3/3!", font_size=24, color=GOLD_ACCENT),
            MathTex(r"P_5(x) = x - x^3/3! + x^5/5!", font_size=23, color=CYAN_ACCENT),
        ).arrange(DOWN, aligned_edge=LEFT, buff=0.35).to_edge(RIGHT, buff=0.35)

        self.play(Create(axes), Create(sin_g), Write(legend[0]))
        self.play(Create(p1), Write(legend[1]), run_time=1.5)
        self.play(Transform(p1, p3), Write(legend[2]), run_time=1.8)
        self.play(Transform(p1, p5), Write(legend[3]), run_time=1.8)
        self.wait(1.5)
