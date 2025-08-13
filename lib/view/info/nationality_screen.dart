import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class NationalityScreen extends StatefulWidget {
  const NationalityScreen({super.key});

  @override
  State<NationalityScreen> createState() => _NationalityScreenState();
}

class _NationalityScreenState extends State<NationalityScreen> {
  final List<String> allNationalities = [
    "Abarundi",
    "Afghan",
    "Albanian",
    "Algeria",
    "Austria",
    "Azerbaijan",
    "Bahamas",
    "Bangladeshi",
    // Add more...
  ];

  final Set<String> selected = {};
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;

    final filteredList = allNationalities
        .where((n) => n.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          children: [
            /// Top Row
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
                      value: 0,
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

            /// Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What’s your nationality?",
                    style: text.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.onBackground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Please tell us up to two countries you hold citizenship with.",
                    style: text.bodyMedium?.copyWith(
                      color: colors.onBackground.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Search Field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                onChanged: (value) => setState(() => searchQuery = value),
                decoration: InputDecoration(
                  hintText: "Search for nationalities",
                  hintStyle: TextStyle(
                    color: colors.onBackground.withOpacity(0.5),
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SvgPicture.asset(
                      'lib/assets/icons/search.svg',
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        colors.onBackground.withOpacity(0.5),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  border: const UnderlineInputBorder(),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: colors.primary),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Suggested
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Suggested",
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.onBackground,
                    ),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      'Pakistan',
                      style: text.titleMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    value: selected.contains('Pakistan'),
                    activeColor: colors.primary,
                    checkColor: Colors.white,
                    controlAffinity: ListTileControlAffinity.trailing,
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          selected.add('Pakistan');
                        } else {
                          selected.remove('Pakistan');
                        }
                      });
                    },
                  ),
                ],
              ),
            ),

            /// All
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "All",
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Scrollbar(
                        thumbVisibility: true,
                        child: ListView.builder(
                          itemCount: filteredList.length,
                          itemBuilder: (context, index) {
                            final item = filteredList[index];
                            return CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                item,
                                style: text.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colors.onBackground,
                                ),
                              ),
                              value: selected.contains(item),
                              activeColor: colors.primary,
                              checkColor: Colors.white,
                              controlAffinity: ListTileControlAffinity.trailing,
                              onChanged: (value) {
                                setState(() {
                                  if (value == true) {
                                    selected.add(item);
                                  } else {
                                    selected.remove(item);
                                  }
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// Confirm Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: selected.isNotEmpty
                      ? () {
                          context.pushNamed('growup');
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selected.isNotEmpty
                        ? colors.primary
                        : colors.primary.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: Text(
                    "Confirm${selected.isNotEmpty ? " (${selected.length})" : ""}",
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
