import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:space_assim/core/styles/app_color.dart';
import 'package:space_assim/core/styles/app_textStyle.dart';
import 'package:space_assim/feature/explore/models/univers_model.dart';
import 'package:space_assim/feature/explore/widget/arrow_widget.dart';
import 'package:space_assim/feature/explore/widget/top_head_image.dart';

class UniverseDetailsScreen extends StatelessWidget {
  @override
  
  
    
   UniverseDetailsScreen({super.key, required this.planet});

  final Planet planet;

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColors,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Stack(
  children: [
    TopHeadImage(
      title: planet.name,
      label: planet.subtitle,
    ),
    Positioned(
      top: 0,
      left: 16,
      child: SafeArea(
        child: ArrowWidget(
          icon: Icons.arrow_back,
          onPressed: () => context.pop(),
        ),
      ),
    ),
  ],
),
            
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Flutter3DViewer(
                // e.g. assets/models/earth.glb
                src: 'assets/models/earth.glb',
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text('About', style:AppTextStyle.titleMedium),
                    const SizedBox(height: 8),
                    Text(
                      planet.about,
                      style: const TextStyle(color: Colors.white, height: 1.5),
                    ),
                    const SizedBox(height: 16),
                    for (final fact in planet.facts.entries)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text.rich(
                          TextSpan(
                            style: const TextStyle(color: Colors.white),
                            children: [
                              TextSpan(
                                text: fact.key,
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                ),
                              ),
                              TextSpan(text: ' : ${fact.value}'),
                            ],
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

