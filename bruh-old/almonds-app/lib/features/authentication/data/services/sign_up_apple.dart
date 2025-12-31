// Handles
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<bool> signInWithApple() async {
  // Get Supabase client
  final supabase = Supabase.instance.client;

  bool isSuccessful = false;

  try {
    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    // Signs user up
    final response = await Supabase.instance.client.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: credential.identityToken!,
    );

    // Extracts User ID from Supabase Auth Sign Up
    final userId = response.user?.id;

    // Inserts user object to users table
    final responses = await supabase.from('users').insert({
      'id': userId,
      'email_address': credential.email,
    }).select(); // Optional, returns the inserted row

    isSuccessful = true;
  } catch (e, stackTrace) {
    // Handle error
    print('[APPLE_SIGNIN] ERROR: $e');
    print('[APPLE_SIGNIN] Stack trace: $stackTrace');
    print('[APPLE_SIGNIN] Error type: ${e.runtimeType}');
  } finally {
    print('[APPLE_SIGNIN] Finally block - cleaning up');

    print('[APPLE_SIGNIN] Apple Sign In flow completed');
  }

  return isSuccessful;
}
