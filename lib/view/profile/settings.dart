import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _settingsTile({
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          title: Text(
            title,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                )
              : null,
          trailing: Icon(Icons.chevron_right, color: theme.iconTheme.color),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        Divider(height: 1, color: theme.dividerColor.withOpacity(0.1)),
      ],
    );
  }

  Widget _sectionTitle(String title, BuildContext context, {String? subtitle}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.hintColor,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required bool value,
    required Function(bool) onChanged,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    return Column(
      children: [
        SwitchListTile(
          title: Text(
            title,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          value: value,
          onChanged: onChanged,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        Divider(height: 1, color: theme.dividerColor.withOpacity(0.1)),
      ],
    );
  }

  Widget _customAppIconSelector(BuildContext context) {
    final theme = Theme.of(context);
    final colors = [Colors.red, Colors.orange, Colors.brown, Colors.pink];

    return Container(
      color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Custom app icon",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Customise your MunaMatch experience with a unique app icon",
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(colors.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors[index],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: theme.dividerColor),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.colorScheme.background,
        title: Text(
          "Settings",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: theme.iconTheme.color),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          _sectionTitle("Personal Information", context),
          _settingsTile(
            title: "First Name",
            subtitle: "Lina Zubair",
            context: context,
          ),
          _settingsTile(
            title: "Date of Birth",
            subtitle: "4 Dec 1994",
            context: context,
          ),
          _settingsTile(title: "Gender", subtitle: "Female", context: context),
          _settingsTile(
            title: "Email address",
            subtitle: "youremail@gmail.com",
            context: context,
          ),
          _settingsTile(
            title: "Phone Number",
            subtitle: "+92 331 3233333",
            context: context,
          ),

          _sectionTitle(
            "Notifications",
            context,
            subtitle: "Manage your notification preferences",
          ),
          _switchTile(
            title: "Notification",
            value: true,
            onChanged: (val) {},
            context: context,
          ),

          _customAppIconSelector(context),
          Divider(height: 1, color: theme.dividerColor.withOpacity(0.5)),

          _sectionTitle("App Settings", context),
          _settingsTile(
            title: "Language",
            subtitle: "English",
            context: context,
          ),
          _settingsTile(title: "Restore purchases", context: context),
          _settingsTile(title: "Passcode", context: context),
          _settingsTile(title: "Chaperone", context: context),

          _sectionTitle("Privacy", context),
          _settingsTile(title: "Who can see my profile", context: context),
          _switchTile(
            title: "My marriage profile sharing link",
            value: true,
            onChanged: (val) {},
            context: context,
          ),
          _settingsTile(
            title: "Profile I’ve blocked on Muna",
            context: context,
          ),
          _settingsTile(title: "Block my phone contacts", context: context),

          _sectionTitle("Manage Account", context),
          _settingsTile(title: "Reset Marriage profile", context: context),
          _settingsTile(title: "Leave MunaMatch", context: context),
        ],
      ),
    );
  }
}
