import 'package:get/get.dart';
import 'package:trackr_app/app/core/values/api_config.dart';
import 'package:trackr_app/shared/api/api_service.dart';
import 'package:trackr_app/shared/storage/token_storage.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(TokenStorage(), permanent: true);
    Get.put(
      ApiService(ApiConfig.baseUrl, Get.find<TokenStorage>()),
      permanent: true,
    );
  }
}
