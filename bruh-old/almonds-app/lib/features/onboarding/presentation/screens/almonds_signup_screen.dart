import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../../../utilities/user/user_management.dart';
import '../widgets/almonds_header.dart';
import '../widgets/almonds_button.dart';

/// Signup Page with skip option
class AlmondsSignupScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  const AlmondsSignupScreen({
    super.key,
    required this.onContinue,
    required this.onSkip,
  });

  @override
  State<AlmondsSignupScreen> createState() => _AlmondsSignupScreenState();
}

class _AlmondsSignupScreenState extends State<AlmondsSignupScreen> {
  bool _isLoading = false;
  StreamSubscription<AuthState>? _authSubscription;

  @override
  void initState() {
    super.initState();
    // Listen for auth state changes
    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      data,
    ) async {
      final session = data.session;
      if (session != null && mounted) {
        final userId = session.user.id;
        print('[AUTH] User signed in successfully: $userId');

        // Save user ID to SharedPreferences
        await UserManagement.setId(userId);
        print('[AUTH] User ID saved to SharedPreferences');

        // User successfully signed in, proceed to next screen
        widget.onContinue();
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _handleGoogleSignIn() async {
    print('[GOOGLE_SIGNIN] Starting Google Sign In flow');
    setState(() {
      _isLoading = true;
    });
    print('[GOOGLE_SIGNIN] Loading state set to true');

    try {
      print('[GOOGLE_SIGNIN] Calling signInWithOAuth with provider: google');
      print('[GOOGLE_SIGNIN] Redirect URL: com.rc.almondsapp://login-callback');

      final response = await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'com.rc.almondsapp://login-callback',
      );

      print('[GOOGLE_SIGNIN] OAuth call completed');
      print('[GOOGLE_SIGNIN] Response: $response');
      print('[GOOGLE_SIGNIN] Browser opened, waiting for auth state change...');
    } catch (e, stackTrace) {
      // Handle error
      print('[GOOGLE_SIGNIN] ERROR: $e');
      print('[GOOGLE_SIGNIN] Stack trace: $stackTrace');
      print('[GOOGLE_SIGNIN] Error type: ${e.runtimeType}');

      if (mounted) {
        print('[GOOGLE_SIGNIN] Showing error snackbar');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to sign in with Google: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        print(
          '[GOOGLE_SIGNIN] WARNING: Widget not mounted, skipping error snackbar',
        );
      }
    } finally {
      print('[GOOGLE_SIGNIN] Finally block - cleaning up');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        print('[GOOGLE_SIGNIN] Loading state set to false');
      } else {
        print('[GOOGLE_SIGNIN] WARNING: Widget not mounted in finally block');
      }
      print('[GOOGLE_SIGNIN] Google Sign In flow completed');
    }
  }

  Future<void> _handleAppleSignIn() async {
    print('[APPLE_SIGNIN] Starting Apple Sign In flow');
    setState(() {
      _isLoading = true;
    });
    print('[APPLE_SIGNIN] Loading state set to true');

    try {
      // Get Apple ID credential using native Sign in with Apple
      print('[APPLE_SIGNIN] Requesting Apple ID credential');
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      print('[APPLE_SIGNIN] Got Apple credential');
      print(
        '[APPLE_SIGNIN] Identity token length: ${credential.identityToken?.length ?? 0}',
      );
      print(
        '[APPLE_SIGNIN] Auth code length: ${credential.authorizationCode?.length ?? 0}',
      );

      // Sign in to Supabase with the Apple ID token
      print('[APPLE_SIGNIN] Signing in to Supabase with Apple token');
      final response = await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: credential.identityToken!,
      );
      print('[APPLE_SIGNIN] Supabase sign in completed');
      print('[APPLE_SIGNIN] User: ${response.user?.id}');
      print(
        '[APPLE_SIGNIN] Sign in successful, auth state listener will handle navigation',
      );
    } catch (e, stackTrace) {
      // Handle error
      print('[APPLE_SIGNIN] ERROR: $e');
      print('[APPLE_SIGNIN] Stack trace: $stackTrace');
      print('[APPLE_SIGNIN] Error type: ${e.runtimeType}');

      if (mounted) {
        print('[APPLE_SIGNIN] Showing error snackbar');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to sign in with Apple: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      print('[APPLE_SIGNIN] Finally block - cleaning up');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        print('[APPLE_SIGNIN] Loading state set to false');
      }
      print('[APPLE_SIGNIN] Apple Sign In flow completed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: 16), // Minimal header spacing

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 40),

                        Text(
                          "Create your account",
                          textAlign: TextAlign.left,
                          style: GoogleFonts.inter(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),

                        SizedBox(height: 16),

                        Text(
                          "Save your products and get personalized recommendations",
                          textAlign: TextAlign.left,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: Color(0xFF808080),
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Buttons centered in middle middle of screen
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Google Button
                    Container(
                      width: double.infinity,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(9999),
                        border: Border.all(color: Colors.black, width: 1.5),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _isLoading ? null : _handleGoogleSignIn,
                          borderRadius: BorderRadius.circular(9999),
                          child: Center(
                            child: _isLoading
                                ? SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.black,
                                      ),
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/googleicon.png',
                                        width: 24,
                                        height: 24,
                                        fit: BoxFit.contain,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Icon(
                                                Icons.g_mobiledata,
                                                size: 24,
                                                color: Colors.black,
                                              );
                                            },
                                      ),
                                      SizedBox(width: 12),
                                      Text(
                                        "Continue with Google",
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    // Apple Button
                    Container(
                      width: double.infinity,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _isLoading ? null : _handleAppleSignIn,
                          borderRadius: BorderRadius.circular(9999),
                          child: Center(
                            child: _isLoading
                                ? SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.apple,
                                        size: 24,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 12),
                                      Text(
                                        "Continue with Apple",
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
