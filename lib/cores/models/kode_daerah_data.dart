import 'package:hive/hive.dart';
import '../constants/hives/hive_type_ids.dart';

part 'kode_daerah_data.g.dart';

@HiveType(typeId: HiveTypeIds.kodeDaerah)
class KodeDaerahData {
  @HiveField(0)
  String? kode;
  @HiveField(1)
  String? nama;

  KodeDaerahData({
    this.kode,
    this.nama,
  });

  KodeDaerahData.fromJson(Map<String, dynamic> json) {
    kode = json['kode'];
    nama = json['nama'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['kode'] = kode;
    data['nama'] = nama;
    return data;
  }
}
