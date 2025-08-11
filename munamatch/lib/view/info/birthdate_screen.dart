import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BirthDateInputScreen extends StatefulWidget {
  const BirthDateInputScreen({super.key});

  @override
  State<BirthDateInputScreen> createState() => _BirthDateInputScreenState();
}

class _BirthDateInputScreenState extends State<BirthDateInputScreen> {
  int selectedMonth = 6;
  int selectedDay = 3;
  int selectedYear = 3;

  final List<String> months = const [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  late final List<int> years = List.generate(40, (i) => 1985 + i);
  late final List<int> days = List.generate(31, (i) => i + 1);

  int get age {
    final now = DateTime.now();
    final birthYear = years[selectedYear];
    final birthMonth = selectedMonth + 1;
    final birthDay = days[selectedDay];

    int age = now.year - birthYear;
    if (now.month < birthMonth ||
        (now.month == birthMonth && now.day < birthDay)) {
      age--;
    }
    return age;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 36),

              Row(
                children: [
                  const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 0.5,
                        backgroundColor: Colors.grey.shade300,
                        color: Colors.black,
                        minHeight: 4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.help_outline, size: 22),
                ],
              ),
              const SizedBox(height: 32),

              Center(
                child: Image.asset(
                  'lib/assets/images/birthdate.png',
                  height: 380,
                ),
              ),
              const SizedBox(height: 12),

              Text(
                "When were you born?",
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              /// 3-column picker
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: FixedExtentScrollController(
                          initialItem: selectedMonth,
                        ),
                        itemExtent: 40,
                        onSelectedItemChanged: (index) =>
                            setState(() => selectedMonth = index),
                        children: months
                            .map((m) => Center(child: Text(m)))
                            .toList(),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: FixedExtentScrollController(
                          initialItem: selectedDay,
                        ),
                        itemExtent: 40,
                        onSelectedItemChanged: (index) =>
                            setState(() => selectedDay = index),
                        children: days
                            .map((d) => Center(child: Text(d.toString())))
                            .toList(),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: FixedExtentScrollController(
                          initialItem: selectedYear,
                        ),
                        itemExtent: 40,
                        onSelectedItemChanged: (index) =>
                            setState(() => selectedYear = index),
                        children: years
                            .map((y) => Center(child: Text(y.toString())))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),

              /// Age Display
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  children: [
                    const Expanded(
                      child: Divider(thickness: 1, color: Color(0xFFE0E0E0)),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "You are $age years old",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.red.shade400,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Divider(thickness: 1, color: Color(0xFFE0E0E0)),
                    ),
                  ],
                ),
              ),

              /// Continue Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  onPressed: () {
                    context.pushNamed('purpose');
                  },
                  child: Text(
                    "Continue",
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
