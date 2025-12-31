import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../utilities/user/user_management.dart';

Future<bool> signUpManual(String email, String password) async {
  bool isSuccessful = false;

  try {
    // Get Supabase client
    final supabase = Supabase.instance.client;

    // Sign up the user
    final AuthResponse response = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    // Check if sign-up was successful
    if (response.user != null) {
      final String userId = response.user!.id;

      // Save Supabase user ID in SharedPreferences
      UserManagement.setId(userId);

      final responses = await supabase.from('users').insert({
        'id': userId,
        'email_address': email,
      }).select(); // Optional, returns the inserted row

      print("User signed up successfully with ID: $userId");
      isSuccessful = true;
    } else {
      isSuccessful = false;
    }
  } catch (e) {
    print("An error occurred during sign-up: $e");
  }

  return isSuccessful;
}
