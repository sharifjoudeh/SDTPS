import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/routes/app_routes.dart';
import 'package:sdtps_2f/views/screens/home/home_page.dart';
import 'package:image_picker_windows/image_picker_windows.dart';

void main() async {
  ImagePickerWindows.registerWith();
  runApp(const Sdtps());
}

class Sdtps extends StatelessWidget {
  const Sdtps({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SdtpsTest',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const Homepage(),
      debugShowCheckedModeBanner: false,
      getPages: AppRoutes.routes,
    );
  }
}