// import 'package:flutter/material.dart';
// import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
// import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController controller = PageController();
//   int currentIndex = 0;

//   final List<Map<String, String>> pages = [
//     {
//       "title": "University Medical Services",
//       "description":
//           "Request medical services easily and securely through the official platform.",
//       "image": "assets/images/onbo1.jpeg",

//       // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTty_StL4s-czvLRnvjs-f4qazAS57qhtHf8oxwcva5waEL2jUko6RgNA_4LefXT_EvM9LMejqdeNJYGLCEXnTQhE0&s&ec=121532766",
//     },
//     {
//       "title": "Drug & Appointment Requests",
//       "description":
//           "Submit prescriptions and book medical appointments with real-time status tracking.",
//       "image": "assets/images/onbo2.jpeg",
//       // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTty_StL4s-czvLRnvjs-f4qazAS57qhtHf8oxwcva5waEL2jUko6RgNA_4LefXT_EvM9LMejqdeNJYGLCEXnTQhE0&s&ec=121532766",
//     },
//     {
//       "title": "Medical Records & Notifications",
//       "description":
//           "Access your medical history and receive instant updates about your requests.",
//       "image": "assets/images/onbo3.jpeg",
//       // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTty_StL4s-czvLRnvjs-f4qazAS57qhtHf8oxwcva5waEL2jUko6RgNA_4LefXT_EvM9LMejqdeNJYGLCEXnTQhE0&s&ec=121532766",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF3A7D73), Color(0xFF6FAFA3), Color(0xFFAED9CF)],
//             ),
//           ),
//           child: Column(
//             children: [
//               Align(
//                 alignment: Alignment.topRight,
//                 child: TextButton(
//                   onPressed: () {
//                     controller.jumpToPage(pages.length - 1);
//                   },
//                   child: const Text(
//                     "Skip",
//                     // style: TextStyle(color: Color(0xFF1E88E5)),
//                     style: TextStyle(
//                       color: Color.fromARGB(255, 48, 18, 239),
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),

//               Expanded(
//                 child: PageView.builder(
//                   controller: controller,
//                   itemCount: pages.length,
//                   onPageChanged: (index) {
//                     setState(() {
//                       currentIndex = index;
//                     });
//                   },
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 24),
//                       child: Container(
//                         // color: Colors.bl,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(16),
//                               child: SizedBox(
//                                 height: 400,
//                                 child: Image.asset(
//                                   pages[index]["image"] ??
//                                       "assets/images/onbo1.jpeg",
//                                   fit: BoxFit.fill,
//                                 ),
//                               ),
//                             ),

//                             const SizedBox(height: 40),

//                             Text(
//                               pages[index]["title"]!,
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xFF1E88E5),
//                               ),
//                             ),

//                             const SizedBox(height: 16),

//                             Text(
//                               pages[index]["description"]!,
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.black87,
//                                 height: 1.4,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: List.generate(
//                   pages.length,
//                   (index) => AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     margin: const EdgeInsets.symmetric(horizontal: 4),
//                     height: 8,
//                     width: currentIndex == index ? 28 : 8,
//                     decoration: BoxDecoration(
//                       color: currentIndex == index
//                           ? const Color(0xFF1E88E5)
//                           : Color(0xFF086441).withOpacity(0.4),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 24),
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF1E88E5),
//                     minimumSize: const Size(double.infinity, 55),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: () async {
//                     if (currentIndex == pages.length - 1) {
//                       await sl<Prefs>().setBool("showOnboarding", true);
//                       print(
//                         "showOnbording ====================================== ${sl<Prefs>().getBool("showOnboarding")}",
//                       );
//                       // Navigator.pushReplacement(
//                       //   context,
//                       //   MaterialPageRoute(
//                       //     builder: (context) => const Getstarted(),
//                       //   ),
//                       // );
//                     } else {
//                       controller.nextPage(
//                         duration: const Duration(milliseconds: 300),
//                         curve: Curves.easeInOut,
//                       );
//                     }
//                   },
//                   child: Text(
//                     currentIndex == pages.length - 1 ? "Get Started" : "Next",
//                     style: const TextStyle(
//                       fontSize: 16,
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
