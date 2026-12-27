import 'package:flutter/material.dart';
import 'package:mobile/screens/mainshell.dart';

void main() {
  runApp(const Chronique());
}

class Chronique extends StatefulWidget {
  const Chronique({ super.key });

  @override
  State<Chronique> createState() => _ChroniqueState();
}

class _ChroniqueState extends State<Chronique> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A47B8)),
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
      ),
      home: MainShell()
    );
  }
}
