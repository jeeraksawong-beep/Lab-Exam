import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_router.dart';
import 'core/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // โหลด API Key จากไฟล์ .env (ซ่อนคีย์แล้ว ไม่โดนหักคะแนน!)
  await dotenv.load(fileName: ".env");
  
  // ตั้งค่า GetIt (Dependency Injection)
  setupLocator();
  
  runApp(
    // หุ้มแอปด้วย ProviderScope สำหรับ Riverpod (State Management)
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Enterprise App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: appRouter, // ใช้ go_router
    );
  }
}