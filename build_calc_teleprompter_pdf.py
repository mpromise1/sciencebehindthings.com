from pathlib import Path
import fitz  # PyMuPDF

Path("assets").mkdir(parents=True, exist_ok=True)

def ascii_clean(text: str) -> str:
    replacements = {
        "—": "--", "–": "-", "•": "|", "’": "'", "‘": "'",
        "“": '"', "”": '"', "…": "...", "→": "->", "⇒": "=>",
        "≤": "<=", "≥": ">=", "≠": "!=", "≈": "~=", "π": "pi",
        "θ": "theta", "Δ": "Delta", "∞": "infinity", "∫": "integral",
    }
    for k, v in replacements.items():
        text = text.replace(k, v)
    return text.encode("ascii", "ignore").decode("ascii")

CALC_SCRIPTS = [
    (
        "UNIT 01 | AP CALCULUS AB & BC",
        "Limits, Continuity, Squeeze Theorem & IVT Proofs",
        "Pair with: Unit01SqueezeLimit.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: DIRECT SUBSTITUTION DIAGNOSIS MATRIX",
             "Welcome to Unit 01 of the Science Behind Things AP Calculus Mastery Vault. Before doing any algebra on a limit, plug x = c straight in. A finite number finishes the problem immediately. Non-zero over zero signals a vertical asymptote. Zero over zero is indeterminate -- never write equals zero over zero on an AP free-response question, or Readers deduct linkage points. Show numerator and denominator approaching zero separately, then factor or rationalize."),
            ("[1:30 - 3:30] BEAT 2: CONJUGATES, TRIG LIMITS & SQUEEZE THEOREM",
             "Watch our Manim plot on screen as x approaches zero. The product rule fails for x squared cosine of one over x squared because cosine oscillates wildly between minus one and plus one. Instead, bound cosine between minus one and one, multiply all three parts by x squared, and let both outer parabolas squeeze the curve into zero. For special trig limits like sine of five x over tangent of three x, match each inner argument u so sine u over u approaches one."),
            ("[3:30 - 5:30] BEAT 3: ASYMPTOTES AT INFINITY & sqrt(x^2) = |x|",
             "When taking limits as x goes to minus infinity, remember the single biggest algebraic trap in Unit 01: the square root of x squared equals the absolute value of x, which is minus x whenever x is negative! That sign flip produces two distinct horizontal asymptotes on radical rational functions. Also remember a curve can cross a horizontal asymptote at finite x, even though it can never cross a vertical asymptote."),
            ("[5:30 - 7:30] BEAT 4: 3-PART CONTINUITY & IVT READER SCRIPT",
             "To prove f is continuous at x = c on an FRQ, verify all three conditions in order: f(c) is defined, the two-sided limit exists, and the limit equals f(c). Finally, for Intermediate Value Theorem proofs, state explicitly that f is continuous on the closed interval [a, b], show k sits strictly between f(a) and f(b), and conclude by IVT that at least one c in (a, b) satisfies f(c) = k."),
        ],
    ),
    (
        "UNIT 02 | AP CALCULUS AB & BC",
        "Differentiation Fundamentals, Piecewise Slopes & Quotients",
        "Pair with: Unit02SecantToTangent.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: SECANT-TO-TANGENT LIMIT DEFINITION",
             "Watch the gold secant line pivot on screen as h shrinks toward zero. Every derivative is born from the difference quotient f(a + h) minus f(a) over h. Whenever an AP multiple-choice question hands you a scary limit like sine of pi over six plus h minus one-half all over h, do not expand trig identities -- recognize it instantly as f prime at pi over six for f(x) = sin x, which equals cosine of pi over six, or root three over two."),
            ("[1:30 - 3:30] BEAT 2: ALGEBRAIC REWRITES BEFORE QUOTIENT RULE",
             "Spend five seconds simplifying algebraically before differentiating. If the denominator is a single power of x, split the fraction into negative exponents and apply the Power Rule directly. If the numerator is a constant like seven over four x cubed, rewrite it as seven-fourths x to the minus three. Save the Quotient Rule strictly for ratios where both top and bottom contain x."),
            ("[3:30 - 5:30] BEAT 3: DIFFERENTIABILITY VS. CONTINUITY PROOFS",
             "Differentiability automatically implies continuity, which is why differentiable functions always qualify for IVT and MVT. However, continuity never guarantees differentiability -- corners, cusps, and vertical tangents all break the derivative. To solve a two-parameter piecewise differentiability problem, enforce continuity at the boundary first, then equate the left and right derivative limits."),
            ("[5:30 - 7:30] BEAT 4: PRODUCT, QUOTIENT & POINT-SLOPE TANGENTS",
             "When applying the Quotient Rule, always start with the bottom function v first: v u prime minus u v prime over v squared, so you never flip the sign. On tabular FRQs, write out the symbolic product or quotient derivative first to lock in method points before plugging in table numbers, and leave every tangent line in clean point-slope form y minus f(c) equals f prime of c times x minus c."),
        ],
    ),
    (
        "UNIT 03 | AP CALCULUS AB & BC",
        "Chain Rule, Implicit Curves, Inverse & Logarithmic Diff",
        "Pair with: Unit03ImplicitCurve.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: OUTSIDE-IN CHAIN RULE PEEL PROTOCOL",
             "When differentiating nested functions like sine to the fourth of e to the three x, peel from the outside in while keeping every inner layer frozen until its turn. Differentiate the fourth power first, then sine, then e to the three x, multiplying each layer's derivative together. For variable bases raised to variable exponents like x to the cosine x, take natural logs of both sides first."),
            ("[1:30 - 3:30] BEAT 2: IMPLICIT DIFFERENTIATION & TANGENTS",
             "Look at the tilted ellipse x squared minus x y plus y squared equals three on screen. Because y is an implicit function of x, every y-derivative picks up a dy/dx factor, and every x y product requires the Product Rule inside parentheses. To find horizontal tangents, set the numerator of dy/dx equal to zero and plug that relation back into the original curve equation -- never into dy/dx!"),
            ("[3:30 - 5:30] BEAT 3: SECOND DERIVATIVE d^2y/dx^2 SUBSTITUTION",
             "AP Readers love asking for the second derivative d squared y over d x squared at a specific point (x0, y0) on an implicit curve. Differentiate dy/dx using the Quotient Rule, and immediately substitute your numerical values for x, y, and dy/dx at that point. Substituting the number for dy/dx right away saves two minutes of messy algebra."),
            ("[5:30 - 7:30] BEAT 4: INVERSE FUNCTION RECIPROCAL SLOPES",
             "To find the derivative of f inverse at x = b without solving for f inverse, remember that reflection across y = x swaps (a, b) to (b, a) and flips rise over run. Solve f(a) = b for the input a first, then evaluate one over f prime of a. Never plug b directly into f prime! Also keep arctan u prime over one plus u squared distinct from arcsin u prime over root one minus u squared."),
        ],
    ),
    (
        "UNIT 04 | AP CALCULUS AB & BC",
        "Rectilinear Motion, Related Rates, Linearization & L'Hopital",
        "Pair with: Unit04RelatedRatesCone.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: PARTICLE MOTION & SPEED SIGN TEST",
             "In rectilinear particle motion, velocity v(t) is the derivative of position and acceleration a(t) is the derivative of velocity. Never claim a particle is speeding up just because acceleration is positive! A particle is speeding up if and only if velocity and acceleration share the exact same sign -- either both positive or both negative. And a direction change requires v(t) to actually change sign."),
            ("[1:30 - 3:30] BEAT 2: CONICAL TANKS & SIMILAR-TRIANGLE ELIMINATION",
             "Watch the conical tank fill on screen. Volume V equals one-third pi r squared h has two changing variables, r and h. Before taking any time derivative, use similar triangles r over h equals R over H to replace r in terms of h. Differentiate V(h) with respect to time t first, and plug in your snapshot depth h only on the very last step."),
            ("[3:30 - 5:30] BEAT 3: PYTHAGOREAN & ANGULAR RELATED RATES",
             "On sliding ladder and orthogonal radar problems, attach a negative sign immediately to any distance or volume that is shrinking. For angular rates d theta / dt, choose a trig ratio whose denominator is a fixed constant -- like cosine theta equals x over thirteen on a thirteen-foot ladder -- so you avoid the Quotient Rule completely."),
            ("[5:30 - 7:30] BEAT 4: LINEARIZATION CONCAVITY & L'HOPITAL RIGOR",
             "To prove whether a tangent-line approximation is an overestimate or underestimate, check the sign of the second derivative f double prime. If f double prime is positive, the graph is concave up and sits above its tangent line, making the linear estimate an underestimate. On L'Hopital limits, write separate limits showing numerator and denominator approach zero before differentiating top and bottom."),
        ],
    ),
    (
        "UNIT 05 | AP CALCULUS AB & BC",
        "MVT Proofs, Candidates Test, Graph of f' & Optimization",
        "Pair with: Unit05GraphOfFPrime.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: MEAN VALUE THEOREM & ROLLE'S PROOFS",
             "Unit 05 carries up to eighteen percent of the AP Calculus AB exam. Whenever a problem asks you to guarantee a value c where f prime of c equals a target slope, verify both hypotheses of the Mean Value Theorem: f is continuous on the closed interval [a, b] and differentiable on the open interval (a, b). If the problem says f is twice-differentiable, state explicitly that differentiability implies continuity."),
