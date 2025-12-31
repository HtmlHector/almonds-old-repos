// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:in_app_review/in_app_review.dart';
// import '../widgets/progressive_blur_header.dart';
//
// /// Rating Screen - Final onboarding screen with testimonials
// class AlmondsChooseGoalsScreen extends StatefulWidget {
//   const AlmondsChooseGoalsScreen({super.key});
//
//   @override
//   State<AlmondsChooseGoalsScreen> createState() =>
//       _AlmondsChooseGoalsScreenState();
// }
//
// // Static testimonials list to avoid recreation on every rebuild
// const _testimonials = [
//   {
//     'name': 'Jack Thompson',
//     'handle': '@jackt_recovery',
//     'quote':
//         "I feel like a completely different person. After only 11 days, I'm so much more talkative and aware. At work, I'm on top of everything instead of forgetting things.",
//     'avatar': 'assets/aipeople2/newai1-modified.png',
//   },
//   {
//     'name': 'Maya Chen',
//     'handle': '@mayachen91',
//     'quote':
//         "I want to go out, workout, and live! Everyday things have started to take on new meaning. I haven't felt these emotions in 4 years.",
//     'avatar': 'assets/aipeople2/newai2-modified.png',
//   },
//   {
//     'name': 'Sarah Martinez',
//     'handle': '@sarahenergized',
//     'quote':
//         "My energy levels have completely transformed. I used to struggle with constant fatigue, but now I feel alive and motivated every single day.",
//     'avatar': 'assets/aipeople2/newai3-modified.png',
//   },
// ];
//
// class _AlmondsChooseGoalsScreenState extends State<AlmondsChooseGoalsScreen>
//     with SingleTickerProviderStateMixin {
//   Timer? _ratingTimer;
//   final ScrollController _scrollController = ScrollController();
//   double _scrollViewOffset = 0.0;
//
//   @override
//   void initState() {
//     super.initState();
//     _scrollController.addListener(_onScroll);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _updateScrollOffset();
//     });
//
//     // Show native rating dialog after 3 seconds
//     _ratingTimer = Timer(Duration(seconds: 3), () {
//       if (mounted) {
//         _requestReview();
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _ratingTimer?.cancel();
//     _scrollController.removeListener(_onScroll);
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _onScroll() {
//     _updateScrollOffset();
//   }
//
//   void _updateScrollOffset() {
//     if (_scrollController.hasClients) {
//       setState(() {
//         _scrollViewOffset = -_scrollController.offset;
//       });
//     }
//   }
//
//   Future<void> _requestReview() async {
//     if (!mounted) return;
//
//     final InAppReview inAppReview = InAppReview.instance;
//
//     if (await inAppReview.isAvailable()) {
//       if (mounted) {
//         inAppReview.requestReview();
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         color: Colors.white,
//         child: Stack(
//           children: [
//             // Scrollable content
//             SingleChildScrollView(
//               controller: _scrollController,
//               padding: EdgeInsets.symmetric(horizontal: 24),
//               child: Column(
//                 children: [
//                   // Header spacing
//                   SizedBox(height: 80),
//
//                   // Laurels and Stars
//                   SizedBox(height: 4),
//
//                   // Laurels and Stars
//                   Center(
//                     child: SizedBox(
//                       width: 600,
//                       height: 200,
//                       child: Image.asset(
//                         'assets/laurel5star.png',
//                         fit: BoxFit.contain,
//                         errorBuilder: (context, error, stackTrace) {
//                           return SizedBox(
//                             height: 200,
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: List.generate(5, (index) {
//                                 return Padding(
//                                   padding: EdgeInsets.symmetric(horizontal: 2),
//                                   child: Icon(
//                                     Icons.star,
//                                     color: Color(0xFFFFB800),
//                                     size: 80,
//                                   ),
//                                 );
//                               }),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//
//                   Transform.translate(
//                     offset: Offset(0, -50),
//                     child: Column(
//                       children: [
//                         SizedBox(height: 12),
//
//                         // Subtitle
//                         Text(
//                           "This app was designed for people like you.",
//                           textAlign: TextAlign.center,
//                           style: GoogleFonts.inter(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black87,
//                           ),
//                         ),
//
//                         SizedBox(height: 24),
//
//                         // Profile pictures with count
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             ...List.generate(3, (index) {
//                               // Use ONLY the three unique people from aipeople2 folder
//                               final uniqueAvatars = [
//                                 'assets/aipeople2/newai1-modified.png',
//                                 'assets/aipeople2/newai2-modified.png',
//                                 'assets/aipeople2/newai3-modified.png',
//                               ];
//                               return Transform.translate(
//                                 offset: Offset(
//                                   index > 0 ? -12.0 * index : 0,
//                                   0,
//                                 ),
//                                 child: Container(
//                                   key: ValueKey('profile_$index'),
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     border: Border.all(
//                                       color: Colors.white,
//                                       width: 2,
//                                     ),
//                                   ),
//                                   child: RepaintBoundary(
//                                     child: ClipOval(
//                                       child: Image.asset(
//                                         uniqueAvatars[index],
//                                         width: 40,
//                                         height: 40,
//                                         fit: BoxFit.cover,
//                                         gaplessPlayback: true,
//                                         errorBuilder:
//                                             (context, error, stackTrace) {
//                                               return Container(
//                                                 width: 40,
//                                                 height: 40,
//                                                 color: Colors.grey[300],
//                                                 child: Icon(
//                                                   Icons.person,
//                                                   color: Colors.grey[600],
//                                                 ),
//                                               );
//                                             },
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             }),
//                             Transform.translate(
//                               offset: Offset(-12, 0),
//                               child: Text(
//                                 "+ 100,000 people",
//                                 style: GoogleFonts.inter(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black54,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         SizedBox(height: 40),
//
//                         // Testimonials
//                         ..._testimonials.asMap().entries.map((entry) {
//                           final index = entry.key;
//                           final testimonial = entry.value;
//                           return Container(
//                             key: ValueKey('testimonial_$index'),
//                             margin: EdgeInsets.only(bottom: 16),
//                             padding: EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(16),
//                               border: Border.all(
//                                 color: Colors.grey[300]!,
//                                 width: 1.5,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withValues(alpha: 0.05),
//                                   blurRadius: 8,
//                                   offset: Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // Top row: Avatar, Name/Handle, Stars
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     // Profile picture
//                                     Container(
//                                       width: 56,
//                                       height: 56,
//                                       decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: ClipOval(
//                                         child: Image.asset(
//                                           testimonial['avatar'] as String,
//                                           width: 56,
//                                           height: 56,
//                                           fit: BoxFit.cover,
//                                           errorBuilder:
//                                               (context, error, stackTrace) {
//                                                 return Container(
//                                                   color: Colors.grey[300],
//                                                   child: Icon(
//                                                     Icons.person,
//                                                     color: Colors.grey[600],
//                                                     size: 32,
//                                                   ),
//                                                 );
//                                               },
//                                         ),
//                                       ),
//                                     ),
//
//                                     SizedBox(width: 12),
//
//                                     // Name and handle
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Flexible(
//                                                 child: Text(
//                                                   testimonial['name'] as String,
//                                                   style: GoogleFonts.inter(
//                                                     fontSize: 18,
//                                                     fontWeight: FontWeight.w700,
//                                                     color: Colors.black87,
//                                                   ),
//                                                   overflow:
//                                                       TextOverflow.ellipsis,
//                                                   maxLines: 1,
//                                                 ),
//                                               ),
//                                               SizedBox(width: 8),
//                                               Image.asset(
//                                                 "assets/checkmark-removebg-preview.png",
//                                                 width: 20,
//                                                 height: 20,
//                                                 errorBuilder:
//                                                     (
//                                                       context,
//                                                       error,
//                                                       stackTrace,
//                                                     ) {
//                                                       return SizedBox(
//                                                         width: 20,
//                                                         height: 20,
//                                                       );
//                                                     },
//                                               ),
//                                             ],
//                                           ),
//                                           SizedBox(height: 2),
//                                           Text(
//                                             testimonial['handle'] as String,
//                                             style: GoogleFonts.inter(
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.w400,
//                                               color: Colors.black54,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     // Star rating
//                                     Row(
//                                       children: List.generate(
//                                         5,
//                                         (index) => Icon(
//                                           Icons.star,
//                                           color: Color(0xFFFFB800),
//                                           // Gold color
//                                           size: 20,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 SizedBox(height: 16),
//
//                                 // Quote
//                                 Text(
//                                   '"${testimonial['quote'] as String}"',
//                                   style: GoogleFonts.inter(
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w400,
//                                     color: Colors.black87,
//                                     height: 1.5,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         }).toList(),
//
//                         SizedBox(height: 60),
//                         // Extra spacing to ensure last testimonial is visible above button
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Header with blur
//             ProgressiveBlurHeader(
//               title: "Give us a rating",
//               onBackPressed: () {},
//               scrollViewOffset: _scrollViewOffset,
//             ),
//
//             // CTA button anchored at bottom
//             Positioned(
//               left: 0,
//               right: 0,
//               bottom: 0,
//               child: Container(
//                 color: Colors.white,
//                 padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
//                 child: SafeArea(
//                   top: false,
//                   child: SizedBox(
//                     width: double.infinity,
//                     height: 56,
//                     child: ElevatedButton(
//                       onPressed: () {},
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.black,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(28),
//                         ),
//                         elevation: 0,
//                       ),
//                       child: Text(
//                         "Next",
//                         style: GoogleFonts.inter(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
