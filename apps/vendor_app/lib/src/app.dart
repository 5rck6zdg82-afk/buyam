import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

class VendorApp extends StatelessWidget {
  const VendorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Buyam Vendor',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      home: const Scaffold(
        body: Center(child: Text('Vendor app scaffold complete')),
      ),
    );
  }
}
