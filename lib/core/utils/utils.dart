import '../constants/cach_keys.dart';
import '../services/database/cache_helper.dart';

const String kHeaderfont = "PermanentMarker";
const String kBodyfont = "JosefinSans";
const String kSubfont = "Satisfy";
const String kLogoIcon = "assets/images/logo.png";

bool isArabic() {
  return CacheHelper.getData(key: isArabicKey) ?? false;
}
