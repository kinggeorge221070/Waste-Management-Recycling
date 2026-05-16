import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class WasteCategory extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int iconCodePoint;

  @HiveField(4)
  final int colorValue;

  WasteCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.iconCodePoint,
    required this.colorValue,
  });

  IconData get icon => IconData(iconCodePoint, fontFamily: 'MaterialIcons');

  Color get color => Color(colorValue);

  static List<WasteCategory> get sampleCategories => [
        WasteCategory(
          id: 'plastic',
          name: 'Plastic',
          description: 'Bottles, bags, containers and packaging.',
          iconCodePoint: 0xe926,
          colorValue: 0xFF26A69A,
        ),
        WasteCategory(
          id: 'paper',
          name: 'Paper',
          description: 'Newspapers, cardboard and paper packaging.',
          iconCodePoint: 0xe24d,
          colorValue: 0xFF42A5F5,
        ),
        WasteCategory(
          id: 'glass',
          name: 'Glass',
          description: 'Bottles, jars and glass containers.',
          iconCodePoint: 0xe32a,
          colorValue: 0xFF7E57C2,
        ),
        WasteCategory(
          id: 'organic',
          name: 'Organic',
          description: 'Food scraps, garden waste and compostable items.',
          iconCodePoint: 0xe54a,
          colorValue: 0xFF8BC34A,
        ),
        WasteCategory(
          id: 'metal',
          name: 'Metal',
          description: 'Cans, tins, and small metal items.',
          iconCodePoint: 0xe3d3,
          colorValue: 0xFFFFB300,
        ),
        WasteCategory(
          id: 'electronic',
          name: 'Electronic Waste',
          description: 'Old phones, batteries, chargers and devices.',
          iconCodePoint: 0xe322,
          colorValue: 0xFFEF5350,
        ),
      ];
}

class WasteCategoryAdapter extends TypeAdapter<WasteCategory> {
  @override
  final int typeId = 0;

  @override
  WasteCategory read(BinaryReader reader) {
    return WasteCategory(
      id: reader.readString(),
      name: reader.readString(),
      description: reader.readString(),
      iconCodePoint: reader.readInt(),
      colorValue: reader.readInt(),
    );
  }

  @override
  void write(BinaryWriter writer, WasteCategory obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.description);
    writer.writeInt(obj.iconCodePoint);
    writer.writeInt(obj.colorValue);
  }
}
