import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// WIREFRAME: Paywall Screen (Final Page)
/// 
/// Layout:
/// ┌─────────────────────────────────┐
/// │                                 │
/// │      Unlock Full Access         │
/// │       (Large Bold Title)        │
/// │                                 │
/// │   Get the most out of Almonds   │
/// │        (Subtitle)               │
/// │                                 │
/// │  ┌───────────────────────────┐  │
/// │  │ ✓ Unlimited Scans         │  │
/// │  │ ✓ Detailed Nutrition      │  │
/// │  │ ✓ Health Insights         │  │
/// │  │ ✓ History Tracking        │  │
/// │  │ ✓ Personalized Tips       │  │
/// │  │ ✓ Ad-Free Experience      │  │
/// │  └───────────────────────────┘  │
/// │                                 │
/// │  ┌─────────────────────────┐    │
/// │  │ ⭐ PREMIUM - $9.99/mo  │    │
/// │  │   (Selected)           │    │
/// │  └─────────────────────────┘    │
/// │                                 │
/// │  ┌─────────────────────────┐    │
/// │  │ 💎 YEARLY - $79.99/yr  │    │
/// │  │   Save 33%             │    │
/// │  └─────────────────────────┘    │
/// │                                 │
/// │    [Start Free Trial]           │
/// │      (7 days free)              │
/// │                                 │
/// │   [Continue with Free]          │
/// │                                 │
/// └─────────────────────────────────┘

class PaywallScreen extends StatefulWidget {
  final VoidCallback onStartTrial;
  final VoidCallback onContinueFree;
  
  const PaywallScreen({
    super.key,
    required this.onStartTrial,
    required this.onContinueFree,
  });

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  String _selectedPlan = 'monthly';

  final List<Map<String, dynamic>> _features = [
    {'icon': Icons.qr_code_scanner, 'text': 'Unlimited Product Scans'},
    {'icon': Icons.restaurant_menu, 'text': 'Detailed Nutritional Analysis'},
    {'icon': Icons.favorite, 'text': 'Personalized Health Insights'},
    {'icon': Icons.history, 'text': 'Complete History Tracking'},
    {'icon': Icons.tips_and_updates, 'text': 'Smart Recommendations'},
    {'icon': Icons.block, 'text': 'Ad-Free Experience'},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(30),
      child: Column(
        children: [
          SizedBox(height: 20),
          
          // Premium Badge
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.amber[700]!, Colors.amber[400]!],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: Colors.white, size: 20),
                SizedBox(width: 6),
                Text(
                  "PREMIUM",
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24),
          
          // Title
          Text(
            "Unlock Full Access",
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          
          SizedBox(height: 12),
          
          // Subtitle
          Text(
            "Get the most out of Almonds App",
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          
          SizedBox(height: 40),
          
          // Features List
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              children: _features.map((feature) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          feature['icon'],
                          color: Colors.green[700],
                          size: 20,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          feature['text'],
                          style: GoogleFonts.nunito(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.check_circle,
                        color: Colors.green[600],
                        size: 24,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          
          SizedBox(height: 32),
          
          // Pricing Plans
          // Monthly Plan
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedPlan = 'monthly';
              });
            },
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _selectedPlan == 'monthly' ? Colors.black : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _selectedPlan == 'monthly' ? Colors.black : Colors.grey[300]!,
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _selectedPlan == 'monthly' ? Colors.white : Colors.grey[400]!,
                        width: 2,
                      ),
                      color: _selectedPlan == 'monthly' ? Colors.white : Colors.transparent,
                    ),
                    child: _selectedPlan == 'monthly'
                        ? Icon(Icons.check, size: 16, color: Colors.black)
                        : null,
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Monthly Premium",
                          style: GoogleFonts.nunito(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _selectedPlan == 'monthly' ? Colors.white : Colors.black,
                          ),
                        ),
                        Text(
                          "Billed monthly",
                          style: GoogleFonts.nunito(
                            fontSize: 13,
                            color: _selectedPlan == 'monthly' ? Colors.white70 : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "\$9.99/mo",
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: _selectedPlan == 'monthly' ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 16),
          
          // Yearly Plan
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedPlan = 'yearly';
              });
            },
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _selectedPlan == 'yearly' ? Colors.black : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _selectedPlan == 'yearly' ? Colors.black : Colors.grey[300]!,
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  // Best Value Badge
                  Positioned(
                    top: -8,
                    right: -8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green[600],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "SAVE 33%",
                        style: GoogleFonts.nunito(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedPlan == 'yearly' ? Colors.white : Colors.grey[400]!,
                            width: 2,
                          ),
                          color: _selectedPlan == 'yearly' ? Colors.white : Colors.transparent,
                        ),
                        child: _selectedPlan == 'yearly'
                            ? Icon(Icons.check, size: 16, color: Colors.black)
                            : null,
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Yearly Premium",
                              style: GoogleFonts.nunito(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: _selectedPlan == 'yearly' ? Colors.white : Colors.black,
                              ),
                            ),
                            Text(
                              "\$6.66/mo • Billed annually",
                              style: GoogleFonts.nunito(
                                fontSize: 13,
                                color: _selectedPlan == 'yearly' ? Colors.white70 : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "\$79.99/yr",
                        style: GoogleFonts.nunito(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: _selectedPlan == 'yearly' ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 32),
          
          // Start Trial Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: widget.onStartTrial,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Start 7-Day Free Trial",
                    style: GoogleFonts.nunito(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    "Then ${_selectedPlan == 'monthly' ? '\$9.99/mo' : '\$79.99/yr'}",
                    style: GoogleFonts.nunito(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 16),
          
          // Continue with Free
          TextButton(
            onPressed: widget.onContinueFree,
            child: Text(
              "Continue with Free Version",
              style: GoogleFonts.nunito(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          
          SizedBox(height: 16),
          
          // Terms
          Text(
            "Cancel anytime. Terms apply.",
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
          
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

