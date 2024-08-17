import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geres/routes/app_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../shared/theme/app_colors.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final Color kDarkBlueColor = const Color(0xFF053149);
  final PageController controller = new PageController();
  bool isLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(bottom: 80),
        child: PageView(
          controller: controller,
          onPageChanged: (index) {
            setState(() {
              isLastPage = index == 4;
            });
          },
          children: [
            buildPage(
                urlImage: "assets/images/undraw_Welcome_re_h3d9.png",
                title: "Bienvenue",
                subtitle:
                    "Rejoignez notre application de gestion des restaurants et découvrez une nouvelle façon de gérer vos établissements. Simplifiez la gestion de vos réservations, commandes et bien plus encore !"),
            buildPage(
                urlImage: "assets/images/undraw_Booking_re_gw4j.png",
                title: "Réserver",
                subtitle:
                    "Planifiez vos repas en toute simplicité grâce à notre fonction de réservation. Réservez une table dans votre restaurant préféré en quelques clics et profitez d'une expérience culinaire exceptionnelle."),
            buildPage(
                urlImage: "assets/images/undraw_Emails_re_cqen.png",
                title: "Commander",
                subtitle:
                    "Commandez vos plats préférés en quelques clics ! Livraison ou à emporter. Une expérience culinaire pratique et savoureuse."),
            buildPage(
                urlImage: "assets/images/undraw_My_location_re_r52x.png",
                title: "Localiser",
                subtitle:
                    "Trouvez facilement des restaurants à proximité. Explorez de nouvelles cuisines. Trouvez le restaurant idéal, où que vous soyez."),
            buildPage(
                urlImage: "assets/images/undraw_special_event_4aj8.png",
                title: "Profitez au max",
                subtitle:
                    "Profitez pleinement de votre expérience culinaire en utilisant les fonctionnalités de notre application. Réservez, commandez, découvrez de nouveaux restaurants et partagez vos expériences avec d'autres passionnés de gastronomie. Vivez des moments inoubliables dans les meilleurs restaurants de la ville."),
          ],
        ),
      ),
      bottomSheet: isLastPage
          ? TextButton(
              style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  foregroundColor: AppColors.white,
                  backgroundColor: AppColors.primary,
                  //backgroundColor: kDarkBlueColor,
                  minimumSize: const Size.fromHeight(80)),
              child: const Text(
                'Commencez',
                style: TextStyle(fontSize: 18),
              ),
              onPressed: () async {
                context.router.navigate(const LoginRoute());
              },
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: 80,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        onPressed: () {
                          controller.jumpToPage(5);
                        },
                        child: const Text('précédent')),
                    Center(
                        child: SmoothPageIndicator(
                            controller: controller,
                            count: 5,
                            effect: const WormEffect(
                              spacing: 16,
                              dotColor: Colors.black26,
                              activeDotColor: AppColors.primary,
                            ),
                            onDotClicked: (index) => controller.animateToPage(
                                index,
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeIn))),
                    TextButton(
                        onPressed: () {
                          controller.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut);
                        },
                        child: const Text('suivant')),
                  ]),
            ),
    );
  }

  Widget buildPage(
      {required String urlImage,
      required String title,
      required String subtitle}) {
    return Container(
      color: Colors.white,
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Image.asset(
          urlImage,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
        const SizedBox(
          height: 64,
        ),
        Text(
          title,
          style: const TextStyle(
              color: AppColors.primary,
              fontSize: 22,
              fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 24,
        ),
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              textAlign: TextAlign.center,
              subtitle,
              style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w700),
            )),
      ]),
    );
  }
}
