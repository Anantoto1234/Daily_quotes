import 'package:flutter/material.dart';
import '../models/quotes.dart';
import '../theme/app_theme.dart';

class FavoritesPage extends StatelessWidget {
  final List<Quote> favorites;
  final void Function(Quote) onToggleFavorite;
  final Set<int> favoriteIds;

  const FavoritesPage({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
    required this.favoriteIds,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // màu theo theme
    final cardColor = isDark
        ? AppColorsDark.card.withOpacity(0.85)
        : AppColorsLight.card.withOpacity(0.9);
    final borderColor = isDark
        ? Colors.white.withOpacity(0.08)
        : Colors.black.withOpacity(0.06);
    final subtitleColor = isDark ? Colors.white70 : Colors.black54;

    return GradientBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Icon(Icons.favorite, color: Colors.pinkAccent),
                const SizedBox(width: 8),
                Text(
                  'Yêu thích',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // List
            Expanded(
              child: favorites.isEmpty
                  ? Center(
                      child: Text(
                        'Chưa có danh ngôn nào được ❤.\nHãy thêm từ màn hình chính nhé!',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: subtitleColor),
                      ),
                    )
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: favorites.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final q = favorites[index];
                        final isFavorite = favoriteIds.contains(q.id);

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: borderColor,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.format_quote_rounded,
                                size: 26,
                                color: AppColorsDark.accent, // accent tối vẫn đẹp
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      q.text,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(height: 1.4),
                                    ),
                                    if (q.author != null) ...[
                                      const SizedBox(height: 8),
                                      Text(
                                        q.author!,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: subtitleColor,
                                              fontStyle: FontStyle.italic,
                                            ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                onPressed: () => onToggleFavorite(q),
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFavorite
                                      ? Colors.pinkAccent
                                      : subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
