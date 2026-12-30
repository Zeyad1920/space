import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:space_assim/core/routing/app_routes.dart';
import 'package:space_assim/core/styles/app_color.dart';
import 'package:space_assim/core/widgets/primary_button_widget.dart';
import 'package:space_assim/feature/explore/models/univers_model.dart';
import 'package:space_assim/feature/explore/widget/arrow_widget.dart';
import 'package:space_assim/feature/explore/widget/top_head_image.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  /// Open the details screen for the selected planet.

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final planet = planets[_index];

    return Scaffold(
      backgroundColor: AppColors.blackColors,
      body: Column(
        children: [
          TopHeadImage(
            title: "Explore",
            label: 'Which planet\nwould you like to explore?',
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: planets.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.all(24),
                child: Image.asset(planets[i].image, fit: BoxFit.contain),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ArrowWidget(
                        icon: Icons.arrow_back,
                        onPressed: _index > 0 ? () => _goTo(_index - 1) : null,
                      ),
                      // planet name stays here
                      ArrowWidget(
                        icon: Icons.arrow_forward,
                        onPressed: _index < planets.length - 1
                            ? () => _goTo(_index + 1)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  PrimaryButtonWidget(
                    text: 'Explore ${planet.name}',
                    color: AppColors.redColor,
                    borderRadius: 50,
                    height: 56,
                    onPressed: () {
                      context.push(AppRoutes.universeDetailsScreen,extra: planet);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
