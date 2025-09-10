import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:statemanagement/controller/eye_controller.dart';

class Suffixicon extends StatelessWidget {
  const Suffixicon({super.key});

  @override
  Widget build(BuildContext context) {
    final EyeController controller = Get.find();

    return Obx(() => IconButton(
          onPressed: controller.toggle,
          icon: Icon(
            controller.obsecureText.value
                ? Icons.visibility_off
                : Icons.remove_red_eye_outlined,
          ),
        ));
  }
}
