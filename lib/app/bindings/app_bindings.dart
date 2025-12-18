import 'package:get/get.dart';
import 'package:hommie_test/data/repositories/apartment_repository.dart';
import 'package:hommie_test/data/services/apartment_api.dart';
import 'package:hommie_test/data/services/tokin_storage_service.dart';
import 'package:hommie_test/modules/main_nav/controllers/nav_controller.dart';
import 'package:hommie_test/modules/post_ad/controllers/post_ad_controller.dart';
import 'package:hommie_test/neededClasses/auth_service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // 1. Storage
    Get.put(TokenStorageService(), permanent: true);

    // 2. Auth
    Get.put(AuthService(), permanent: true);

    // 3. API
    Get.put(ApartmentApi(), permanent: true);

    // 4. Repository (depends on ApartmentApi)
    Get.put(
      ApartmentRepository(Get.find<ApartmentApi>()),
      permanent: true,
    );

    // 5. NavController (no deps)
    Get.put(NavController(), permanent: true);

    // 6. ✅ FIXED: Inject repo into PostAdController
    Get.put(
      PostAdController(Get.find<ApartmentRepository>()),
      permanent: true,
    );
  }
}