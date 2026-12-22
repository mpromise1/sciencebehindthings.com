from manim import *
import numpy as np

# ============================================================================
# SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS (UNIT 04)
# Video 4: 2D Glancing Elastic Collision (Lab Frame vs. Center-of-Mass Frame)
# Render: manim -pqh unit_04_2d_elastic_collision.py Unit04GlancingCollision
# ============================================================================

NAVY_BG = "#0F172A"
SLATE_CARD = "#1E293B"
BORDER_SLATE = "#334155"
GOLD_ACCENT = "#F59E0B"
BLUE_PUCK = "#38BDF8"
GREEN_PUCK = "#10B981"
RED_ANGLE = "#EF4444"
TEXT_WHITE = "#F8FAFC"
TEXT_MUTED = "#94A3B8"

config.background_color = NAVY_BG

class Unit04GlancingCollision(Scene):
    def construct(self):
        # --------------------------------------------------------------------
        # 1. HEADER BANNER
        # --------------------------------------------------------------------
        badge = Text(
            "AP PHYSICS C: MECHANICS  •  UNIT 04: LINEAR MOMENTUM",
            font="Arial",
            weight=BOLD,
            font_size=16,
            color=GOLD_ACCENT,
        ).to_edge(UP, buff=0.22)

        title = Text(
            "2D Glancing Elastic Collision: Lab Frame vs. Center-of-Mass Frame",
            font="Arial",
            weight=BOLD,
            font_size=24,
            color=TEXT_WHITE,
        ).next_to(badge, DOWN, buff=0.08)

        header_line = Line(LEFT * 6.5, RIGHT * 6.5, color=BORDER_SLATE, stroke_width=1.5).next_to(
            title, DOWN, buff=0.12
        )

        self.play(FadeIn(badge, shift=DOWN * 0.1), Write(title), Create(header_line), run_time=0.9)

        # --------------------------------------------------------------------
        # 2. TOP-LEFT PANEL: LABORATORY FRAME (m_A = m_B = 2.0 kg)
        # --------------------------------------------------------------------
        lab_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=4.05,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).move_to([-3.35, 0.85, 0])

        lab_title = Text("Laboratory Frame (Target B at Rest)", font="Arial", weight=BOLD, font_size=16, color=TEXT_WHITE).move_to(
            [lab_card.get_center()[0], lab_card.get_top()[1] - 0.28, 0]
        )

        lab_origin = np.array([-3.65, 1.05, 0])
        # Pre-impact positions -> impact at lab_origin -> post-impact trajectories
        puck_a_lab = Circle(radius=0.22, fill_color=BLUE_PUCK, fill_opacity=0.95, stroke_color=TEXT_WHITE, stroke_width=2).move_to(
            lab_origin + LEFT * 2.1 + UP * 0.14
        )
        lbl_a_lab = Text("A", font="Arial", weight=BOLD, font_size=14, color=NAVY_BG).move_to(puck_a_lab.get_center())

        puck_b_lab = Circle(radius=0.22, fill_color=GREEN_PUCK, fill_opacity=0.95, stroke_color=TEXT_WHITE, stroke_width=2).move_to(
            lab_origin + DOWN * 0.14
        )
        lbl_b_lab = Text("B", font="Arial", weight=BOLD, font_size=14, color=NAVY_BG).move_to(puck_b_lab.get_center())

        vec_a_in = Arrow(
            puck_a_lab.get_right(),
            puck_a_lab.get_right() + RIGHT * 1.1,
            buff=0.05,
            color=BLUE_PUCK,
            stroke_width=4,
        )
        vec_a_in_lbl = MathTex(r"v_{A,i}=5\text{ m/s}", font_size=16, color=BLUE_PUCK).next_to(vec_a_in, UP, buff=0.05)

        # --------------------------------------------------------------------
        # 3. TOP-RIGHT PANEL: CENTER-OF-MASS FRAME (v_cm = 2.50 m/s east)
        # --------------------------------------------------------------------
        cm_card = RoundedRectangle(
            corner_radius=0.12,
            width=6.35,
            height=4.05,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).move_to([3.35, 0.85, 0])

        cm_title = Text("Center-of-Mass Frame (v_cm = 2.5 m/s East)", font="Arial", weight=BOLD, font_size=16, color=GOLD_ACCENT).move_to(
            [cm_card.get_center()[0], cm_card.get_top()[1] - 0.28, 0]
        )

        cm_origin = np.array([3.35, 1.05, 0])
        cm_cross = Cross(scale_factor=0.12, color=GOLD_ACCENT, stroke_width=2.5).move_to(cm_origin)

        puck_a_cm = Circle(radius=0.22, fill_color=BLUE_PUCK, fill_opacity=0.95, stroke_color=TEXT_WHITE, stroke_width=2).move_to(
            cm_origin + LEFT * 1.85 + UP * 0.14
        )
        lbl_a_cm = Text("A", font="Arial", weight=BOLD, font_size=14, color=NAVY_BG).move_to(puck_a_cm.get_center())

        puck_b_cm = Circle(radius=0.22, fill_color=GREEN_PUCK, fill_opacity=0.95, stroke_color=TEXT_WHITE, stroke_width=2).move_to(
            cm_origin + RIGHT * 1.85 + DOWN * 0.14
        )
        lbl_b_cm = Text("B", font="Arial", weight=BOLD, font_size=14, color=NAVY_BG).move_to(puck_b_cm.get_center())

        vec_a_cm_in = Arrow(puck_a_cm.get_right(), puck_a_cm.get_right() + RIGHT * 0.8, buff=0.05, color=BLUE_PUCK, stroke_width=4)
        vec_b_cm_in = Arrow(puck_b_cm.get_left(), puck_b_cm.get_left() + LEFT * 0.8, buff=0.05, color=GREEN_PUCK, stroke_width=4)
        cm_speed_lbl = MathTex(r"v'_{A,i} = v'_{B,i} = 2.5\text{ m/s}", font_size=16, color=TEXT_WHITE).move_to(
            [cm_card.get_center()[0], cm_card.get_bottom()[1] + 0.22, 0]
        )

        self.play(
            FadeIn(lab_card, lab_title, cm_card, cm_title, cm_cross),
            FadeIn(puck_a_lab, lbl_a_lab, puck_b_lab, lbl_b_lab, vec_a_in, vec_a_in_lbl),
            FadeIn(puck_a_cm, lbl_a_cm, puck_b_cm, lbl_b_cm, vec_a_cm_in, vec_b_cm_in, cm_speed_lbl),
            run_time=1.3,
        )

        # --------------------------------------------------------------------
        # 4. ANIMATE APPROACH TO COLLISION
        # --------------------------------------------------------------------
        group_a_lab = VGroup(puck_a_lab, lbl_a_lab)
        group_b_lab = VGroup(puck_b_lab, lbl_b_lab)
        group_a_cm = VGroup(puck_a_cm, lbl_a_cm)
        group_b_cm = VGroup(puck_b_cm, lbl_b_cm)

        self.play(
            FadeOut(vec_a_in, vec_a_in_lbl, vec_a_cm_in, vec_b_cm_in),
            group_a_lab.animate.move_to(lab_origin + LEFT * 0.16 + UP * 0.14),
            group_a_cm.animate.move_to(cm_origin + LEFT * 0.16 + UP * 0.14),
            group_b_cm.animate.move_to(cm_origin + RIGHT * 0.16 + DOWN * 0.14),
            run_time=1.4,
            rate_func=linear,
        )

        # --------------------------------------------------------------------
        # 5. ANIMATE SCATTERING (37 deg & 53 deg in Lab; 74 deg rotation in CM)
        # --------------------------------------------------------------------
        dir_a_lab = np.array([np.cos(37 * DEGREES), np.sin(37 * DEGREES), 0])
        dir_b_lab = np.array([np.cos(-53 * DEGREES), np.sin(-53 * DEGREES), 0])

        # In CM frame, deflection angle is 2 * 37 deg = 74 deg
        dir_a_cm = np.array([np.cos(74 * DEGREES), np.sin(74 * DEGREES), 0])
        dir_b_cm = -dir_a_cm

        trace_a = DashedLine(lab_origin, lab_origin + dir_a_lab * 1.95, color=BLUE_PUCK, stroke_width=2)
        trace_b = DashedLine(lab_origin, lab_origin + dir_b_lab * 1.55, color=GREEN_PUCK, stroke_width=2)
        horiz_ref = DashedLine(lab_origin, lab_origin + RIGHT * 1.9, color=TEXT_MUTED, stroke_width=1.5)

        self.play(
            Create(trace_a),
            Create(trace_b),
            Create(horiz_ref),
            group_a_lab.animate.move_to(lab_origin + dir_a_lab * 1.85),
            group_b_lab.animate.move_to(lab_origin + dir_b_lab * 1.45),
            group_a_cm.animate.move_to(cm_origin + dir_a_cm * 1.15),
            group_b_cm.animate.move_to(cm_origin + dir_b_cm * 1.15),
            run_time=1.8,
            rate_func=linear,
        )

        # Right-angle indicator & final velocity tags
        right_angle = RightAngle(
            Line(lab_origin, lab_origin + dir_a_lab),
            Line(lab_origin, lab_origin + dir_b_lab),
            length=0.28,
            color=RED_ANGLE,
            stroke_width=3,
        )
        angle_90_lbl = MathTex(r"90^\circ", font_size=18, color=RED_ANGLE).move_to(lab_origin + RIGHT * 0.62 + DOWN * 0.05)
        
        lab_final_lbl = MathTex(
            r"v_{A,f} = 4.0\text{ m/s }(37^\circ)\quad|\quad v_{B,f} = 3.0\text{ m/s }(53^\circ)",
            font_size=16,
            color=TEXT_WHITE,
        ).move_to([lab_card.get_center()[0], lab_card.get_bottom()[1] + 0.22, 0])

        cm_final_lbl = MathTex(
            r"\text{Speeds unchanged: } v'_{A,f} = v'_{B,f} = 2.5\text{ m/s}",
            font_size=16,
            color=GOLD_ACCENT,
        ).move_to(cm_speed_lbl.get_center())

        self.play(
            Create(right_angle),
            FadeIn(angle_90_lbl, lab_final_lbl),
            Transform(cm_speed_lbl, cm_final_lbl),
            run_time=1.0,
        )

        # --------------------------------------------------------------------
        # 6. BOTTOM PANEL: FIRST-PRINCIPLES DOT-PRODUCT PROOF
        # --------------------------------------------------------------------
        proof_card = RoundedRectangle(
            corner_radius=0.12,
            width=13.05,
            height=2.05,
            fill_color=SLATE_CARD,
            fill_opacity=0.85,
            stroke_color=BORDER_SLATE,
            stroke_width=1.5,
        ).to_edge(DOWN, buff=0.28)

        proof_1 = MathTex(
            r"1.\;\text{Equal-Mass Momentum }(m_A = m_B):\quad \vec{v}_{A,i} = \vec{v}_{A,f} + \vec{v}_{B,f} \;\Longrightarrow\; v_{A,i}^2 = v_{A,f}^2 + v_{B,f}^2 + 2(\vec{v}_{A,f}\cdot\vec{v}_{B,f})",
            font_size=19,
            color=TEXT_WHITE,
        ).move_to([proof_card.get_center()[0], proof_card.get_top()[1] - 0.42, 0])

        proof_2 = MathTex(r"2.;\text{Elastic Kinetic Energy }(K_i = K_f):\quad v_{A,i}^2 = v_{A,f}^2 + v_{B,f}^2 ;\Longrightarrow; \vec{v}{A,f}\cdot\vec{v}{B,f} = 0 ;\Longrightarrow; \theta_A + \theta_B = 90^\circ",
            font_size=19,
            color=GOLD_ACCENT,
        ).move_to([proof_card.get_center()[0], proof_card.get_top()[1] - 1.02, 0])
        proof_3 = MathTex(
            r"\text{Check: } v_{A,f} = 5\cos 37^\circ = 4.0\text{ m/s},\quad v_{B,f} = 5\sin 37^\circ = 3.0\text{ m/s},\quad 4.0^2 + 3.0^2 = 5.0^2;\checkmark",
            font_size=18,
            color=GREEN_PUCK,
        ).move_to([proof_card.get_center()[0], proof_card.get_bottom()[1] + 0.35, 0])
        self.play(FadeIn(proof_card), Write(proof_1), run_time=1.2)
        self.play(Write(proof_2), run_time=1.3)
        self.play(Write(proof_3), run_time=1.1)
        self.wait(3.0)