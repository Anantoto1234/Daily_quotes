import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'models/quotes.dart';
import 'data/quotes.dart';
import 'services/favorite_service.dart';
import 'pages/home_page.dart';
import 'pages/favorites_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DailyQuotesApp());
}

class DailyQuotesApp extends StatefulWidget {
  const DailyQuotesApp({Key? key}) : super(key: key);

  @override
  State<DailyQuotesApp> createState() => _DailyQuotesAppState();
}

class _DailyQuotesAppState extends State<DailyQuotesApp> {
  int _currentIndex = 0;
  Set<int> _favoriteIds = {};
  bool _isLoading = true;

  // trạng thái theme: true = dark, false = light
  bool _isDark = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final ids = await FavoriteService.loadFavorites();
    setState(() {
      _favoriteIds = ids;
      _isLoading = false;
    });
  }

  void _toggleFavorite(Quote quote) async {
    setState(() {
      if (_favoriteIds.contains(quote.id)) {
        _favoriteIds.remove(quote.id);
      } else {
        _favoriteIds.add(quote.id);
      }
    });

    await FavoriteService.saveFavorites(_favoriteIds);
  }

  @override
  Widget build(BuildContext context) {
    // ================= LOADING SCREEN =================
    if (_isLoading) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildLightTheme(),
        darkTheme: buildDarkTheme(),
        themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
        home: const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    // ================= LIST FAVORITES =================
    final favoriteQuotes = allQuotes
        .where((q) => _favoriteIds.contains(q.id))
        .toList(growable: false);

    // ================= MAIN APP =================
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // DARK / LIGHT MODE
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,

      home: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            HomePage(
              favoriteIds: _favoriteIds,
              onToggleFavorite: _toggleFavorite,
              onToggleTheme: () {
                setState(() => _isDark = !_isDark);
              },
            ),
            FavoritesPage(
              favorites: favoriteQuotes,
              onToggleFavorite: _toggleFavorite,
              favoriteIds: _favoriteIds,
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor:
              _isDark ? AppColorsDark.accent : AppColorsLight.accent,
          unselectedItemColor: Colors.grey.shade400,
          backgroundColor: _isDark
              ? AppColorsDark.backgroundBottom
              : AppColorsLight.backgroundBottom,
          type: BottomNavigationBarType.fixed,
          onTap: (i) => setState(() => _currentIndex = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.format_quote_outlined),
              label: 'Danh ngôn',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_outline),
              label: 'Yêu thích',
            ),
          ],
        ),
      ),
    );
  }
}
