import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final double bmi;
  final String result;
  final String advice;
  final Color color;

  const ResultCard({
    super.key,
    required this.bmi,
    required this.result,
    required this.advice,
    required this.color,
  });

  IconData getResultIcon() {
    switch (result) {
      case "Underweight":
        return Icons.sentiment_dissatisfied;

      case "Normal":
        return Icons.favorite;

      case "Overweight":
        return Icons.warning_amber_rounded;

      case "Obese":
        return Icons.error;

      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 12,
      shadowColor: color.withOpacity(.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [

            Icon(
              getResultIcon(),
              color: color,
              size: 60,
            ),

            const SizedBox(height: 15),

            const Text(
              "Your BMI",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              bmi.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 55,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: color.withOpacity(.15),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                result,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(
                  Icons.health_and_safety,
                  color: Colors.green,
                ),
                SizedBox(width: 10),
                Text(
                  "Healthy BMI Range",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              "18.5 - 24.9 kg/m²",
              style: TextStyle(
                fontSize: 17,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(
                  Icons.tips_and_updates,
                  color: Colors.orange,
                ),
                SizedBox(width: 10),
                Text(
                  "Health Advice",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              advice,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}