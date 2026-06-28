// import 'package:flutter/material.dart';

// class OnboardingScreen extends StatelessWidget {
//   const OnboardingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;

//     // Colors from the design
//     const backgroundColor = Color(0xFFEEEEF8); // Light lavender background
//     const accentPurple = Color(0xFF6C63FF);    // Vibrant indigo-purple CTA
//     const titleColor = Color(0xFF1A1A2E);       // Near-black title
//     const subtitleColor = Color(0xFF9E9E9E);    // Muted grey subtitle
//     const skipColor = Color(0xFF6C63FF);        // Purple skip text

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ── Top Section: Skip button + Hero image ──────────────────────
//             Expanded(
//               flex: 55, // ~55% of screen for image area
//               child: Stack(
//                 children: [
//                   // Hero image fills the entire top section
//                   Positioned.fill(
//                     child: Image.network(
//                       // Replace with your asset: Image.asset('assets/doctor.png')
//                       'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=600&q=80',
//                       fit: BoxFit.cover,
//                       alignment: Alignment.topCenter,
//                       // Fallback placeholder while loading
//                       loadingBuilder: (context, child, progress) {
//                         if (progress == null) return child;
//                         return Container(
//                           color: backgroundColor,
//                           child: Center(
//                             child: CircularProgressIndicator(
//                               color: accentPurple,
//                               value: progress.expectedTotalBytes != null
//                                   ? progress.cumulativeBytesLoaded /
//                                       progress.expectedTotalBytes!
//                                   : null,
//                             ),
//                           ),
//                         );
//                       },
//                       errorBuilder: (context, error, stack) {
//                         // Graceful fallback — replace with Image.asset in real project
//                         return Container(
//                           color: backgroundColor,
//                           child: const Center(
//                             child: Icon(Icons.medical_services,
//                                 size: 80, color: accentPurple),
//                           ),
//                         );
//                       },
//                     ),
//                   ),

//                   // Skip button — top-right
//                   Positioned(
//                     top: 12,
//                     right: 16,
//                     child: TextButton(
//                       onPressed: () {
//                         // Handle skip
                        
//                       },
//                       style: TextButton.styleFrom(
//                         backgroundColor: Colors.white.withOpacity(0.75),
//                         foregroundColor: skipColor,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 18, vertical: 8),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         minimumSize: Size.zero,
//                         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                       ),
//                       child: const Text(
//                         'Skip',
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           letterSpacing: 0.2,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ── Bottom Sheet: Rounded white card ───────────────────────────
//             Container(
//               width: double.infinity,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.vertical(
//                   top: Radius.circular(32),
//                 ),
//               ),
//               padding: EdgeInsets.fromLTRB(
//                 screenWidth * 0.08,
//                 32,
//                 screenWidth * 0.08,
//                 24,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Title
//                   const Text(
//                     'Find the best doctors\nin your vicinity',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.w800,
//                       color: titleColor,
//                       height: 1.3,
//                       letterSpacing: -0.4,
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   // Subtitle
//                   const Text(
//                     'With the help of our intelligent algorithms,\nnow locate the best doctors around\nyour vicinity at total ease.',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w400,
//                       color: subtitleColor,
//                       height: 1.6,
//                       letterSpacing: 0.1,
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Page indicator dots
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // Active dot
//                       Container(
//                         width: 28,
//                         height: 6,
//                         decoration: BoxDecoration(
//                           color: accentPurple,
//                           borderRadius: BorderRadius.circular(3),
//                         ),
//                       ),
//                       const SizedBox(width: 6),
//                       // Inactive dot 1
//                       Container(
//                         width: 8,
//                         height: 8,
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFD0D0E8),
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                       const SizedBox(width: 6),
//                       // Inactive dot 2
//                       Container(
//                         width: 8,
//                         height: 8,
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFD0D0E8),
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 28),

//                   // Next button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 56,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         // Handle next
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: accentPurple,
//                         foregroundColor: Colors.white,
//                         elevation: 0,
//                         shadowColor: Colors.transparent,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       child: const Text(
//                         'Next',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           letterSpacing: 0.3,
//                         ),
//                       ),
//                     ),
//                   ),

//                   // Bottom home indicator spacing
//                   const SizedBox(height: 8),
//                 ],
//               ),
//             ),
//           ],
//         ),

//       ),
//     );
//   }
// }
