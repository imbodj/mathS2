import 'package:flutter/material.dart';
import 'package:math_s2/widgets/env_widget.dart';

class SummaryContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<EnvWidget> mySections;

  const SummaryContent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.mySections,
    required List<dynamic> latexSections,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF217DBB),
              ),
            ),
            const SizedBox(height: 20),
            Text(subtitle, style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 20),
            ...mySections.map((section) {
              return Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class MySection {
  final String title;
  MySection({required this.title});
}
