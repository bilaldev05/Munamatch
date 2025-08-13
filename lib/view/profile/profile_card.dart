import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:munamatch/theme/app_colors.dart';
import 'package:munamatch/widget/nav_bar.dart';

class ProfileCardScreen extends StatefulWidget {
  const ProfileCardScreen({super.key});

  @override
  State<ProfileCardScreen> createState() => _ProfileCardScreenState();
}

class _ProfileCardScreenState extends State<ProfileCardScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  // Profile Image
                  Positioned.fill(
                    child: Image.asset(
                      'lib/assets/images/profile_image.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Top Badges
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Not Boosted",
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: theme.colorScheme.surface.withOpacity(
                        0.8,
                      ),
                      radius: 18,
                      child: SvgPicture.asset(
                        'lib/assets/icons/boost.svg',
                        height: 22,
                        width: 22,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            'lib/assets/images/greyshade.png',
                            fit: BoxFit.fill,
                            height: 300,
                          ),
                        ),

                        // Foreground content
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Name & Age
                              Row(
                                children: [
                                  Text(
                                    "Azaan Ali",
                                    style: theme.textTheme.headlineSmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "32",
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  SvgPicture.asset(
                                    'lib/assets/icons/verified.svg',
                                    height: 20,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),

                              // Location
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    'lib/assets/icons/pak.svg',
                                    height: 14,
                                    width: 14,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "268 KM AWAY, ISLAMABAD, PAKISTAN",
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              // Tags
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  _buildTag(
                                    theme,
                                    "Active today",
                                    theme.colorScheme.tertiary,
                                    'lib/assets/icons/Vector2.svg',
                                  ),
                                  _buildTag(
                                    theme,
                                    "Actor",
                                    theme.colorScheme.surfaceTint,
                                    'lib/assets/icons/Vector.svg',
                                  ),
                                  _buildTag(
                                    theme,
                                    "Strictly Practicing",
                                    theme.colorScheme.surfaceTint,
                                    'lib/assets/icons/Vector1.svg',
                                  ),
                                  _buildTag(
                                    theme,
                                    "Pakistani",
                                    theme.colorScheme.surfaceTint,
                                    'lib/assets/icons/pak.svg',
                                  ),
                                  _buildTag(
                                    theme,
                                    "Kashmiri",
                                    theme.colorScheme.surfaceTint,
                                    'lib/assets/icons/Vector3.svg',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Action Buttons
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      context.pushNamed('pause');
                                    },
                                    child: _buildCircleButton(
                                      'lib/assets/icons/cross.svg',
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // Handle star tap
                                    },
                                    child: _buildCircleButton(
                                      'lib/assets/icons/star.svg',
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      context.pushNamed('matchsuccess');
                                    },
                                    child: _buildCircleButton(
                                      'lib/assets/icons/tick.svg',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Custom Bottom Navigation Bar
            CustomBottomNavBar(currentIndex: _currentIndex),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(
    ThemeData theme,
    String text,
    Color bgColor,
    String iconPath,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: MunamatchColors.onPrimary.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconPath,
            height: 14,
            width: 14,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton(String iconPath) {
    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.transparent,
      child: SvgPicture.asset(iconPath, height: 50),
    );
  }
}
