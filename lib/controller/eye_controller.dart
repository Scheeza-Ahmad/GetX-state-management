import 'package:get/get.dart';

class EyeController extends GetxController {
  var obsecureText = true.obs;   // reactive boolean

  void toggle() {
    obsecureText.value = !obsecureText.value;
  }
}
