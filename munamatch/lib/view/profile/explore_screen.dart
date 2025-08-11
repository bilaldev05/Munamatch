import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:munamatch/widget/nav_bar.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: theme.colorScheme.background,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              // Handle slider icon
            },
            icon: SvgPicture.asset(
              'lib/assets/icons/slider.svg',
              height: 22,
              width: 22,
            ),
          ),
          title: Text(
            'Explore',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
          bottom: TabBar(
            labelColor: theme.colorScheme.onSurface,
            unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.6),
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(
                color: theme.colorScheme.onSurface.withOpacity(
                  0.4,
                ), // reduced opacity
                width: 6.0,
              ),
              insets: const EdgeInsets.symmetric(horizontal: 16.0),
            ),
            tabs: const [
              Tab(text: 'Liked you'),
              Tab(text: 'Visited you'),
              Tab(text: 'Favourited'),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            _buildLikedYouTab(context),
            Center(
              child: Text(
                'Visited you ',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Center(
              child: Text(
                'Favourited ',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        bottomNavigationBar: const CustomBottomNavBar(currentIndex: 1),
      ),
    );
  }

  Widget _buildLikedYouTab(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Liked you',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'These people would like to chat with you.\n'
            'Like them back to start a conversation.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text(
            'Within my filters',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          Center(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: SvgPicture.asset(
                'lib/assets/icons/crown.svg',
                height: 20,
                width: 20,
                color: Colors.transparent,
              ),
              label: const Text('See who likes you'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
