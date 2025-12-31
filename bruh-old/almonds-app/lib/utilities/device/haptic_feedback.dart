import 'package:haptic_feedback/haptic_feedback.dart';

class AppHaptics {
  static Future<void> success() async {
    await Haptics.vibrate(HapticsType.heavy);
  }
}
