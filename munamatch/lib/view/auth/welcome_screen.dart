import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        // Background image
        Positioned.fill(
          child: Image.asset(
            'lib/assets/images/signup_bg.png',
            fit: BoxFit.cover,
          ),
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 36), // shifted down slightly
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.language,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'English',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Icon(
                        Icons.help_outline,
                        color: Colors.white,
                        size: 22,
                      ),
                    ],
                  ),
                  const Spacer(),

                  // Logo + App Name
                  Column(
                    children: [
                      SvgPicture.asset(
                        'lib/assets/logos/logo1.svg',
                        height: 80,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Muna Match',
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),

                  // Apple Button
                  _buildButton(
                    context: context,
                    iconPath: 'lib/assets/icons/apple.svg',
                    text: 'Continue with Apple',
                    onPressed: () {
                      // Apple sign-in logic
                    },
                  ),
                  const SizedBox(height: 12),

                  // Google Button
                  _buildButton(
                    context: context,
                    iconPath: 'lib/assets/icons/google.svg',
                    text: 'Continue with Google',
                    onPressed: () {
                      // Google sign-in logic
                    },
                  ),
                  const SizedBox(height: 12),

                  // Email Button (Text only, no background)
                  TextButton.icon(
                    onPressed: () {
                      context.pushNamed('emailInput');
                    },

                    label: Text(
                      'Continue with email',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Terms and Privacy
                  Text.rich(
                    TextSpan(
                      text: 'By continuing you agree to our ',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                      children: [
                        TextSpan(
                          text: 'Terms',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButton({
    required BuildContext context,
    String? iconPath,
    IconData? iconData,
    required String text,
    required VoidCallback onPressed,
  }) {
    final theme = Theme.of(context);

    Widget leadingIcon;
    if (iconPath != null) {
      if (iconPath.endsWith('.svg')) {
        leadingIcon = SvgPicture.asset(
          iconPath,
          height: 22,
          alignment: Alignment.center,
        );
      } else {
        leadingIcon = Image.asset(
          iconPath,
          height: 22,
          alignment: Alignment.center,
        );
      }
    } else {
      leadingIcon = Icon(iconData, size: 22, color: Colors.black);
    }

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
        child: IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: leadingIcon),
              const SizedBox(width: 12),
              Text(
                text,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
