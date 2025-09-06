import 'dart:io';
import 'package:flutter/material.dart';

class ScanningOverlay extends StatelessWidget {
  final AnimationController controller;
  final File? image;

  const ScanningOverlay({super.key, required this.controller, this.image});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Stack(
          children: [
            if (image != null)
              Image.file(
                image!,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            Align(
              alignment: Alignment(0, (2 * controller.value) - 1),
              child: Container(
                width: double.infinity,
                height: 6,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.greenAccent.withValues(alpha: 0),
                      Colors.greenAccent.withValues(alpha: 0.8),
                      Colors.greenAccent.withValues(alpha: 0),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(Colors.greenAccent),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Analyzing leaf...",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.8),
                          blurRadius: 6,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}