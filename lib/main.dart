import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practical/Task_3/presentation/HomeScreen/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false,home: HomeScreen());
  }
}
