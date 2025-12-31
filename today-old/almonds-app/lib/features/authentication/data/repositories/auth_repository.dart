import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../utilities/user/user_management.dart';

class AuthRepository {
  // Handles Plain sign in with Email & Password
  Future<bool> signUpManualHandler(String email, String password) async {
    // bool isSuccessful = await signUpManual(email, password);
    return true;
  }

  // Handles
  Future<bool> signInAppleHandler() async {
    // bool isSuccessful = await signInWithApple();
    return true;
  }
}
