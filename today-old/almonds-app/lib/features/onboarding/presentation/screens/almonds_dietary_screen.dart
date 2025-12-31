import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/pill_chip.dart';

class AlmondsDietaryScreen extends StatefulWidget {
  const AlmondsDietaryScreen({super.key});

  @override
  State<AlmondsDietaryScreen> createState() => _AlmondsDietaryScreenState();
}

class _AlmondsDietaryScreenState extends State<AlmondsDietaryScreen> {
  final List<String> _allergies = const [
    "None",
    "Gluten-Free",
    "Vegan",
    "Vegetarian",
    "Pescatarian",
    "Kosher",
    "Halal",
    "Pork-Free",
    "Palm-Oil-Free",
    "Seed-Oil-Free",
    "Lactose-Free",
    "Folic-Acid-Free",
    "Fluoride-Free",
  ];

  final Set<String> _selectedAllergies = {};

  void _toggleChip(String allergy) {
    setState(() {
      if (allergy == "None") {
        _selectedAllergies
          ..clear()
          ..add("None");
      } else {
        _selectedAllergies.remove("None");

        if (_selectedAllergies.contains(allergy)) {
          _selectedAllergies.remove(allergy);
        } else {
          _selectedAllergies.add(allergy);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Finally",
                        style: GoogleFonts.inter(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Center(
                      child: Text(
                        "Do you have any allergies?",
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    Center(
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: _allergies.map((allergy) {
                          final label = allergy == "Soy/Soybeans"
                              ? "Soy"
                              : allergy;

                          return PillChip(
                            label: label,
                            selected: _selectedAllergies.contains(allergy),
                            onTap: () => _toggleChip(allergy),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),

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
                  onPressed: () {},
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

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: Text(
                "* Not medical advice",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