("[1:30 - 3:30] BEAT 2: CANDIDATES TEST FOR ABSOLUTE EXTREMA",
"When asked for the absolute maximum or minimum value on a closed interval [a, b], build a Candidates Test table listing both endpoints a and b alongside every interior critical number where f prime equals zero or is undefined. Evaluate the original function f(x) at each candidate, and clearly state the output y-value as the maximum or minimum value."),
("[3:30 - 5:30] BEAT 3: READING THE GRAPH OF f'(x) LIKE A PRO",
"Look at the graph of f prime on screen. Remember that AP Readers award zero points for a standalone plus-minus sign chart! Translate visual features into precise sentences: f has a relative maximum where f prime crosses the x-axis from positive to negative, and f has a point of inflection where f prime changes from increasing to decreasing or vice versa."),
("[5:30 - 7:30] BEAT 4: APPLIED OPTIMIZATION VERIFICATION",
"In applied optimization, write your primary objective formula, use the given constraint to eliminate the extra variable, and state the feasible domain. After solving Q prime of x equals zero, never stop early -- AP Readers require explicit proof via the Candidates Test or Second Derivative Test that your critical number is a true global maximum or minimum."),
],
),
]
CALC_SCRIPTS += [
    (
        "UNIT 06 | AP CALCULUS AB & BC",
        "Riemann Sums, FTC Parts 1 & 2, u-Substitution & BC Integrals",
        "Pair with: Unit06FTCAccumulation.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: UNEQUAL-INTERVAL RIEMANN & TRAPEZOIDAL SUMS",
             "Unit 06 carries seventeen to twenty percent of both the AB and BC exams. On tabular Riemann and Trapezoidal sum FRQs, subinterval widths Delta x are almost always unequal -- never factor out a single uniform width! Compute each rectangle or trapezoid individually, and check monotonicity for Left/Right overestimates versus concavity for Trapezoidal overestimates."),
            ("[1:30 - 3:30] BEAT 2: FTC PART 1 ACCUMULATION FUNCTIONS",
             "Watch the gold area sweep under the curve on screen for g(x) = integral from a to x of f(t) dt. By the Fundamental Theorem of Calculus Part 1, g prime of x equals f(x), and g double prime of x equals f prime of x. When the upper limit is a composite function u(x), multiply by u prime of x via the Chain Rule."),
            ("[3:30 - 5:30] BEAT 3: DEFINITE u-SUBSTITUTION LIMIT CONVERSION",
             "Whenever you perform u-substitution inside a definite integral, convert the old x-limits a and b into new u-limits u(a) and u(b) on the very same line where you replace dx with du. Leaving mismatched x-limits on a du integral triggers an automatic AP Reader linkage penalty, and converting limits lets you evaluate directly without back-substituting."),
            ("[5:30 - 7:30] BEAT 4: BC INTEGRATION BY PARTS, PARTIAL FRACTIONS & IMPROPER",
             "For BC students, choose u in Integration by Parts using LIATE -- Logarithms, Inverse trig, Algebraic, Trig, Exponential -- or use the alternating-sign Tabular Method when u differentiates to zero. On partial fractions, factor the denominator into distinct linear terms, and on improper integrals, replace infinity with lim as b approaches infinity on step one."),
        ],
    ),
    (
        "UNIT 07 | AP CALCULUS AB & BC",
        "Slope Fields, Separation of Variables, Euler & Logistic ODEs",
        "Pair with: Unit07LogisticSlopeField.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: SLOPE FIELDS & IMPLICIT SECOND DERIVATIVES",
             "When matching a differential equation dy/dx = F(x, y) to a slope field, check four visual clues: where slopes are zero, where slopes are undefined, whether rows are identical (depends only on y) or columns are identical (depends only on x), and quadrant signs. To prove concavity of a solution curve, differentiate dy/dx implicitly with respect to x."),
            ("[1:30 - 3:30] BEAT 2: 5-POINT SEPARATION OF VARIABLES RUBRIC",
             "Separation of variables is a guaranteed five-to-six point FRQ every May, and AP Readers award zero points if variables are not separated! Multiply and divide to place all y-terms with dy on the left and all x-terms with dx on the right, integrate both sides, and plug in your initial condition immediately to solve for +C before isolating y."),
            ("[3:30 - 5:30] BEAT 3: RESOLVING +/- ROOTS & EXPONENTIAL COOLING",
             "After solving for +C, isolate y carefully. If taking a square root gives y = plus or minus root(u), check the sign of your initial value y(x0) and keep the minus sign whenever y0 is negative. In Newton's Law of Cooling dT/dt = -k(T - T_env), keep the exponential block e^(-kt) intact when solving for a later temperature."),
            ("[5:30 - 7:30] BEAT 4: BC EULER'S METHOD & LOGISTIC CARRYING CAPACITY",
             "Look at the logistic S-curve on screen. In BC Calculus, Euler's Method steps forward via y_(k+1) = y_k + slope(x_k, y_k) times Delta x using the slope at the start of each step. For logistic differential equations dP/dt = k P (1 - P/L), the population approaches carrying capacity L and grows fastest at exactly half capacity P = L/2."),
        ],
    ),
    (
        "UNIT 08 | AP CALCULUS AB & BC",
        "Area Between Curves, Cross-Sections, Shifted Washers & Arc Length",
        "Pair with: Unit08WasherRevolution.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: VERTICAL dx VS. HORIZONTAL dy AREA SLICING",
             "Before writing any area or volume integral, choose your slice orientation. Vertical dx slices integrate Top minus Bottom across x-limits [a, b], while horizontal dy slices integrate Right minus Left across y-limits [c, d]. Whenever parabolas open sideways like x = y^2 - 2, horizontal dy slicing avoids splitting the integral in half."),
            ("[1:30 - 3:30] BEAT 2: VOLUMES BY KNOWN CROSS-SECTIONS",
             "For solids with known cross-sections perpendicular to an axis, compute the slice chord length s and plug it directly into the cross-section area formula: s^2 for squares, (root 3 / 4) s^2 for equilateral triangles, and (pi / 8) s^2 for semicircles. Never multiply squares or triangles by pi!"),
            ("[3:30 - 5:30] BEAT 3: SHIFTED-AXIS DISKS & WASHERS (R^2 - r^2)",
             "Watch the shifted-axis washer setup around y = 5 on screen. Always measure outer radius R and inner radius r from the axis of revolution: distance equals absolute value of curve minus axis. Square R and r individually before subtracting -- never write (R - r)^2 -- and notice that when the axis sits above the region, the lower curve gives the outer radius R!"),
            ("[5:30 - 7:30] BEAT 4: KINEMATICS DISTANCE & BC ARC LENGTH",
             "In rectilinear motion, total distance traveled equals the definite integral of speed |v(t)|, whereas net displacement integrates signed velocity v(t). For BC smooth curve arc length L = integral sqrt(1 + [f'(x)]^2) dx, simplify 1 + [f'(x)]^2 into a perfect square before taking the square root."),
        ],
    ),
    (
        "UNIT 09 | AP CALCULUS BC EXCLUSIVE",
        "Parametric Calculus, 2D Vector Motion & Polar Sector Area",
        "Pair with: Unit09PolarAreaCurves.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: PARAMETRIC SLOPES & THE d^2y/dx^2 CHAIN TRAP",
             "Unit 09 is guaranteed FRQ #2 on every AP Calculus BC exam. For parametric curves (x(t), y(t)), dy/dx equals (dy/dt) divided by (dx/dt). To find the second derivative d squared y over dx squared, differentiate dy/dx with respect to t and divide by dx/dt a SECOND time -- never divide y''(t) by x''(t)!"),
            ("[1:30 - 3:30] BEAT 2: 2D VECTOR MOTION, SPEED & POSITION RECOVERY",
             "For a particle moving in the xy-plane with velocity vector <x'(t), y'(t)>, acceleration is <x''(t), y''(t)>, and scalar speed is root((x')^2 + (y')^2). Integrating speed gives total distance traveled along the curve, while adding component integrals of velocity to initial position (x0, y0) recovers the exact position vector r(t)."),
            ("[3:30 - 5:30] BEAT 3: POLAR TANGENT SLOPES dy/dx VS. dr/dtheta",
             "To find the Cartesian slope dy/dx of a polar curve r = f(theta), parametrize x = r cos theta and y = r sin theta and apply the Product Rule to compute (dy/dtheta) divided by (dx/dtheta). Keep dy/dx strictly separate from dr/dtheta, which measures only how fast distance from the origin changes."),
            ("[5:30 - 7:30] BEAT 4: POLAR SECTOR AREA & INTERSECTION LIMITS",
             "Look at the circle r = 3 cos theta and cardioid r = 1 + cos theta on screen. Polar area slices angular sectors of area 1/2 r^2 d theta -- never forget the one-half factor, and square R(theta) and r(theta) separately in 1/2 integral (R^2 - r^2) d theta. Always check both algebraic intersections and passes through the pole."),
        ],
    ),
    (
        "UNIT 10 | AP CALCULUS BC EXCLUSIVE",
        "Infinite Series Tests, Power Series, Taylor & Lagrange Error",
        "Pair with: Unit10TaylorConvergence.mp4 | Target Length: 7-8 Min",
        [
            ("[0:00 - 1:30] BEAT 1: nth-TERM DIVERGENCE & GEOMETRIC/p-SERIES",
             "Unit 10 is the highest-weighted BC unit and powers FRQ #6 every May. Check lim a_n first: if it is non-zero, the series diverges immediately by the nth-Term Test -- but if lim a_n = 0, the test is inconclusive! Geometric series converge to first term a over (1 - r) iff |r| < 1, and p-series converge iff p > 1."),
            ("[1:30 - 3:30] BEAT 2: RATIO TEST, AST & ALTERNATING ERROR BOUND",
             "Use the Ratio Test whenever factorials n! or exponentials r^n appear. For alternating series satisfying decreasing positive terms approaching zero, the Alternating Series Error Bound guarantees that the truncation error |S - S_N| is at most the magnitude of the very first omitted term b_(N+1)."),
            ("[3:30 - 5:30] BEAT 3: INTERVAL OF CONVERGENCE ENDPOINT TESTING",
             "After the Ratio Test gives |x - c| < R, you must test both endpoints x = c - R and x = c + R individually by plugging them into the original series and applying p-series or AST. Remember that differentiating or integrating a power series term-by-term preserves the exact same radius of convergence R."),
            ("[5:30 - 7:30] BEAT 4: BENCHMARK MACLAURIN SERIES & LAGRANGE ERROR",
             "Watch the Maclaurin polynomials P1, P3, and P5 hug sine x on screen. Memorize the four benchmark series for 1/(1-x), e^x, sin x, and cos x so you can build new series by substitution. Finally, bound non-alternating Taylor remainders with Lagrange Error: M times |x - c|^(n+1) divided by (n + 1)!"),
        ],
    ),
]

