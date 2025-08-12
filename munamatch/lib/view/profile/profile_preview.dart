import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfilePreviewScreen extends StatelessWidget {
  const ProfilePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: theme.colorScheme.background,
        body: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Row(
                      children: [
                        Text(
                          "Lina Zahara",
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          "lib/assets/icons/wavy_check.svg",
                          width: 20,
                          height: 20,
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(
                        'lib/assets/icons/share.svg',
                        height: 24,
                        width: 24,
                        color: theme.iconTheme.color,
                      ),
                    ),
                  ],
                ),
              ),

              // Tabs
              Container(
                height: 40,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: theme.dividerColor, width: 1),
                  ),
                ),
                child: TabBar(
                  indicator: const UnderlineTabIndicator(
                    borderSide: BorderSide(width: 2.0, color: Colors.black),
                    insets: EdgeInsets.symmetric(horizontal: -100),
                  ),
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: theme.textTheme.bodyMedium,
                  tabs: const [
                    Tab(text: "Preview"),
                    Tab(text: "Edit"),
                  ],
                ),
              ),

              // Tab content
              Expanded(
                child: TabBarView(
                  children: [
                    _buildPreviewTab(theme),
                    const Center(child: Text("Edit Content")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreviewTab(ThemeData theme) {
    return Stack(
      children: [
        // Profile Image
        Positioned.fill(
          child: Image.asset(
            'lib/assets/images/profile_image.png',
            fit: BoxFit.cover,
          ),
        ),

        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Image.asset('lib/assets/images/overlay.png', fit: BoxFit.fill),
        ),

        // Content overlay
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Lina Zahara 29",
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 6),
                    SvgPicture.asset(
                      "lib/assets/icons/verified.svg",
                      width: 18,
                      height: 18,
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Location
                Row(
                  children: [
                    SvgPicture.asset(
                      "lib/assets/icons/location.svg",
                      width: 14,
                      height: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "268 KM AWAY, ISLAMABAD, PAKISTAN",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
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

                // Bottom button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Boost my profile",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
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
        color: theme.colorScheme.onPrimary.withOpacity(0.2),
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
}
