import 'package:get/get.dart';

import 'afghanistan.dart';
import 'bangla.dart';
import 'english.dart';
import 'indonesia.dart';

class Language extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    "en_US": english,
    "bn_BD": bangla,
    "id_ID": indonesian,
    "fa_AF": afghanDari,
  };
}