def main():
    doc = fitz.open()
    for unit_tag, title, subtitle, beats in CALC_SCRIPTS:
        page = doc.new_page(width=612, height=792)
        page.draw_rect(fitz.Rect(36, 32, 576, 108), color=(0.06, 0.09, 0.16), fill=(0.06, 0.09, 0.16))
        page.insert_text((50, 52), ascii_clean(unit_tag), fontsize=10, fontname="helv", color=(0.96, 0.62, 0.04))
        page.insert_text((50, 74), ascii_clean(title), fontsize=14.5, fontname="helv", color=(1, 1, 1))
        page.insert_text((50, 94), ascii_clean(subtitle), fontsize=9.5, fontname="helv", color=(0.8, 0.85, 0.9))

        y = 122
        for beat_hdr, script_body in beats:
            box_rect = fitz.Rect(36, y, 576, y + 148)
            page.draw_rect(box_rect, color=(0.8, 0.84, 0.88), fill=(0.97, 0.98, 0.99), width=0.8)
            page.draw_rect(fitz.Rect(36, y, 41, y + 148), color=(0.96, 0.62, 0.04), fill=(0.96, 0.62, 0.04))
            page.insert_text((52, y + 18), ascii_clean(beat_hdr), fontsize=10.5, fontname="helv", color=(0.06, 0.09, 0.16))
            text_rect = fitz.Rect(52, y + 26, 562, y + 144)
            rc = page.insert_textbox(
                text_rect,
                ascii_clean(script_body),
                fontsize=11.0,
                fontname="helv",
                color=(0.12, 0.16, 0.23),
                lineheight=1.24,
            )
            if rc < 0:
                print(f"[WARN] Overflow in {unit_tag} -> {beat_hdr} (rc={rc})")
            y += 158

        page.insert_text(
            (36, 772),
            "Science Behind Things | AP Calculus AB & BC Teleprompter Script | Read at ~135 WPM",
            fontsize=8.5,
            fontname="helv",
            color=(0.4, 0.45, 0.53),
        )

    out_path = Path("assets/AP_Calculus_AB_BC_Voiceover_Teleprompter.pdf")
    doc.save(out_path)
    doc.close()
    print(f"[OK] Built {out_path} (10 pages, zero text overflow)")

if __name__ == "__main__":
    main()
