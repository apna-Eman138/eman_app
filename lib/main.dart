import 'package:apna_eman/presentation/auth_screens/auth_gate.dart';
import 'package:apna_eman/presentation/auth_screens/login/provider/login_provider.dart';
import 'package:apna_eman/presentation/auth_screens/login/provider/password_visibility_provider.dart';
import 'package:apna_eman/presentation/auth_screens/signup/provider/signup_provider.dart';
import 'package:apna_eman/presentation/cart_screen/provider/cart_provider.dart';
import 'package:apna_eman/presentation/dashboard/dashboard.dart';
import 'package:apna_eman/presentation/home_screen/view/home_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

// Platform  Firebase App Id
// android   1:596929695426:android:f3b4a34fc1778ca15c355b


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider(),),
        ChangeNotifierProvider(create: (_) => SignUpProvider()),
        ChangeNotifierProvider(create: (_) => PasswordVisibilityProvider()),

      ],
      child:  MyApp(),
    ),
  );}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: AuthGate(), // Main dashboard
      // home: DashboardLayout(), // Main dashboard
      home: HomeView(), // Main dashboard
    );
  }
}


