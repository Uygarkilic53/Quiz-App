import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:quiz_app/controllers/question_controller.dart'; // Import your controller
import '../welcome/welcome_screen.dart';

class ScoreScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ScoreScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    // --- Colors from your Tailwind Config ---
    const Color kBackgroundDark = Color(0xFF0A0F12);
    const Color kPrimary = Color(0xFF0DA6F2);
    const Color kSlate800Alpha = Color(0x4D1E293B); // slate-800/30
    const Color kCardBg = Color(0x660F172A); // slate-900/40
    const Color kBorderColor = Color(0x801E293B); // slate-800/50
    const Color kTextSlate500 = Color(0xFF64748B);
    const Color kTextSlate400 = Color(0xFF94A3B8);

    // Calculate percentage (0.0 to 1.0)
    final double percentage = totalQuestions > 0 ? score / totalQuestions : 0.0;

    return Scaffold(
      backgroundColor: kBackgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
          child: Column(
            children: [
              const Spacer(),

              // --- 1. Circular Score Section ---
              Stack(
                alignment: Alignment.center,
                children: [
                  // Background Ring (Thinner)
                  SizedBox(
                    width: 224,
                    height: 224,
                    child: CircularProgressIndicator(
                      value: 1.0, // Full circle
                      strokeWidth: 6,
                      color: kSlate800Alpha,
                    ),
                  ),
                  // Foreground Progress Ring (Thicker)
                  SizedBox(
                    width: 224,
                    height: 224,
                    child: CircularProgressIndicator(
                      value: percentage,
                      strokeWidth: 10,
                      color: kPrimary,
                      strokeCap: StrokeCap.round,
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                  // Center Text
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(fontFamily: 'Manrope'),
                          children: [
                            TextSpan(
                              text: "$score",
                              style: const TextStyle(
                                fontSize: 60,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -1.5,
                                height: 1.0,
                              ),
                            ),
                            TextSpan(
                              text: "/$totalQuestions",
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w500,
                                color: kTextSlate500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "FINAL SCORE",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: kPrimary,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // --- 2. Title & Subtitle ---
              const Text(
                "Great Job!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "You've mastered this topic.",
                style: TextStyle(fontSize: 16, color: kTextSlate400),
              ),

              const SizedBox(height: 48),

              // --- 3. Single Stat Card ---
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 240),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: kCardBg,
                    border: Border.all(color: kBorderColor),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.check_circle_outline,
                        color: kPrimary,
                        size: 28,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "$score",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "CORRECT ANSWERS",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: kTextSlate500,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // --- 4. Footer Buttons ---
              Column(
                children: [
                  // Play Again Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        // Get the existing controller and reset it
                        final QuestionController controller =
                            Get.find<QuestionController>();
                        controller.resetQuiz();
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimary,
                        foregroundColor: Colors.white,
                        shadowColor: kPrimary.withOpacity(0.2),
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Play Again",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Back to Home Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: TextButton(
                      onPressed: () {
                        // Navigate to WelcomeScreen (Home) and clear history
                        Get.offAll(() => const WelcomeScreen());
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: kTextSlate400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Back to Home",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
