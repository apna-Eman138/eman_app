import 'package:apna_eman/presentation/auth_screens/login/provider/login_provider.dart';
import 'package:apna_eman/presentation/home_screen/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'login/view/login_view.dart';


class AuthGate extends StatelessWidget{

  const AuthGate({super.key});


  @override
  Widget build(BuildContext context) {

    final auth = Provider.of<LoginProvider>(context);

    if(auth.isLoading){
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
    }
    if(auth.user != null) {
      return const HomeView();
    }
    return const LoginView();
  }
}