// import 'package:onesignal_flutter/onesignal_flutter.dart';
// import '../config/flavor_config.dart';

class OneSignalHelper {
  // static void setup(String flavor) {
  //   OneSignal.initialize(
  //     flavor == 'prod' ? EnvProd.onesignalAppId : EnvStage.onesignalAppId,
  //   );
  //   OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  //   // String? userId = FlavorConfig.instance?.values.userId;
  //   // OneSignalHelper.auth(userId);
  // }

  // static void auth(String? userGuid) {
  //   if (userGuid != null && userGuid.isNotEmpty) {
  //     OneSignal.Notifications.requestPermission(false);
  //     OneSignal.login(userGuid);
  //     OneSignal.User.addTagWithKey('guid', userGuid);
  //   } else {
  //     OneSignal.logout();
  //     OneSignal.User.removeTag('guid');
  //   }
  // }
}
