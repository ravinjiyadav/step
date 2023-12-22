// import 'package:get/get.dart';
// import 'package:new_version_plus/new_version_plus.dart';
// import 'package:step_app/networking/dio_api.dart';

// newVersionCheck() async {
//   NewVersionPlus newVersion = DioAPI.newVersion;.
//   try {
//     final status = await newVersion.getVersionStatus();
//     printDebugCustom('status---status--->${status?.storeVersion}');
//     if (status != null) {
//       if (status.canUpdate == true) {
//         // if (status.localVersion != status.storeVersion) {
//         newVersion.showUpdateDialog(
//           context: Get.context!,
//           versionStatus: status,
//           dialogTitle: 'Update Available',
//           dialogText:
//               'Please update the app from ${status.localVersion} to ${status.storeVersion}',
//           launchModeVersion: LaunchModeVersion.external,
//           dismissAction: () {
//             Get.back();
//           },
//         );
//       }
//     }
//   } catch (e) {
//     printDebugCustom('status---status catch--->$e');
//   }
// }
