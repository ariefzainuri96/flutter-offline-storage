import 'package:hive_flutter/hive_flutter.dart';
import '../../features/download-master/model/kode_daerah_response.dart';
import '../config/flavor_config.dart';
import '../constants/hives/hive_boxes.dart';
import '../models/add_data.dart';
import '../models/auth_data.dart';
import '../models/kode_daerah_data.dart';

class HiveHelper {
  static initHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(AuthDataAdapter());
    Hive.registerAdapter(KodeDaerahDataAdapter());
    Hive.registerAdapter(AddDataAdapter());
    await Hive.openBox<AuthData>(HiveBoxes.auth);
    await Hive.openBox<String>(HiveBoxes.savedOfflineDataKey);
    await Hive.openBox<AddData>(HiveBoxes.addData);

    AuthData auth =
        Hive.box<AuthData>(HiveBoxes.auth).get(HiveBoxes.auth) ?? AuthData();
    FlavorConfig.instance?.values.token = auth.token ?? '';
    FlavorConfig.instance?.values.userId = auth.userId ?? 0;
    FlavorConfig.instance?.values.role = auth.role ?? '';
    FlavorConfig.instance?.values.password = auth.password ?? '';
  }

  static saveUserToBox(AuthData authData) async {
    Box<AuthData> box = Hive.box(HiveBoxes.auth);

    FlavorConfig.instance?.values.token = authData.token ?? '';
    FlavorConfig.instance?.values.userId = authData.userId ?? 0;
    FlavorConfig.instance?.values.role = authData.role ?? '';
    FlavorConfig.instance?.values.password = authData.password ?? '';

    await box.put(HiveBoxes.auth, authData);
  }

  static Future<void> clearData() async {
    await saveUserToBox(AuthData());
  }

  static Future<void> clearOfflineData() async {
    Box<String> box = Hive.box(HiveBoxes.savedOfflineDataKey);
    var listSavedOfflineDataKey = box.values.toList();

    final clearKodeDaerahTasks = <Future<void>>[];

    for (var i = 0; i < listSavedOfflineDataKey.length; i++) {
      clearKodeDaerahTasks.add(saveKodeDaerah(listSavedOfflineDataKey[i], []));
    }

    await Future.wait(clearKodeDaerahTasks);

    await box.clear();
  }

  static Future<void> saveData(AddData data) async {
    Box<AddData> box = Hive.box(HiveBoxes.addData);
    await box.add(data);
  }

  static Future<void> saveAllData(List<AddData> data) async {
    Box<AddData> box = Hive.box(HiveBoxes.addData);
    await box.clear();
    await box.addAll(data);
  }

  static Future<void> removeData(int index) async {
    Box<AddData> box = Hive.box(HiveBoxes.addData);
    await box.deleteAt(index);
  }

  static List<AddData> getData() {
    Box<AddData> box = Hive.box(HiveBoxes.addData);
    return box.values.toList();
  }

  static Future<void> saveKodeDaerah(
    String boxName,
    List<KodeDaerahResponse> data,
  ) async {
    List<KodeDaerahData> dataToSave =
        data.map((e) => KodeDaerahData(kode: e.kode, nama: e.nama)).toList();
    Box<KodeDaerahData> box = Hive.box(boxName);
    await box.clear();
    await box.addAll(dataToSave);
  }

  static List<KodeDaerahData> getKodeDaerah(String boxName) {
    Box<KodeDaerahData> box = Hive.box(boxName);
    return box.values.toList();
  }

  static Future<void> saveOfflineDataKey(String key) async {
    Box<String> box = Hive.box(HiveBoxes.savedOfflineDataKey);
    await box.add(key);
  }

  static List<String> getOfflineDataKey() {
    Box<String> box = Hive.box(HiveBoxes.savedOfflineDataKey);
    return box.values.toList();
  }
}
