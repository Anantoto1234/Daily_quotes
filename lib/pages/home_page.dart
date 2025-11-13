import 'dart:math';
import 'package:flutter/material.dart';
import '../data/quotes.dart';
import '../models/quotes.dart';
import '../widgets/quote_card.dart';
import '../theme/app_theme.dart';

class HomePage extends StatefulWidget {
  final Set<int> favoriteIds;
  final void Function(Quote) onToggleFavorite;

  // ⚠️ quan trọng: callback đổi theme
  final VoidCallback? onToggleTheme;

  const HomePage({
    Key? key,
    required this.favoriteIds,
    required this.onToggleFavorite,
    this.onToggleTheme,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Quote _currentQuote;

  @override
  void initState() {
    super.initState();
    _currentQuote = _randomQuote();
  }

  Quote _randomQuote() {
    final random = Random();
    return allQuotes[random.nextInt(allQuotes.length)];
  }

  void _nextQuote() {
    setState(() {
      _currentQuote = _randomQuote();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = widget.favoriteIds.contains(_currentQuote.id);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GradientBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // header
            Row(
              children: [
                const Icon(Icons.bubble_chart_rounded, color: Colors.white70),
                const SizedBox(width: 8),
                Text(
                  'Daily Quotes',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(
                    isDark ? Icons.light_mode : Icons.dark_mode,
                    color: Colors.white70,
                  ),
                  onPressed: widget.onToggleTheme,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.white.withOpacity(0.06),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.wb_sunny_outlined, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Today',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // quote card
            Expanded(
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.0, 0.08),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: QuoteCard(
                    key: ValueKey(_currentQuote.id),
                    quote: _currentQuote,
                    isFavorite: isFavorite,
                    onToggleFavorite: () =>
                        widget.onToggleFavorite(_currentQuote),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // button next quote
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _nextQuote,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Quote mới'),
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
