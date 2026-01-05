import 'package:flutter/material.dart';
import 'package:project_practice/welcomepage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://ffzhhviqnvuptfstpujl.supabase.co',
    anonKey: 'sb_publishable_GpbxSn72TB9pzcjCTBTKBA_C0abd-C8',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: Welcomepage(),
    );
  }
}

//MfrW74wRA9xgyn7N
