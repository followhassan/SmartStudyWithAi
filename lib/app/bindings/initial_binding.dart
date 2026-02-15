import 'package:get/get.dart';

import '../../core/controllers/theme_controller.dart';
import '../../core/services/storage_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ThemeController>(ThemeController(), permanent: true);
    Get.put<StorageService>(StorageService(), permanent: true);
  }
}
