import 'package:flutter/material.dart';
import 'screens/lista_contatos_screen.dart';
import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
   if (Platform.isWindows || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contatos GR-mix',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const ListaContatosScreen(),
    );
  }
}