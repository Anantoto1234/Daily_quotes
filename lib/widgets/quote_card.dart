import 'package:flutter/material.dart';
import '../models/quotes.dart';
import '../theme/app_theme.dart';

class QuoteCard extends StatelessWidget {
  final Quote quote;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const QuoteCard({
    Key? key,
    required this.quote,
    required this.isFavorite,
    required this.onToggleFavorite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Màu card theo theme
    final cardColor = isDark
        ? AppColorsDark.card.withOpacity(0.95)
        : AppColorsLight.card.withOpacity(0.95);

    final borderColor = isDark
        ? Colors.white.withOpacity(0.12)
        : Colors.black.withOpacity(0.1);

    final shadowColor = isDark
        ? Colors.black.withOpacity(0.6)
        : Colors.black.withOpacity(0.15);

    final textAuthorColor =
        isDark ? Colors.white70 : Colors.black54;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: borderColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 18,
            spreadRadius: -4,
            offset: const Offset(0, 12),
            color: shadowColor,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.format_quote_rounded,
            size: 40,
            color: AppColorsDark.accent,
          ),
          const SizedBox(height: 16),

          // Quote
          Text(
            '"${quote.text}"',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
          ),

          // Author
          if (quote.author != null) ...[
            const SizedBox(height: 16),
            Text(
              "- ${quote.author!} -",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: textAuthorColor,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ],

          const SizedBox(height: 20),

          // Favorite button
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: onToggleFavorite,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite
                      ? Colors.pinkAccent
                      : (isDark ? Colors.white70 : Colors.black45),
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
