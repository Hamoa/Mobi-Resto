import 'package:animate_do/animate_do.dart';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geres/routes/app_router.dart';

@RoutePage()
class AppInitScreen extends StatefulWidget {
  const AppInitScreen({super.key});

  @override
  State<AppInitScreen> createState() => _AppInitScreenState();
}

class _AppInitScreenState extends State<AppInitScreen> {
  // Future<void> _navigateToNextScreen() async {
  //   await Future.delayed(const Duration(seconds: 5)); // Attendre 1 minute
  //   // Navigator.of(context).push(
  //   //   MaterialPageRoute(builder: (context) => OnboardingScreen()),
  //   // );

  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: ZoomIn(
        curve: Curves.easeOut,
        animate: true,
        duration: const Duration(milliseconds: 100),
        onFinish: (direction) {
          context.router.push(const OnboardingRoute());
        },
        child: const FlutterLogo(
          size: 200,
        ),
      )),
    );
  }
}


// FadeInUp(
//           curve: Curves.easeIn,
//           duration: Duration(milliseconds: 600),
//           child: const Square(),
//           onFinish: (direction) {
//             _navigateToNextScreen();
//           },
//         ),
// class Square extends StatelessWidget {
//   const Square({Key? key}) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return FlutterLogo(
//       size: 100,
//     );
//   }
// }
