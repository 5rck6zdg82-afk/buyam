import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

class CustomerApp extends StatelessWidget {
  const CustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Buyam Customer',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      home: const Scaffold(
        body: Center(child: Text('Customer app scaffold complete')),
      ),
    );
  }
}
