import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/controllers/auth/login_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());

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
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 195),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const SizedBox(height: 150),
                          _buildUsernameField(controller),
                          const SizedBox(height: 20),
                          _buildPasswordField(controller),
                          const SizedBox(height: 20),
                          _buildLoginButton(controller),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildActionButtons(controller),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('Or', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                      ),
                      Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildUaePassButton(),
                ],
              ),
            ),
          ),
          _buildCloseButton(controller),
          _buildHeaderLogo(),
        ],
      ),
    );
  }

  Widget _buildUsernameField(LoginController controller) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (controller.usernameError.value.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(controller.usernameError.value, style: const TextStyle(color: Colors.red, fontSize: 12)),
          ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: controller.usernameError.value.isNotEmpty ? Colors.red : Colors.grey,
              width: 0.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            onChanged: (value) => controller.updateUsername(value),
            decoration: const InputDecoration(
              icon: Icon(Icons.account_circle),
              labelText: 'Username *',
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(1),
            ),
          ),
        ),
      ],
    ));
  }

  Widget _buildPasswordField(LoginController controller) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (controller.passwordError.value.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(controller.passwordError.value, style: const TextStyle(color: Colors.red, fontSize: 12)),
          ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: controller.passwordError.value.isNotEmpty ? Colors.red : Colors.grey,
              width: 0.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            onChanged: (value) => controller.updatePassword(value),
            obscureText: controller.obscurePassword.value,
            decoration: InputDecoration(
              icon: const Icon(Icons.lock),
              labelText: 'Password *',
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(1),
              suffixIcon: IconButton(
                icon: Icon(controller.obscurePassword.value ? Icons.visibility_off_outlined : Icons.visibility),
                onPressed: () => controller.togglePasswordVisibility(),
              ),
            ),
          ),
        ),
      ],
    ));
  }

  Widget _buildLoginButton(LoginController controller) {
    return SizedBox(
      width: double.infinity,
      child: Obx(() => FilledButton(
        onPressed: controller.isLoading.value ? null : () => controller.login(),
        style: FilledButton.styleFrom(
          backgroundColor: Colors.teal,
          minimumSize: const Size(double.infinity, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: controller.isLoading.value
            ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
            : const Text('Login'),
      )),
    );
  }

  Widget _buildActionButtons(LoginController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton(Icons.lock_reset, 'Forgot Password?', () => controller.forgotPassword()),
        _buildActionButton(Icons.person_add, 'Register Now', () => controller.register()),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.white, width: 7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.teal, size: 25),
          TextButton(
            onPressed: onPressed,
            child: Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildUaePassButton() {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.fingerprint, color: Colors.black, size: 35),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 45),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Colors.black, width: 1),
        ),
      ),
      label: const Text('Login with UAE PASS', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildCloseButton(LoginController controller) {
    return Positioned(
      top: 60,
      right: 10,
      child: IconButton(
        icon: const Icon(Icons.close, color: Colors.teal, size: 40),
        onPressed: () => controller.goBack(),
      ),
    );
  }

  Widget _buildHeaderLogo() {
    return Positioned(
      top: 170,
      left: 0,
      right: 0,
      child: Center(
        child: Column(
          children: [
            ClipOval(
              child: Image.network(
                'https://d1q9hzew9xklnj.cloudfront.net/thumbs/sgmb/articles/fit826/255/18f15958.webp',
                width: 120,
                height: 120,
                fit: BoxFit.fitHeight,
              ),
            ),
            const SizedBox(height: 10),
            const Text('Government of Sharjah', style: TextStyle(fontSize: 20, color: Colors.teal)),
            const SizedBox(height: 5),
            const Text('Department of Town Planning & Survey', style: TextStyle(fontSize: 12, color: Colors.teal)),
          ],
        ),
      ),
    );
  }
}