import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PortfolioCard extends StatelessWidget {
  final Widget? icon;
  final String title;
  final String description;

  const PortfolioCard({
    Key? key,
    this.icon,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppColors.secondary1.withOpacity(0.3), width: 1), // Légère bordure dorée
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: icon,
            ),
            const SizedBox(height: 20),
          ],
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.secondary2),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.secondary2), 
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Learn more", style: TextStyle(color: AppColors.secondary2)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_right_alt, color: AppColors.secondary2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}