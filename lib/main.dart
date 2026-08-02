import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'services/storage_service.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.initializeHive();

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {

  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'BlockVote',

      theme: ThemeData(

        brightness: Brightness.dark,

        scaffoldBackgroundColor:
            const Color(0xFF081428),

        primaryColor:
            Colors.deepPurple,

        colorScheme:
            ColorScheme.fromSeed(

          seedColor:
              Colors.deepPurple,

          brightness:
              Brightness.dark,
        ),

        appBarTheme:
            const AppBarTheme(

          backgroundColor:
              Colors.deepPurple,

          centerTitle: true,
        ),

        elevatedButtonTheme:
            ElevatedButtonThemeData(

          style:
              ElevatedButton.styleFrom(

            backgroundColor:
                Colors.deepPurple,

            foregroundColor:
                Colors.white,

            shape:
                RoundedRectangleBorder(

              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),
          ),
        ),
      ),

      home: const SplashScreen(),
    );
  }
} 