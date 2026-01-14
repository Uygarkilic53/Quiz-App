import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_app/screens/quiz/quiz_screen.dart';
import 'package:websafe_svg/websafe_svg.dart';
import 'package:quiz_app/constants.dart'; // Imports your specific constants file

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // A fallback dark color in case the SVG takes a moment to load
      backgroundColor: const Color(0xFF1F1E2C),
      body: Stack(
        children: [
          // Background SVG
          SizedBox.expand(
            child: WebsafeSvg.asset("assets/icons/bg.svg", fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(flex: 2),

                  // --- TITLE ---
                  Text(
                    "Let's Play Quiz,",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900, // Extra bold
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // --- SUBTITLE ---
                  Text(
                    "Enter your information below to begin.",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: kSecondaryColor,
                      fontWeight: FontWeight.w300,
                    ),
                  ),

                  const Spacer(),

                  // --- INPUT FIELD ---
                  TextField(
                    style: const TextStyle(color: Colors.white),
                    // Cursor color matches the lighter part of your gradient (0xFF00FFCB)
                    cursorColor: const Color(0xFF00FFCB),
                    decoration: InputDecoration(
                      filled: true,
                      // Slightly transparent dark fill for a "glass" effect
                      fillColor: const Color(0xFF1C2341).withOpacity(0.8),
                      hintText: "Full Name",
                      hintStyle: TextStyle(
                        color: kSecondaryColor.withOpacity(0.7),
                      ),
                      prefixIcon: const Icon(
                        Icons.person_outline_rounded,
                        color: kSecondaryColor,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 20,
                      ),

                      // Default Border
                      enabledBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16.0),
                        ),
                        borderSide: BorderSide(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      // Focused Border (Highligts with the gradient color)
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16.0)),
                        borderSide: BorderSide(
                          color: Color(0xFF00FFCB),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),

                  // --- START BUTTON ---
                  InkWell(
                    onTap: () => Get.to(QuizScreen()),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    child: Container(
                      width: double.infinity,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        vertical: kDefaultPadding * 0.8,
                      ),
                      decoration: BoxDecoration(
                        gradient: kPrimaryGradient,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                        // Soft shadow for depth
                        boxShadow: [
                          BoxShadow(
                            offset: const Offset(0, 8),
                            blurRadius: 15,
                            color: Colors.black.withOpacity(0.2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Start Quiz",
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.black,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
