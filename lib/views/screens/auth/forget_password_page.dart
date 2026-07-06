import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/controllers/auth/forget_password_controller.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://img.magnific.com/premium-vector/simple-clean-flat-monochrome-vertical-background-with-mandala-pattern-flourish-detail_179530-1782.jpg?semt=ais_hybrid&w=740&q=80'),
                fit: BoxFit.cover,
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 130),
                  const Center(
                    child: Text('Forgot Password', style: TextStyle(fontSize: 24, color: Colors.teal)),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: Padding(
                      padding: const EdgeInsets.all(25),
                      child: Column(
                        children: [
                          const Center(
                            child: Text(
                              'To reset your password, please enter your username',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 25),
                          _buildUsernameField(controller),
                          const SizedBox(height: 25),
                          _buildButtons(controller),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 330),
                ],
              ),
            ),
          ),
          _buildCloseButton(controller),
        ],
      ),
    );
  }

  Widget _buildUsernameField(ForgetPasswordController controller) {
    return TextField(
      onChanged: (value) => controller.updateUsername(value),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.teal, width: 2),
        ),
        hintText: 'Username',
        hintStyle: TextStyle(color: Colors.grey[500]),
      ),
    );
  }

  Widget _buildButtons(ForgetPasswordController controller) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Obx(() => ElevatedButton(
            onPressed: controller.isLoading.value ? null : controller.resetPassword,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: controller.isLoading.value
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
                : const Text('Reset Password', style: TextStyle(color: Colors.white, fontSize: 16)),
          )),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => controller.goBack(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[300],
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Cancel', style: TextStyle(color: Colors.teal, fontSize: 16)),
          ),
        ),
      ],
    );
  }

  Widget _buildCloseButton(ForgetPasswordController controller) {
    return Positioned(
      top: 60,
      right: 10,
      child: IconButton(
        icon: const Icon(Icons.close, color: Colors.teal, size: 40),
        onPressed: () => controller.goBack(),
      ),
    );
  }
}