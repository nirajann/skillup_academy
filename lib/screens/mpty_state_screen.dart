import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EmptyStateScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isError;
  final VoidCallback? onRetry;

  const EmptyStateScreen({
    super.key,
    required this.title,
    required this.subtitle,
    this.isError = false,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Illustration circle
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isError
                      ? Icons.wifi_off_rounded
                      : Icons.search_off_rounded,
                  size: 60,
                  color: AppColors.blue,
                ),
              ),

              const SizedBox(height: 24),

              /// Title
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 10),

              /// Subtitle
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white60,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 30),

              /// Retry button (only for error)
              if (isError && onRetry != null)
                ElevatedButton(
                  onPressed: onRetry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 26, vertical: 14),
                  ),
                  child: const Text("Try Again"),
                ),
            ],
          ),
        ),
      ),
    );
  }
}