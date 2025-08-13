import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PersonalityTraitsScreen extends StatefulWidget {
  const PersonalityTraitsScreen({super.key});

  @override
  State<PersonalityTraitsScreen> createState() =>
      _PersonalityTraitsScreenState();
}

class _PersonalityTraitsScreenState extends State<PersonalityTraitsScreen> {
  final List<String> traits = [
    '👂 Active Listener',
    '🌄 Adventurous',
    '🥰 Affectionate',
    '🚀 Ambitious',
    '🐾 Animal Lover',
    '✊ Assertive',
    '📚 Bookworm',
    '🍳 Brunch Lover',
    '😌 Carefree',
    '😎 Charismatic',
    '😁 Cheerful',
    '💪 Competitive',
    '🧗 Confident',
    '💭 Conservative',
  ];

  final Set<String> selectedTraits = {};

  void toggleSelection(String trait) {
    setState(() {
      if (selectedTraits.contains(trait)) {
        selectedTraits.remove(trait);
      } else if (selectedTraits.length < 5) {
        selectedTraits.add(trait);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row with Back and Help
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
                      value: 0.87,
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
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "How would you describe\nyour personality?",
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Select up to 5 traits to show off your personality!",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onBackground.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: traits.map((trait) {
                          final isSelected = selectedTraits.contains(trait);
                          return ChoiceChip(
                            label: Text(trait),
                            selected: isSelected,
                            onSelected: (_) => toggleSelection(trait),
                            labelStyle: theme.textTheme.labelLarge?.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : theme.colorScheme.onBackground,
                            ),
                            backgroundColor: const Color(0x26383838),
                            selectedColor: theme.colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide.none,
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 56,
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: selectedTraits.isNotEmpty
                                  ? () {
                                      context.pushNamed('bio');
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: selectedTraits.isNotEmpty
                                    ? theme.colorScheme.primary
                                    : theme.disabledColor,
                                foregroundColor: theme.colorScheme.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              child: Text(
                                "Select",
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              context.pushNamed('bio');
                            },
                            child: Text(
                              "Skip",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: theme.colorScheme.onBackground,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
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
