import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/controllers/auth/registration/localController/other_info_controller.dart';
import 'package:sdtps_2f/views/screens/auth/registration/localView/user_profile_page.dart';

class OtherInfoPage extends StatelessWidget {
  const OtherInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtherInfoController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration', style: TextStyle(color: Colors.teal)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.teal),
          onPressed: () => Get.to(const UserProfilePage()),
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
                    _buildTextField('First Name *', controller.updatefirstname),
                    const SizedBox(height: 15),
                    _buildTextField('Father Name *', controller.updatefathername),
                    const SizedBox(height: 15),
                    _buildDropdown('Gender *', controller.model.gender,
                        ['Male', 'Female'], controller.updategender),
                    const SizedBox(height: 15),
                    _buildDropdown('Country *', controller.model.country,
                        ['UAE', 'GCC', 'Arab Country', 'Foreigner Country'], controller.updatecountry),
                    const SizedBox(height: 15),
                    _buildDropdown('ID Type *', controller.model.idType,
                        ['National identity card'], controller.updateidType),
                    const SizedBox(height: 15),
                    _buildTextField('ID Number *', controller.updateidnumber, isNumber: true),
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
        _buildStepCircle('User Profile Info', false),
        _buildConnector(),
        _buildStepCircle('Other Information', true),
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
            child: Text('2', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          )
              : null,
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(color: Colors.black, fontSize: 10.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildConnector() => Container(width: 39, height: 2, color: Colors.teal);

  Widget _buildTextField(String label, Function(String) onChanged, {bool isNumber = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        TextField(
          onChanged: onChanged,
          keyboardType: isNumber ? TextInputType.number : null,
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

  Widget _buildDropdown(String label, RxString value, List<String> items, Function(String) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Obx(() => DropdownButtonFormField<String>(
          initialValue: value.value.isNotEmpty ? value.value : null,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(width: 0.7),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
          onChanged: (val) => onChanged(val!),
        )),
      ],
    );
  }

  // <-- NEW/CHANGED: Shows selected image
  Widget _buildPhotoCopy(OtherInfoController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Personal ID Copy', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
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

  Widget _buildNextButton(OtherInfoController controller) {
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