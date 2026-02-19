import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

class AdminPanelApp extends StatelessWidget {
  const AdminPanelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Buyam Admin',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      home: const Scaffold(
        body: Center(child: Text('Admin panel scaffold complete')),
      ),
    );
  }
}
