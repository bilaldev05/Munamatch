import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:munamatch/widget/nav_bar.dart';

class MunaSocialScreen extends StatefulWidget {
  const MunaSocialScreen({Key? key}) : super(key: key);

  @override
  State<MunaSocialScreen> createState() => _MunaSocialScreenState();
}

class _MunaSocialScreenState extends State<MunaSocialScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: Text(
          "Muna Social",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
        leading: const SizedBox(),
        bottom: TabBar(
          controller: _tabController,
          labelColor: theme.colorScheme.onBackground,
          unselectedLabelColor: theme.hintColor,
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(
              width: 2.0,
              color: theme.colorScheme.onBackground,
            ),
            insets: EdgeInsets.symmetric(horizontal: -100),
          ),
          labelStyle: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          tabs: const [
            Tab(text: "Feed"),
            Tab(text: "Groups"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildFeedContent(theme), _buildGroupsContent(theme)],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.colorScheme.primary,
        onPressed: () {
          context.pushNamed('post');
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 2),
    );
  }

  Widget _buildFeedContent(ThemeData theme) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _buildPostCard(
          avatarUrl: "https://randomuser.me/api/portraits/women/65.jpg",
          name: "Sabrina",
          username: "@Sabz0987",
          group: "London Sisters",
          time: "35m ago",
          text:
              "Sisters in London, what are your recommendations for family-friendly halal restaurants or community events specifically for Muslim women in the city? ❤️",
          likes: 15,
          comments: 24,
        ),
        const SizedBox(height: 12),
        _buildPostCard(
          avatarUrl: "https://randomuser.me/api/portraits/women/20.jpg",
          name: "Zaviya",
          username: "@Zaviya45",
          group: "London Muslims",
          time: "1h ago",
          text: "Had a delicious and halal Lebanese food in central London!!!",
          imageAsset: 'lib/assets/images/post.png',
        ),
      ],
    );
  }

  Widget _buildPostCard({
    required String avatarUrl,
    required String name,
    required String username,
    required String group,
    required String time,
    required String text,
    String? imageUrl,
    String? imageAsset,
    int? likes,
    int? comments,
  }) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      color: theme.colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                CircleAvatar(backgroundImage: NetworkImage(avatarUrl)),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            name,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            username,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.hintColor,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        group,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  time,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.hintColor,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.more_horiz),
              ],
            ),

            const SizedBox(height: 8),

            // Post Text
            Text(text, style: theme.textTheme.bodyMedium),

            // Image Section
            if (imageUrl != null || imageAsset != null) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imageAsset != null
                    ? Image.asset(imageAsset, fit: BoxFit.cover)
                    : Image.network(imageUrl!, fit: BoxFit.cover),
              ),
            ],

            const SizedBox(height: 8),

            // Actions
            Row(
              children: [
                if (likes != null) ...[
                  const Icon(Icons.favorite_border, size: 18),
                  const SizedBox(width: 4),
                  Text("$likes Likes", style: theme.textTheme.bodySmall),
                  const SizedBox(width: 16),
                ],
                if (comments != null) ...[
                  const Icon(Icons.mode_comment_outlined, size: 18),
                  const SizedBox(width: 4),
                  Text("$comments Comments", style: theme.textTheme.bodySmall),
                ],
                const Spacer(),
                const Icon(Icons.share_outlined, size: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildGroupsContent(ThemeData theme) {
  return ListView(
    padding: const EdgeInsets.all(12),
    children: [
      // Search Bar
      TextField(
        decoration: InputDecoration(
          hintText: "Search",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: theme.colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      const SizedBox(height: 12),

      // Category Chips
      Wrap(
        spacing: 8,
        children: [
          _buildCategoryChip(theme, Icons.coffee, "Lifestyle"),
          _buildCategoryChip(theme, Icons.memory, "Tech"),
          _buildCategoryChip(theme, Icons.restaurant, "Food"),
          _buildCategoryChip(theme, Icons.favorite, "Nature"),
        ],
      ),
      const SizedBox(height: 16),

      // My Groups Header
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "My groups",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "See all",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),

      // Group Cards
      _buildGroupCard(
        theme,
        "London Muslims",
        "Join us to connect, share experiences and engage in m...",
        "lib/assets/images/london.png",
        membersCount: "12.3K",
      ),
      const SizedBox(height: 12),
      _buildGroupCard(
        theme,
        "London Sisters",
        "A supportive space for Muslim women in London to connect...",
        "lib/assets/images/sisters.png",
        membersCount: "12.3K",
      ),
    ],
  );
}

Widget _buildCategoryChip(ThemeData theme, IconData icon, String label) {
  return Chip(
    avatar: Icon(icon, size: 16),
    label: Text(label),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    backgroundColor: theme.colorScheme.surface,
  );
}

Widget _buildGroupCard(
  ThemeData theme,
  String title,
  String description,
  String imageAsset, {
  required String membersCount,
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    elevation: 0,
    child: Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text("View group"),
                ),
              ],
            ),
          ),
        ),
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              Image.asset(
                imageAsset,
                width: 120,
                height: 140,
                fit: BoxFit.cover,
              ),
              Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.group, size: 14, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      membersCount,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
