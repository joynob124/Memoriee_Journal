import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:memory_jar/firebase_options.dart';
import 'screens/auth_gate.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyJournal());
}

class MyJournal extends StatelessWidget {
  const MyJournal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Memoriee Journal',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),useMaterial3: true,
        textTheme: GoogleFonts.quicksandTextTheme(
          Theme.of(context).textTheme,
        )
      ),
      home: const AuthGate(),
    );
  }
}

