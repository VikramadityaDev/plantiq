import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class ResultCard extends StatelessWidget {
  final String? diseaseName;
  final double? confidence;
  final String? treatment;

  const ResultCard({
    super.key,
    required this.diseaseName,
    required this.confidence,
    required this.treatment,
  });

  @override
  Widget build(BuildContext context) {
    if (diseaseName == null) return const SizedBox();
    return Card(
      elevation: 6,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "🧾 Diagnosis Result",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF37474F),
              ),
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              children: [
                if (confidence != null)
                  CircularPercentIndicator(
                    radius: 40,
                    lineWidth: 8,
                    percent: (confidence ?? 0) / 100,
                    center: Text(
                      "${confidence?.toStringAsFixed(0)}%",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    progressColor: confidence! > 80
                        ? Colors.teal
                        : (confidence! > 50 ? Colors.orange : Colors.red),
                    backgroundColor: Colors.grey.shade200,
                    circularStrokeCap: CircularStrokeCap.round,
                    animation: true,
                  ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("🐞 Disease:",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          )),
                      Text(
                        diseaseName ?? "-",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ExpansionTile(
              leading: const Icon(Icons.medical_services, color: Colors.teal),
              title: const Text(
                "💊 Treatment",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF37474F),
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    treatment ?? "-",
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}