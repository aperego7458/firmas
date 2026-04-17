import 'package:firmas/sign_view/signature_page_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generador de Firmas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2C7A2C)),
        fontFamily: 'Roboto',
      ),
      home: const SignatureGeneratorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
