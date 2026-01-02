import 'package:hive/hive.dart';
import '../constants/hives/hive_type_ids.dart';

part 'menu_data.g.dart';

@HiveType(typeId: HiveTypeIds.menu)
class MenuData {
  @HiveField(0)
  String? image;
  @HiveField(1)
  String? title;
  @HiveField(2)
  String? description;
  @HiveField(3)
  String? key;

  int? menuId;
  bool? selected;

  MenuData({
    this.image,
    this.title,
    this.description,
    this.key,
    this.selected = false,
    this.menuId,
  });

  MenuData.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    title = json['title'];
    description = json['description'];
    key = json['key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['title'] = title;
    data['description'] = description;
    data['key'] = key;
    return data;
  }
}
