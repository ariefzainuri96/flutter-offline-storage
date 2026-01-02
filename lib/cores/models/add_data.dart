import 'package:hive/hive.dart';
import '../constants/hives/hive_type_ids.dart';
import '../utils/string_extension.dart';
import 'kode_daerah_data.dart';

part 'add_data.g.dart';

@HiveType(typeId: HiveTypeIds.addData)
class AddData {
  @HiveField(0)
  KodeDaerahData? daerah;
  @HiveField(1)
  String? nama;

  PushStatus? status = PushStatus.idle;
  double? progress;

  AddData({
    this.daerah,
    this.nama,
    this.status = PushStatus.idle,
    this.progress,
  });

  AddData.fromJson(Map<String, dynamic> json) {
    daerah =
        json['daerah'] != null ? KodeDaerahData.fromJson(json['daerah']) : null;
    nama = json['nama'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['daerah'] = daerah?.toJson();
    data['nama'] = nama;
    return data;
  }

  AddData copyWith({
    KodeDaerahData? daerah,
    String? nama,
    PushStatus? status,
    double? progress,
  }) =>
      AddData(
        daerah: daerah ?? this.daerah,
        nama: nama ?? this.nama,
        status: status ?? this.status,
        progress: progress ?? this.progress,
      );

  bool isFilled() => daerah != null && nama.isNotNullOrEmpty;
}

enum PushStatus { uploading, success, failed, idle }
