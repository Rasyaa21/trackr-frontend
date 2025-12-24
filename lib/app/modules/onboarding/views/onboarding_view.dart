import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'package:trackr_app/app/core/theme/font.dart';
import 'package:trackr_app/app/core/values/app_spacing.dart';
import 'package:trackr_app/app/core/widget/primary_button.dart';
import 'package:trackr_app/app/modules/onboarding/controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.x6),
          child: Column(
            children: [
              SizedBox(height: AppSpacing.x4),

              CarouselSlider(
                options: CarouselOptions(
                  height: 280,
                  viewportFraction: 0.85,
                  enlargeCenterPage: true,
                  onPageChanged: (index, reason) {
                    controller.onPageChanged(index);
                  },
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  scrollDirection: Axis.horizontal,
                ),
                items: [
                  _buildCarouselItem("https://picsum.photos/400/280?random=1"),
                  _buildCarouselItem("https://picsum.photos/400/280?random=2"),
                  _buildCarouselItem("https://picsum.photos/400/280?random=3"),
                ],
              ),
              SizedBox(height: AppSpacing.x6),

              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    final isActive = index == controller.currentIndex.value;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: AppSpacing.x2),
                      width: isActive ? 32 : 8,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isActive ? Colors.white : Colors.grey[600],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(height: AppSpacing.x8 * 1.5),

              Column(
                children: [
                  Text(
                    "We'll track your expenses\nsmarty so you don't have to.",
                    style: AppFonts.heading2.copyWith(
                      color: Colors.white,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSpacing.x4),
                  Text(
                    "Stay in control without even trying",
                    style: AppFonts.bodyMedium.copyWith(
                      color: Colors.grey[400],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              Spacer(),

              PrimaryButton(
                text: "Mulai Petualangan",
                onPressed: () {
                  controller.goToAuth();
                },
              ),
              SizedBox(height: AppSpacing.x2),

              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.x1,
                runSpacing: AppSpacing.x1,
                children: [
                  Text(
                    "Mulai Perjalanan Finansial Anda Bersama Kami",
                    style: AppFonts.bodyMedium.copyWith(
                      color: Colors.grey[400],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.goToAuth();
                    },
                    child: Text(
                      "Ayo Mulai",
                      style: AppFonts.bodyMedium.copyWith(
                        color: Colors.green,
                        fontWeight: AppFonts.medium,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCarouselItem(String imageUrl) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.x2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey[800],
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Colors.green,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[800],
                    child: Center(
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.grey[400],
                        size: 50,
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
