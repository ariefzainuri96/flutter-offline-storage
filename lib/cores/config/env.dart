import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env.stage')
abstract class EnvStage {
  @EnviedField(varName: 'BASE_URL')
  static const String baseUrl = _EnvStage.baseUrl;
  @EnviedField(varName: 'STORAGE_URL')
  static const String storageUrl = _EnvStage.storageUrl;
  @EnviedField(varName: 'ONESIGNAL_APP_ID')
  static const String onesignalAppId = _EnvStage.onesignalAppId;
}

@Envied(path: '.env.prod')
abstract class EnvProd {
  @EnviedField(varName: 'BASE_URL')
  static const String baseUrl = _EnvProd.baseUrl;
  @EnviedField(varName: 'STORAGE_URL')
  static const String storageUrl = _EnvStage.storageUrl;
  @EnviedField(varName: 'ONESIGNAL_APP_ID')
  static const String onesignalAppId = _EnvProd.onesignalAppId;
}
