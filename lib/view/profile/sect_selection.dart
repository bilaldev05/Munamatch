import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SectSelectionScreen extends StatefulWidget {
  const SectSelectionScreen({Key? key}) : super(key: key);

  @override
  State<SectSelectionScreen> createState() => _SectSelectionScreenState();
}

class _SectSelectionScreenState extends State<SectSelectionScreen> {
  String? selectedSect = "No Preference"; // default selected option

  final List<String> sects = [
    "No Preference",
    "Sunni",
    "Sunni (Hanafi)",
    "Sunni (Maliki)",
    "Sunni (Shafi)",
    "Sunni (Hanbali)",
    "Shia",
    "Shia (Twelver)",
    "Shia (Ismaili)",
    "Shia (zaydi)",
    "Sufi",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          "Sect",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => setState(() => selectedSect = null),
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 8),

            // Options List
            Expanded(
              child: ListView.builder(
                itemCount: sects.length,
                itemBuilder: (context, index) {
                  final sect = sects[index];
                  final bool isSelected = sect == selectedSect;

                  return Column(
                    children: [
                      InkWell(
                        onTap: () => setState(() => selectedSect = sect),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                sect,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.onSurface,
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  color: theme.colorScheme.primary,
                                ),
                            ],
                          ),
                        ),
                      ),

                      if (sect == "No Preference")
                        Divider(
                          color: theme.colorScheme.onSurface.withOpacity(0.1),
                          thickness: 1,
                          height: 0,
                        ),
                    ],
                  );
                },
              ),
            ),

            // Update Button
            SizedBox(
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
                  context.pushNamed('locationselection');
                },
                child: Text(
                  "Update",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
