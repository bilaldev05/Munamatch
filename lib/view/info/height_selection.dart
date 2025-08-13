import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HeightSelectionScreen extends StatefulWidget {
  const HeightSelectionScreen({super.key});

  @override
  State<HeightSelectionScreen> createState() => _HeightSelectionScreenState();
}

class _HeightSelectionScreenState extends State<HeightSelectionScreen> {
  final List<Map<String, String>> heights = [
    {'cm': '165', 'ft': '5’5”'},
    {'cm': '168', 'ft': '5’6”'},
    {'cm': '170', 'ft': '5’7”'},
    {'cm': '173', 'ft': '5’8”'},
    {'cm': '175', 'ft': '5’9”'},
    {'cm': '178', 'ft': '5’10”'},
    {'cm': '180', 'ft': '5’11”'},
    {'cm': '183', 'ft': '6’0”'},
    {'cm': '185', 'ft': '6’1”'},
    {'cm': '187', 'ft': '6’2”'},
    {'cm': '190', 'ft': '6’3”'},
  ];

  String? selectedCm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AppBar row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: 0.19,
                      backgroundColor: Colors.grey.shade300,
                      color: Colors.black,
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.help_outline),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "How tall are you?",
                style: text.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.onBackground,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Height options
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: List.generate(heights.length, (index) {
                    final item = heights[index];
                    final isSelected = selectedCm == item['cm'];

                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedCm = item['cm'];
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Text(
                                    "${item['cm']}cm",
                                    style: text.titleLarge?.copyWith(
                                      color: isSelected
                                          ? colors.primary
                                          : colors.onBackground,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text('.'),
                                  const SizedBox(width: 8),
                                  Text(
                                    item['ft']!,
                                    style: text.titleLarge?.copyWith(
                                      color: isSelected
                                          ? colors.primary
                                          : colors.onBackground,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Continue Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: selectedCm != null
                      ? () {
                          context.pushNamed('martial');
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedCm != null
                        ? colors.primary
                        : colors.primary.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: Text(
                    "Continue",
                    style: text.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
