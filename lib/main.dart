import 'package:easy_manage/providers/plans_provider.dart';
import 'package:easy_manage/providers/user_data_proider.dart';
import 'package:easy_manage/screens/charts_screen.dart';
import 'package:easy_manage/screens/currant_rates_screen.dart';
import 'package:easy_manage/screens/gemini_ai_screen.dart';
import 'package:easy_manage/screens/home_page_screen.dart';
import 'package:easy_manage/screens/main_page_screen.dart';
import 'package:easy_manage/screens/works_manager_screen.dart';
import 'package:easy_manage/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: Constants.SUPABASE_URL,
    anonKey: Constants.SUPABASE_KEY,
  );

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => UserProfileProvider()),
      ChangeNotifierProvider(create: (context) => PlansProvider(),),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.montserratTextTheme(
          // Burada istediğiniz fontu seçebilirsiniz
          Theme.of(context).textTheme,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), // Kenar yuvarlama
              ),
              foregroundColor: Colors.red),
        ),
      ),
      home: HomePageScreen()
    );
  }
}
