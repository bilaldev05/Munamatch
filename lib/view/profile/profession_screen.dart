import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ProfessionScreen extends StatefulWidget {
  const ProfessionScreen({Key? key}) : super(key: key);

  @override
  State<ProfessionScreen> createState() => _ProfessionScreenState();
}

class _ProfessionScreenState extends State<ProfessionScreen> {
  String searchQuery = "";
  String selectedProfession = "No Preference";

  final List<String> professions = [
    "Accountant",
    "Actor",
    "Architect",
    "Artist",
    "Business Owner",
    "Chef",
    "Doctor",
    "Engineer",
    "Fashion Designer",
    "IT Professional",
    "Lawyer",
    "Marketing Manager",
    "Nurse",
    "Pharmacist",
    "Photographer",
    "Pilot",
    "Police Officer",
    "Professor",
    "Scientist",
    "Teacher",
    "Writer",
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredProfessions = professions
        .where((p) => p.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Profession",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => setState(() {
              selectedProfession = "No Preference";
            }),
            child: Text(
              "Clear",
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search Countries",
                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SvgPicture.asset(
                    'lib/assets/icons/search.svg',
                    width: 20,
                    height: 20,
                    color: theme.colorScheme.onSurface.withOpacity(0.5),
                  ),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: theme.colorScheme.onSurface.withOpacity(0.2),
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: theme.colorScheme.primary),
                ),
              ),
            ),
          ),

          ListTile(
            title: Text(
              "No Preference",
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            trailing: selectedProfession == "No Preference"
                ? Icon(Icons.check_circle, color: theme.colorScheme.primary)
                : null,
            onTap: () => setState(() => selectedProfession = "No Preference"),
          ),

          Divider(
            color: theme.colorScheme.onSurface.withOpacity(0.1),
            thickness: 1,
            height: 1,
          ),

          // Country List
          Expanded(
            child: ListView.builder(
              itemCount: filteredProfessions.length,
              itemBuilder: (context, index) {
                final professions = filteredProfessions[index];
                return ListTile(
                  title: Text(
                    professions,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: selectedProfession == professions
                      ? Icon(
                          Icons.check_circle,
                          color: theme.colorScheme.primary,
                        )
                      : null,
                  onTap: () => setState(() => selectedProfession = professions),
                );
              },
            ),
          ),

          // Confirm Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  context.pushNamed('interestselection');
                },
                child: Text(
                  "Confirm",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
