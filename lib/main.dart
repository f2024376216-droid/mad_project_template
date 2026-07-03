import 'package:flutter/material.dart';

void main() {
  runApp(const SemesterProjectApp());
}

class SemesterProjectApp extends StatelessWidget {
  const SemesterProjectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Semester Project Template',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Semester Project Starter'),
        ),
      ),
    );
  }
}
