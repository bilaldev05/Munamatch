import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChildrenSelectionScreen extends StatefulWidget {
  const ChildrenSelectionScreen({Key? key}) : super(key: key);

  @override
  State<ChildrenSelectionScreen> createState() =>
      _ChildrenSelectionScreenState();
}

class _ChildrenSelectionScreenState extends State<ChildrenSelectionScreen> {
  String selectedOption = "No Preference";

  final List<String> options = [
    "No Preference",
    "Has children",
    "Doesnt have children",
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
          "Children",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => setState(() {
              selectedOption = "No Preference";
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
          // Options list
          Expanded(
            child: ListView.separated(
              itemCount: options.length,
              separatorBuilder: (_, __) => Divider(
                color: theme.colorScheme.onSurface.withOpacity(0.2),
                height: 1,
              ),
              itemBuilder: (context, index) {
                final option = options[index];
                return ListTile(
                  title: Text(
                    option,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: option == "No Preference"
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  trailing: selectedOption == option
                      ? Icon(
                          Icons.check_circle,
                          color: option == "No Preference"
                              ? theme.colorScheme.primary
                              : theme.colorScheme.primary,
                        )
                      : null,
                  onTap: () => setState(() => selectedOption = option),
                );
              },
            ),
          ),

          // Confirm button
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
                  context.pushNamed('professionselection');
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
