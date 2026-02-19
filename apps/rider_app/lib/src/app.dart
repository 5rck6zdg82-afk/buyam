import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

class RiderApp extends StatelessWidget {
  const RiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Buyam Rider',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      home: const Scaffold(
        body: Center(child: Text('Rider app scaffold complete')),
      ),
    );
  }
}
