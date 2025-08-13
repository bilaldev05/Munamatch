import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatDetailScreen extends StatelessWidget {
  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: theme.colorScheme.background,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: AppBar(
            backgroundColor: theme.colorScheme.surface,
            elevation: 0.5,
            automaticallyImplyLeading: false,
            flexibleSpace: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios),
                          iconSize: 18,
                          color: Colors.black,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const CircleAvatar(
                          radius: 14,
                          backgroundImage: AssetImage(
                            'lib/assets/images/profile_image.png',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                'Azaan',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(width: 4),
                              SvgPicture.asset(
                                'lib/assets/icons/verified.svg',
                                height: 20,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: SvgPicture.asset('lib/assets/icons/phone.svg'),

                          onPressed: () {},
                        ),
                        IconButton(
                          icon: SvgPicture.asset('lib/assets/icons/record.svg'),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.more_vert,
                            color: Colors.black,
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            bottom: TabBar(
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(width: 2, color: Colors.black),
                insets: EdgeInsets.symmetric(horizontal: -100),
              ),
              labelColor: Colors.black,
              unselectedLabelColor: theme.unselectedWidgetColor,
              labelStyle: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w900,
              ),
              tabs: const [
                Tab(text: 'Chat'),
                Tab(text: 'Profile'),
              ],
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            _ChatTab(),
            Center(child: Text('Profile Tab')),
          ],
        ),
      ),
    );
  }
}

class _ChatTab extends StatelessWidget {
  const _ChatTab();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                Text(
                  'Keep it Halal!',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Report any chats that cross the line',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'You matched',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text('❤️', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Left Message
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFDDEAF7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Hi there! What’s up?',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
          // Right Message + Voice
          Align(
            alignment: Alignment.centerRight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Hey! I’m good. What about you?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.play_arrow, color: Colors.white),
                      const SizedBox(width: 4),
                      SvgPicture.asset(
                        'lib/assets/icons/voice_wave.svg',
                        height: 20,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),

          // Message Input
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Type a message...',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SvgPicture.asset('lib/assets/icons/link.svg', height: 18),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              SvgPicture.asset('lib/assets/icons/camera.svg', height: 24),

              const SizedBox(width: 12),

              SvgPicture.asset('lib/assets/icons/mic.svg', height: 30),
            ],
          ),
        ],
      ),
    );
  }
}
