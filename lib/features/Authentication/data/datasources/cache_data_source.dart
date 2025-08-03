import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/services/Locatoin/geolocation.dart';
import '../user_model.dart';

abstract class CacheDataSource {
  Future<void> cacheUserData(UserModel user);
  Future<void> clearUserCache();
}

class CacheDataSourceImpl implements CacheDataSource {
  @override
  Future<void> cacheUserData(UserModel user) async {
    try {
      // Get address from coordinates
      String address = await Geolocation.getCountryAndCity(
        user.latitude,
        user.longitude,
      );

      // Cache user data
      await CacheHelper.saveData(key: addressKey, value: address);
      await CacheHelper.saveData(key: imageUrlKey, value: user.profileImage);
      await CacheHelper.saveData(key: phoneKey, value: user.phoneNumber);
      await CacheHelper.saveData(key: emailKey, value: user.email);
      await CacheHelper.saveData(key: nameKey, value: user.name);
      await CacheHelper.saveData(key: roleKey, value: user.userType);
    } catch (e) {
      throw Exception('Failed to cache user data: ${e.toString()}');
    }
  }

  @override
  Future<void> clearUserCache() async {
    try {
      await CacheHelper.removeData(key: addressKey);
      await CacheHelper.removeData(key: imageUrlKey);
      await CacheHelper.removeData(key: phoneKey);
      await CacheHelper.removeData(key: emailKey);
      await CacheHelper.removeData(key: nameKey);
      await CacheHelper.removeData(key: roleKey);
    } catch (e) {
      throw Exception('Failed to clear user cache: ${e.toString()}');
    }
  }
}
