import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:statemanagement/widget/suffixicon.dart';
import 'package:statemanagement/controller/eye_controller.dart';

class Visiblity extends StatelessWidget {
  const Visiblity({super.key});

  @override
  Widget build(BuildContext context) {
    final EyeController controller = Get.put(EyeController()); // inject controller
    final TextEditingController textController = TextEditingController();

    return Scaffold(
      body: Center(
        child: Obx(() => TextField(
              controller: textController,
              keyboardType: const TextInputType.numberWithOptions(),
              obscureText: controller.obsecureText.value, // ✅ reactive
              decoration: const InputDecoration(
                hintText: 'Password',
                suffixIcon: Suffixicon(),
              ),
            )),
      ),
    );
  }
}
