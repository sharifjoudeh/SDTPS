import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/controllers/auth/registration/localController/user_profile_controller.dart';
import 'package:sdtps_2f/views/screens/auth/registration/register_page.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserProfileController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration', style: TextStyle(color: Colors.teal)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.teal),
          onPressed: () => Get.to(() => const RegisterPage()),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStepIndicators(),
            const SizedBox(height: 30),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 1),
                    _buildTextField('Username *', controller.updateUsername),
                    const SizedBox(height: 15),
                    _buildPasswordField(controller),
                    const SizedBox(height: 15),
                    _buildConfirmPasswordField(controller),
                    const SizedBox(height: 15),
                    _buildEmailField(controller),
                    const SizedBox(height: 15),
                    _buildPhotoCopy(controller), // <-- CHANGED
                    const SizedBox(height: 30),
                    _buildNextButton(controller),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildStepCircle('User Profile Info', true),
        _buildConnector(),
        _buildStepCircle('Other Information', false),
        _buildConnector(),
        _buildStepCircle('Verification Code', false),
      ],
    );
  }

  Widget _buildStepCircle(String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.teal : Colors.transparent,
            border: Border.all(color: Colors.teal, width: 0.7),
          ),
          child: isActive
              ? const Center(
            child: Text('1', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          )
              : null,
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(color: Colors.black, fontSize: 10.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildConnector() => Container(width: 39, height: 2, color: Colors.teal);

  Widget _buildTextField(String label, Function(String) onChanged, {bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        TextField(
          onChanged: onChanged,
          obscureText: obscure,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(width: 0.7),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(UserProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Password *', style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) => controller.updatePassword(value),
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: controller.passwordError.value.isNotEmpty ? Colors.red : Colors.teal,
                    width: 0.7,
                  ),
                ),
              ),
            ),
            if (controller.passwordError.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  controller.passwordError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        )),
      ],
    );
  }

  Widget _buildConfirmPasswordField(UserProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Confirm Password *', style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) => controller.updateConfirmPassword(value),
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: controller.confirmPasswordError.value.isNotEmpty ? Colors.red : Colors.teal,
                    width: 0.7,
                  ),
                ),
              ),
            ),
            if (controller.confirmPasswordError.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  controller.confirmPasswordError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        )),
      ],
    );
  }

  Widget _buildEmailField(UserProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Email *', style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) => controller.updateEmail(value),
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: controller.emailError.value.isNotEmpty ? Colors.red : Colors.teal,
                    width: 0.7,
                  ),
                ),
              ),
            ),
            if (controller.emailError.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  controller.emailError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        )),
      ],
    );
  }

  Widget _buildPhotoCopy(UserProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Photo Copy', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, color: Colors.teal),
              onPressed: () => controller.pickImage(),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Obx(() => Container(
          height: 100,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.teal, width: 0.7),
            borderRadius: BorderRadius.circular(10),
          ),
          child: controller.selectedImage.value != null
              ? ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.file(
              File(controller.selectedImage.value!.path),
              fit: BoxFit.cover,
            ),
          )
              : null,
        )),
      ],
    );
  }

  Widget _buildNextButton(UserProfileController controller) {
    return SizedBox(
      width: double.infinity,
      child: Obx(() => ElevatedButton(
        onPressed: controller.isLoading.value ? null : () => controller.validateAndRegister(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          padding: const EdgeInsets.symmetric(vertical: 5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: controller.isLoading.value
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text('Next', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
      )),
    );
  }
}