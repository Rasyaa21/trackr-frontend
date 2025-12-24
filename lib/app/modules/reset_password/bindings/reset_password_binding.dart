import 'package:get/get.dart';
import 'package:trackr_app/shared/api/api_service.dart';

import '../controllers/reset_password_controller.dart';
import '../repositories/reset_password_repository.dart';

class ResetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResetPasswordRepository>(
      () => ResetPasswordRepository(Get.find<ApiService>()),
    );
    Get.lazyPut<ResetPasswordController>(() => ResetPasswordController());
  }
}
