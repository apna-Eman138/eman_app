import 'package:apna_eman/presentation/auth_screens/signup/provider/signup_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_images.dart';
import '../../login/provider/password_visibility_provider.dart';
import '../../login/view/login_view.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  void _submit(SignUpProvider signUpProvider) {
    if (_formKey.currentState!.validate()) {
      signUpProvider.signUp(
        firstName: _firstNameCtrl.text.trim(),
        lastName: _lastNameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final signUpProvider = Provider.of<SignUpProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              const SizedBox(height: 38),



              Image.asset(AppImages.sig1Image, scale: 10,),


              Text('Email Address', style: TextStyle(color: Colors.black, fontSize: 18, fontFamily: 'Times New Roman'),),
              const SizedBox(height: 8),

              /// errors handling
              // if (signUpProvider.error != null)
              //   Text(
              //     signUpProvider.error!,
              //     style: const TextStyle(color: Colors.red),
              //   ),

              // First + Last Name in one row
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _firstNameCtrl,
                      decoration: const InputDecoration(
                          labelText: "First Name",
                          prefixIcon: Icon(Icons.person, color: Colors.blueGrey,),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          )
                      ),                      validator: (v) =>
                      v!.isEmpty ? "Enter first name" : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _lastNameCtrl,
                      decoration: const InputDecoration(
                          labelText: "Last Name",
                          prefixIcon: Icon(Icons.person, color: Colors.blueGrey,),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          )
                      ),                        validator: (v) =>
                      v!.isEmpty ? "Enter last name" : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Email
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email, color: Colors.blueGrey,),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )
                ),                // validator: (v) {
                //   if (v == null || v.isEmpty) return "Enter email";
                //   final emailRegex =
                //   RegExp(r'^[a-zA-Z0-9._%+-]+@(gmail|yahoo|hotmail)\.com$');
                //   if (!emailRegex.hasMatch(v)) {
                //     return "Enter valid email (gmail, yahoo, hotmail with .com)";
                //   }
                //   return null;
                // },
              ),
              const SizedBox(height: 12),

              // Phone
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                    labelText: "Phone",
                    prefixIcon: Icon(Icons.phone, color: Colors.blueGrey,),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )
                ),                // validator: (v) {
                //   if (v == null || v.isEmpty) return "Enter password";
                //   final passwordRegex =
                //   RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{6,}$');
                //   if (!passwordRegex.hasMatch(v)) {
                //     return "Password must be 6+ chars, include upper, lower, number & special char";
                //   }
                //   return null;
                // },
              ),
              const SizedBox(height: 12),

              // Password
              Consumer<PasswordVisibilityProvider>(
                builder: (context, passwordProvider, _) => TextFormField(
                  controller: _passwordCtrl,
                  obscureText: passwordProvider.isPasswordObscure,
                  decoration: InputDecoration(
                    labelText: "Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        passwordProvider.isPasswordObscure
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: passwordProvider.togglePasswordVisibility,
                    ),
                      prefixIcon: Icon(Icons.password, color: Colors.blueGrey,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      )
                  ),
                  // validator: (v) {
                  //   if (v == null || v.isEmpty) return "Enter password";
                  //   final passwordRegex =
                  //   RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{6,}$');
                  //   if (!passwordRegex.hasMatch(v)) {
                  //     return "Password must be 6+ chars, include upper, lower, number & special char";
                  //   }
                  //   return null;
                  // },
                ),
              ),
              const SizedBox(height: 12),

              // Confirm Password
              Consumer<PasswordVisibilityProvider>(
                builder: (context, passwordProvider, _) => TextFormField(
                  controller: _confirmPasswordCtrl,
                  obscureText: passwordProvider.isConfirmPasswordObscure,
                  decoration: InputDecoration(
                    labelText: "Confirm Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        passwordProvider.isConfirmPasswordObscure
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed:
                      passwordProvider.toggleConfirmPasswordVisibility,
                    ),
                      prefixIcon: Icon(Icons.password, color: Colors.blueGrey,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      )
                  ),
                  // validator: (v) {
                  //   if (v == null || v.isEmpty) return "Confirm password";
                  //   if (v != _passwordCtrl.text) return "Passwords do not match";
                  //   return null;
                  // },
                ),
              ),
              const SizedBox(height: 20),

              const SizedBox(height: 20),
              CustomBtn(
                title: 'Sign Up',
                bgColor: Colors.blueAccent.shade100,
                width: double.infinity,
                height: 40,
                ontap: signUpProvider.isLoading
                    ? null
                    : () async {
                  if (_firstNameCtrl.text.trim().isEmpty ||
                      _lastNameCtrl.text.trim().isEmpty ||
                      _phoneCtrl.text.trim().isEmpty ||
                      _emailCtrl.text.trim().isEmpty ||
                      _passwordCtrl.text.trim().isEmpty ||
                      _confirmPasswordCtrl.text.trim().isEmpty) {

                    String missingFields = "";

                    if (_firstNameCtrl.text.trim().isEmpty) missingFields += "First Name, ";
                    if (_lastNameCtrl.text.trim().isEmpty) missingFields += "Last Name, ";
                    if (_phoneCtrl.text.trim().isEmpty) missingFields += "Phone, ";
                    if (_emailCtrl.text.trim().isEmpty) missingFields += "Email, ";
                    if (_passwordCtrl.text.trim().isEmpty) missingFields += "Password, ";
                    if (_confirmPasswordCtrl.text.trim().isEmpty) missingFields += "Confirm Password, ";

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "${missingFields.substring(0, missingFields.length - 2)} cannot be empty",
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  // Confirm Password check
                  if (_passwordCtrl.text.trim() != _confirmPasswordCtrl.text.trim()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Passwords do not match"),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  if (_formKey.currentState!.validate()) {
                    await signUpProvider.signUp(
                      email: _emailCtrl.text.trim(),
                      password: _passwordCtrl.text.trim(),
                      firstName: _firstNameCtrl.text.trim(),
                      lastName: _lastNameCtrl.text.trim(),
                      phone: _phoneCtrl.text.trim(),
                    );

                    if (mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginView()),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Signup successfully"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  }
                },
                child: signUpProvider.isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                  "Sign Up",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),

              // CustomBtn(
              //   title: 'Sign Up',
              //   bgColor: Colors.blueAccent.shade100,
              //   width: double.infinity,
              //   height: 40,
              //   ontap: signUpProvider.isLoading
              //       ? null
              //       : () => _submit(signUpProvider),
              //   child: signUpProvider.isLoading
              //       ? const CircularProgressIndicator()
              //       : const Text("Sign Up"),
              // ),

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



              SizedBox(height: 16,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginView()),
                      );
                    },
                    child: const Text(
                      "Login Account",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline, // optional, looks clickable
                      ),
                    ),
                  ),
                ],
              ),
              // ElevatedButton(
              //   onPressed: signUpProvider.isLoading
              //       ? null
              //       : () => _submit(signUpProvider),
              //   child: signUpProvider.isLoading
              //       ? const CircularProgressIndicator()
              //       : const Text("Sign Up"),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
