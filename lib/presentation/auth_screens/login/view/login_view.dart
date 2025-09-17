import 'package:apna_eman/core/constants/app_images.dart';
import 'package:apna_eman/presentation/auth_screens/login/provider/login_provider.dart';
import 'package:apna_eman/presentation/auth_screens/signup/view/signup_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../home_screen/view/home_view.dart';
import '../provider/password_visibility_provider.dart';

// Your CustomBtn import here
// import 'path/to/custom_btn.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<LoginProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 38),

                Image.asset(AppImages.log2Image),

                const SizedBox(height: 20),

                const Text(
                  'Email Address',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Times New Roman',
                  ),
                ),
                const SizedBox(height: 8),

                // email field
                TextFormField(
                  controller: _emailCtrl,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email, color: Colors.blueGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  validator: (val) =>
                  val == null || val.isEmpty ? "Enter email" : null,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Enter Password',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Times New Roman',
                  ),
                ),
                const SizedBox(height: 8),

                // password field
                Consumer<PasswordVisibilityProvider>(
                  builder: (context, passwordProvider, _) => TextFormField(
                    controller: _passwordCtrl,
                    obscureText: passwordProvider.isPasswordObscure,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon:
                      const Icon(Icons.password, color: Colors.blueGrey),
                      suffixIcon: IconButton(
                        icon: Icon(
                          passwordProvider.isPasswordObscure
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: passwordProvider.togglePasswordVisibility,
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                    validator: (val) =>
                    val == null || val.isEmpty ? "Enter password" : null,
                  ),
                ),

                const SizedBox(height: 20),

                // ✅ Login Button
                CustomBtn(
                  title: 'Log In',
                  bgColor: Colors.blueAccent.shade100,
                  width: double.infinity,
                  height: 40,
                  ontap: auth.isLoading
                      ? null
                      : () async {
                    if (_formKey.currentState!.validate()) {
                      final success = await auth.signIn(
                        _emailCtrl.text.trim(),
                        _passwordCtrl.text.trim(),
                      );

                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Login Successful"),
                            backgroundColor: Colors.green,
                          ),
                        );

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const HomeView()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                auth.error ?? "Login Failed, try again."),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: auth.isLoading
                      ? const CircularProgressIndicator()
                      : const Text(
                    "Log In",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),

                const SizedBox(height: 16),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Forgot Password',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SignUpScreen()),
                        );
                      },
                      child: const Text(
                        "Register Account",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




//
// CustomBtn(
//   title: 'Log In',
//   bgColor: Colors.blueAccent.shade100,
//   width: double.infinity,
//   height: 40,
//   ontap: auth.isLoading
//       ? null
//       : () {
//     if (_formKey.currentState!.validate()) {
//       auth.signIn(
//         _emailCtrl.text.trim(),
//         _passwordCtrl.text.trim(),
//       );
//     }
//   },
//   child: auth.isLoading
//       ? const CircularProgressIndicator()
//       : const Text("Log In", style: TextStyle(color: Colors.white, fontSize: 18),),
// ),

// error handling

// if(auth.error != null)
//   Text(auth.error!, style: const TextStyle(color: Colors.red)),

class CustomBtn extends StatelessWidget {
  final String title;
  final double? height, width;
  final Color bgColor;
  final DecorationImage? bgImage;
  final Widget? child;
  final VoidCallback? ontap;

  const CustomBtn({
    super.key, this.height, this.width, required this.bgColor, this.bgImage, this.child, required this.title, this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        height: height,
          width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: bgColor,
          image: bgImage,
        ),
        child: Center(child: Text(title, style: TextStyle(color: Colors.white, fontSize: 18),)),
      ),
    );
  }
}


// validator: (v) {
//   if (v == null || v.isEmpty) return "Enter email";
//   final emailRegex =
//   RegExp(r'^[a-zA-Z0-9._%+-]+@(gmail|yahoo|hotmail)\.com$');
//   if (!emailRegex.hasMatch(v)) {
//     return "Enter valid email (gmail, yahoo, hotmail with .com)";
//   }
//   return null;
// },


// validator: (v) {
//   if (v == null || v.isEmpty) return "Enter password";
//   final passwordRegex =
//   RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{6,}$');
//   if (!passwordRegex.hasMatch(v)) {
//     return "Password must be 6+ chars, include upper, lower, number & special char";
//   }
//   return null;
// },
