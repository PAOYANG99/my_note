import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';  // เพิ่มบรรทัดนี้
import 'routes.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // เพิ่ม initializeDateFormatting สำหรับ locale 'th_TH'
  await initializeDateFormatting('th_TH');

  runApp(const MyNoteApp());
}

class MyNoteApp extends StatelessWidget {
  const MyNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Note',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        
        ),
      initialRoute: AppRoutes.welcome,
      routes: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
