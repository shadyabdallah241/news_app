import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

class LanguageProvider extends ChangeNotifier {
  Future<void> changeToEnglish(BuildContext context) async {
    await context.setLocale(Locale("en"));
    notifyListeners();
  }

  Future<void> changeToArabic(BuildContext context) async {
    await context.setLocale(Locale("ar"));
    notifyListeners();
  }

  bool isArabic(BuildContext context) {
    return context.locale.languageCode == "ar";
  }
}
