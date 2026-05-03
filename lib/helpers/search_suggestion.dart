import 'package:kisan_lite/helpers/prefs_util.dart';

class SearchSuggestions {
  static const key = 'suggestions';

  static Future<void> addSuggestion(String val) async {
    final current = PrefsUtil.prefs.getString(key);

    if (current == null || current.isEmpty) {
      /// First value
      await PrefsUtil.prefs.setString(key, val);
    } else {
      /// Already in suggestions
      if (current.contains(val)) {
        return;
      }

      final List<String> decoded = current.split('-');

      /// Limit check
      if (decoded.length == 5) {
        decoded.removeLast();
        decoded.insert(0, val);
      } else {
        decoded.add(val);
      }
      await PrefsUtil.prefs.setString(key, decoded.join('-'));
    }
  }

  static List<String> getSuggestons() {
    final strVal = PrefsUtil.prefs.getString(key);

    if (strVal == null) {
      return [];
    }
    return strVal.split('-');
  }
}
