import 'package:get/get.dart';

import '../model/language_model.dart';

class StoreSettingAppLanguageController extends GetxController {
  var selectedLang = 'en_US'.obs;

  final languageList = [
    LanguageModel(code: 'en_US', name: 'English (US)', flag: '🇺🇸'),
    LanguageModel(code: 'en_GB', name: 'English (UK)', flag: '🇬🇧'),
    LanguageModel(code: 'es_ES', name: 'Spanish', flag: '🇪🇸'),
    LanguageModel(code: 'fr_FR', name: 'French', flag: '🇫🇷'),
    LanguageModel(code: 'ru_RU', name: 'Russian', flag: '🇷🇺'),
  ].obs;

  void changeLanguage(String code) {
    selectedLang.value = code;
  }

  void updateLanguage() {
    print("Selected Language: ${selectedLang.value}");
  }
}
