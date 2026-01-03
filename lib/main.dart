import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import 'package:overlay_support/overlay_support.dart'; // Importante para notificaciones in-app
import 'view_models/auth_view_model.dart';
import 'services/notification_service.dart'; // Importamos el nuevo servicio
import 'views/main_layout.dart';
import 'firebase_options.dart'; 

void main() async {
  // 1. Asegurar que los bindings de Flutter estén listos
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Inicializar el sistema de traducciones
  await EasyLocalization.ensureInitialized();

  // 3. Inicializar Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print("Nota: Firebase ya estaba inicializado o error de config: $e");
  }

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('es')],
      path: 'assets/translations', 
      fallbackLocale: const Locale('en'),
      useOnlyLangCode: true, 
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthViewModel()),
          // Registro del NotificationService
          ChangeNotifierProvider(create: (_) => NotificationService()),
        ],
        // OverlaySupport.global permite que los toasts aparezcan sobre cualquier vista
        child: const OverlaySupport.global(
          child: TribuApp(),
        ),
      ),
    ),
  );
}

class TribuApp extends StatelessWidget {
  const TribuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tribu',
      debugShowCheckedModeBanner: false,
      
      // 4. Configuración obligatoria para Easy Localization
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      theme: ThemeData(
        useMaterial3: true,
        // Color coral representativo de Tribu
        colorSchemeSeed: const Color(0xFFFFB4A2), 
        scaffoldBackgroundColor: const Color(0xFFFFF9F5), 
        textTheme: Theme.of(context).textTheme.apply(
          displayColor: const Color(0xFF4A4A4A),
          bodyColor: const Color(0xFF4A4A4A),
        ),
      ),
      
      home: const MainLayout(),
    );
  }
}