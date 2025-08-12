import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:munamatch/widget/nav_bar.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: theme.colorScheme.background,
        appBar: AppBar(
          backgroundColor: theme.colorScheme.background,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'Your Chats',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40),
            child: Material(
              color: theme.colorScheme.background,
              child: TabBar(
                indicator: const UnderlineTabIndicator(
                  borderSide: BorderSide(width: 2.5, color: Colors.black),
                  insets: EdgeInsets.symmetric(horizontal: -100),
                ),
                labelColor: Colors.black,
                unselectedLabelColor: theme.unselectedWidgetColor,
                labelStyle: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
                tabs: const [
                  Tab(text: 'Marriage'),
                  Tab(text: 'Friends'),
                ],
              ),
            ),
          ),
        ),

        body: TabBarView(
          children: [
            _buildChatList(theme),
            Center(
              child: Text(
                'No Friends Chats Yet',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        bottomNavigationBar: const CustomBottomNavBar(currentIndex: 3),
      ),
    );
  }

  Widget _buildChatList(ThemeData theme) {
    final List<Map<String, String>> chats = [
      {
        'name': 'Ali',
        'message': 'Hi Ali, good to match with you!',
        'image': 'https://randomuser.me/api/portraits/men/1.jpg',
      },
      {
        'name': 'Mohammad',
        'message': 'Hi Mohammad, good to match with you!',
        'image': 'https://randomuser.me/api/portraits/men/2.jpg',
      },
      {
        'name': 'Ezdan',
        'message': 'Hi ezdan, good to match with you!',
        'image': 'https://randomuser.me/api/portraits/men/3.jpg',
      },
      {
        'name': 'Mehmet',
        'message': 'Hi Mehmet, good to match with you!',
        'image': 'https://randomuser.me/api/portraits/men/4.jpg',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text.rich(
            TextSpan(
              text: 'Active Conversations ',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              children: [
                TextSpan(
                  text: '(5/5)',
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chat = chats[index];
              return Slidable(
                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (_) {
                        context.pushNamed('report');
                      },
                      backgroundColor: theme.colorScheme.onPrimary,
                      foregroundColor: Colors.white,
                      label: 'Report',
                    ),
                    SlidableAction(
                      onPressed: (_) {},
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      label: 'Unmatch',
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(chat['image']!),
                    radius: 24,
                  ),
                  title: Text(
                    chat['name']!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    chat['message']!,
                    style: theme.textTheme.bodySmall,
                  ),
                  onTap: () {
                    context.pushNamed('detail');
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
