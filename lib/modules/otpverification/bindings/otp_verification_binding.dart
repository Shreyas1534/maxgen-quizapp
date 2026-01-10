import 'package:get/get.dart';
import '../controllers/otp_verification_controller.dart';

class OtpVerificationBinding extends Bindings {
  @override
  void dependencies() {
    // use put so view can find quickly; lazyPut also OK if you use bindings when navigating
    Get.put<OtpVerificationController>(OtpVerificationController());
  }
}
