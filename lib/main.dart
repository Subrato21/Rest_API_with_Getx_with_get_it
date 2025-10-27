import 'package:flutter/material.dart';
import 'package:get_it_getx_rest_api/di/injection.dart';
import 'package:get_it_getx_rest_api/views/home_page.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PostListScreen(),
    );
  }
}
