import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthRepository repository = AuthRepository();

  Future<void> signUpManualHandler(
    String email,
    String password,
    VoidCallback onContinue,
  ) async {
    // Gets instance of Shared Preferences
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Calls Repository to sign up user manually
    bool isSuccessful = await repository.signUpManualHandler(email, password);

    if (isSuccessful == true) {
      onContinue();

      // Sets default string to Home Screen if sign up is successful
      prefs.setString("activeScreen", "home");
    }
  }

  Future<void> appleSignUpHandler(BuildContext context) async {
    // Gets instance of Shared Preferences
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Calls Repository to sign up user via apple
    bool isSuccessful = await repository.signInAppleHandler();

    if (isSuccessful == true) {
      Navigator.pushReplacementNamed(context, '/community');

      // Sets default string to Home Screen if sign up is successful
      prefs.setString("activeScreen", "home");
    }
  }
}
