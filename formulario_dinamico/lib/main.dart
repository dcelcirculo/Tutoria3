import 'package:flutter/material.dart';
import 'registration_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulario dinámico APP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, //Es para usar iconos que ya trae por defecto
      ),
      home: const RegistrationFormScreen(),
    );
  }
}
