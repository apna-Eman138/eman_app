// import 'package:flutter/foundation.dart';
// import 'package:firebase_auth/firebase_auth.dart';
//
// class LoginProvider extends ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   User? _user;
//   bool _isLoading = false;
//   String? _error;
//
//   User? get user => _user;
//   bool get isLoading => _isLoading;
//   String? get error => _error;
//
//   LoginProvider() {
//     _auth.authStateChanges().listen((user) {
//       _user = user;
//       notifyListeners();
//     });
//   }
//
//   Future<bool> signIn(String email, String password) async {
//     try {
//       _setLoading(true);
//       await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       _error = null;
//       return true; // ✅ success
//     } on FirebaseAuthException catch (er) {
//       _error = er.message;
//       return false; // ❌ failure
//     } finally {
//       _setLoading(false);
//     }
//   }
//
//   Future<void> signOut() async {
//     await _auth.signOut();
//   }
//
//   void _setLoading(bool value) {
//     _isLoading = value;
//     notifyListeners();
//   }
// }



import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;
  bool _isLoading = false;
  String? _error;
  String? _role; // ✅ role fetched from Firestore

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get role => _role;
  bool get isAdmin => _role == "admin"; // ✅ easy check

  LoginProvider() {
    _auth.authStateChanges().listen((user) async {
      _user = user;
      if (_user != null) {
        await _fetchUserRole();
      }
      notifyListeners();
    });
  }

  Future<bool> signIn(String email, String password) async {
    try {
      _setLoading(true);
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _user = result.user;
      await _fetchUserRole(); // ✅ fetch role after login
      _error = null;
      return true;
    } on FirebaseAuthException catch (er) {
      _error = er.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    _role = null;
    notifyListeners();
  }

  Future<void> _fetchUserRole() async {
    if (_user == null) return;

    try {
      final doc =
      await _firestore.collection("users").doc(_user!.uid).get();

      if (doc.exists) {
        _role = doc.data()?["role"] ?? "user";
      } else {
        _role = "user"; // default if no role found
      }
    } catch (e) {
      _role = "user"; // fallback
    }

    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
