import 'package:hive/hive.dart';

@HiveType(typeId: 1)
class PickupRequest extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String categoryId;

  @HiveField(2)
  final String categoryName;

  @HiveField(3)
  final String address;

  @HiveField(4)
  final String city;

  @HiveField(5)
  final DateTime scheduledAt;

  @HiveField(6)
  final String notes;

  @HiveField(7)
  final String status;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final String userEmail;

  PickupRequest({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.address,
    required this.city,
    required this.scheduledAt,
    required this.notes,
    required this.status,
    required this.createdAt,
    required this.userEmail,
  });

  PickupRequest copyWith({
    String? status,
    String? address,
    String? notes,
    DateTime? scheduledAt,
    String? city,
  }) {
    return PickupRequest(
      id: id,
      categoryId: categoryId,
      categoryName: categoryName,
      address: address ?? this.address,
      city: city ?? this.city,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt,
      userEmail: userEmail,
    );
  }
}

class PickupRequestAdapter extends TypeAdapter<PickupRequest> {
  @override
  final int typeId = 1;

  @override
  PickupRequest read(BinaryReader reader) {
    return PickupRequest(
      id: reader.readString(),
      categoryId: reader.readString(),
      categoryName: reader.readString(),
      address: reader.readString(),
      city: reader.readString(),
      scheduledAt: DateTime.parse(reader.readString()),
      notes: reader.readString(),
      status: reader.readString(),
      createdAt: DateTime.parse(reader.readString()),
      userEmail: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, PickupRequest obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.categoryId);
    writer.writeString(obj.categoryName);
    writer.writeString(obj.address);
    writer.writeString(obj.city);
    writer.writeString(obj.scheduledAt.toIso8601String());
    writer.writeString(obj.notes);
    writer.writeString(obj.status);
    writer.writeString(obj.createdAt.toIso8601String());
    writer.writeString(obj.userEmail);
  }
}
