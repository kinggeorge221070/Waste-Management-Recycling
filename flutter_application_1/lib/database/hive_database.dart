import 'package:hive_flutter/hive_flutter.dart';

import '../models/pickup_request.dart';
import '../models/user_preferences.dart';
import '../models/waste_category.dart';

class HiveDatabase {
  static const requestBoxName = 'pickup_requests';
  static const categoryBoxName = 'waste_categories';
  static const preferenceBoxName = 'user_preferences';
  static const authAccountBoxName = 'auth_accounts';
  static const sessionBoxName = 'session';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(WasteCategoryAdapter());
    Hive.registerAdapter(PickupRequestAdapter());
    Hive.registerAdapter(UserPreferencesAdapter());

    await Hive.openBox<WasteCategory>(categoryBoxName);
    await Hive.openBox<PickupRequest>(requestBoxName);
    await Hive.openBox<UserPreferences>(preferenceBoxName);
    await Hive.openBox<Map>(authAccountBoxName);
    await Hive.openBox<String>(sessionBoxName);

    await _seedCategories();
    await _seedPreferences();
  }

  static Future<void> _seedCategories() async {
    final box = Hive.box<WasteCategory>(categoryBoxName);
    if (box.isEmpty) {
      for (final category in WasteCategory.sampleCategories) {
        await box.put(category.id, category);
      }
    }
  }

  static Future<void> _seedPreferences() async {
    final box = Hive.box<UserPreferences>(preferenceBoxName);
    if (box.isEmpty) {
      await box.put(
        'current',
        UserPreferences(city: 'Greater Accra', notificationsEnabled: true),
      );
    }
  }
}
