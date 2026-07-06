import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/views/screens/auth/login_page.dart';
import 'package:sdtps_2f/views/screens/auth/registration/localView/user_profile_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration', style: TextStyle(color: Colors.teal)),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.subdirectory_arrow_left, color: Colors.teal),
          onPressed: () => Get.offAll(() => const LoginPage()),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://img.magnific.com/premium-vector/simple-clean-flat-monochrome-vertical-background-with-mandala-pattern-flourish-detail_179530-1782.jpg?semt=ais_hybrid&w=740&q=80'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildCard('Consultants, Contractors and Private Companies Registration'),
              const SizedBox(height: 15),
              _buildCard('Governmental Department Registration'),
              const SizedBox(height: 15),
              _buildCard('Local and Residents Registration', onTap: () => Get.to(() => const UserProfilePage())),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String title, {VoidCallback? onTap}) {
    return Card(
      elevation: 1,
      color: Colors.teal,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.white), textAlign: TextAlign.center),
        onTap: onTap ?? () {},
      ),
    );
  }
}

