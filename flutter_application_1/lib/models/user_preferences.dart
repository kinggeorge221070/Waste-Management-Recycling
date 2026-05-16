import 'package:hive/hive.dart';

@HiveType(typeId: 2)
class UserPreferences extends HiveObject {
  @HiveField(0)
  final String city;

  @HiveField(1)
  final bool notificationsEnabled;

  @HiveField(2)
  final String themeMode;

  UserPreferences({
    required this.city,
    required this.notificationsEnabled,
    this.themeMode = 'system',
  });

  UserPreferences copyWith({
    String? city,
    bool? notificationsEnabled,
    String? themeMode,
  }) {
    return UserPreferences(
      city: city ?? this.city,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}

class UserPreferencesAdapter extends TypeAdapter<UserPreferences> {
  @override
  final int typeId = 2;

  @override
  UserPreferences read(BinaryReader reader) {
    return UserPreferences(
      city: reader.readString(),
      notificationsEnabled: reader.readBool(),
      themeMode: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, UserPreferences obj) {
    writer.writeString(obj.city);
    writer.writeBool(obj.notificationsEnabled);
    writer.writeString(obj.themeMode);
  }
}
