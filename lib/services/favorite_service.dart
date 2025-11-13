import 'dart:convert';
import 'dart:io';

class FavoriteService {
  static Future<File> _getFile() async {
    final dir = Directory.systemTemp;
    return File('${dir.path}/daily_quotes_favorites.json');
  }

  static Future<Set<int>> loadFavorites() async {
    try {
      final file = await _getFile();
      if (!await file.exists()) return {};

      final content = await file.readAsString();
      final List list = jsonDecode(content);
      return list.map<int>((e) => e as int).toSet();
    } catch (_) {
      return {};
    }
  }

  static Future<void> saveFavorites(Set<int> ids) async {
    final file = await _getFile();
    await file.writeAsString(jsonEncode(ids.toList()));
  }
}
