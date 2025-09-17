import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../core/constants/app_images.dart';


class AttractiveCarousel extends StatelessWidget {
  AttractiveCarousel({Key? key}) : super(key: key);

  final List<Map<String, String>> sliderData = [
    {"image": AppImages.gr1Image, "title": "Elegant Summer Collection"},
    {"image": AppImages.gr2Image, "title": "Modern Ethnic Wear"},
    {"image": AppImages.gr3Image, "title": "Stylish Wedding Outfits"},
    {"image": AppImages.gr4Image, "title": "Modern Party Wear"},
    {"image": AppImages.gr5Image, "title": "Stylish Wedding Outfits"},
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 300,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.6,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.fastOutSlowIn,
        autoPlayAnimationDuration: const Duration(seconds: 1),
      ),
      items: sliderData.map((item) {
        return Builder(
          builder: (BuildContext context) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12), // ✅ rounded corners
              child: Stack(
                children: [
                  // Background Image
                  Positioned.fill(
                    child: Image.asset(
                      item["image"]!,
                      fit: BoxFit.cover, // ✅ fills rounded box properly
                    ),
                  ),

                  // Gradient + Text at Bottom
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                      child: Text(
                        item["title"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 1),
                              blurRadius: 4,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
