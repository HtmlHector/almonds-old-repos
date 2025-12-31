import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/progress_bar.dart';
import '../widgets/selectable_card.dart';

class AlmondsWhyHealthyScreen extends StatefulWidget {
  const AlmondsWhyHealthyScreen({super.key});

  @override
  State<AlmondsWhyHealthyScreen> createState() =>
      _AlmondsWhyHealthyScreenState();
}

class _AlmondsWhyHealthyScreenState extends State<AlmondsWhyHealthyScreen> {
  int currentStep = 0;
  String? selectedValue;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Why do you want to be healthy?",
      "options": [
        "To feel better and have more energy",
        "To look and feel more confident",
        "To prevent future health issues",
        "To live a longer, fuller life",
      ],
    },
    {
      "question": "What motivates you the most?",
      "options": [
        "Looking better",
        "Feeling stronger",
        "Living longer",
        "Being more confident",
      ],
    },
    {
      "question": "What is your biggest challenge?",
      "options": [
        "Staying consistent",
        "Eating healthy",
        "Finding motivation",
        "Managing time",
      ],
    },
    {
      "question": "How committed are you?",
      "options": [
        "Very committed",
        "Somewhat committed",
        "Trying my best",
        "Just starting",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentStep];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// PROGRESS BAR
            OnboardingProgressBar(
              currentStep: currentStep,
              totalSteps: questions.length,
            ),

            SizedBox(height: 30),

            /// CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      children: [
                        Center(
                          child: Text(
                            "Question ${currentStep + 1}",
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          currentQuestion["question"],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    ...List.generate(questions.length, (index) {
                      final option = currentQuestion["options"][index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 10,
                        ),
                        child: SelectableCard(
                          index: index,
                          title: option,
                          selected: selectedValue == option,
                          onToggle: () {
                            setState(() {
                              selectedValue = option;
                            });
                          },
                        ),
                      );
                    }),

                    const SizedBox(height: 24),

                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 24,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            if (currentStep < questions.length - 1) {
                              setState(() {
                                currentStep++;
                                selectedValue = null;
                              });
                            } else {
                              debugPrint("Onboarding complete!");
                            }
                          },
                          child: Text(
                            "Continue",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
