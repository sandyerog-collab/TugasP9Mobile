import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:tugas9/firebase_options.dart';
import 'package:tugas9/home_page.dart';
import 'package:tugas9/login_page.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(                                                         // menghubungkan dengan firebase
      options: DefaultFirebaseOptions.currentPlatform,
    );
  runApp(
    MyApp()
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Firebase',
      debugShowCheckedModeBanner: false,
      home: AuthWrapper(),                                                     // panggil class nya
    );
  }
}
                                   // buat class //////
class AuthWrapper extends StatelessWidget {  // agar otomatis login meskipun di refresh
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?> (                                                // siapa yang menggunakan
      stream: FirebaseAuth.instance.authStateChanges(), 
      builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting){                // membuat loading 
          return Center(child: CircularProgressIndicator());
        }
        if(snapshot.hasData){                                                  // jika berhasil login akan kemana
          return HomePage();
        }
        return LoginPage();
      },
    );
  }
}