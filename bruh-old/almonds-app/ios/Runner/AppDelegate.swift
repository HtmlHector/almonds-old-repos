import Flutter
import UIKit
import SuperwallKit  // <-- Add this

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Register plugins
    GeneratedPluginRegistrant.register(with: self)

    // Configure Superwall
    Superwall.configure(apiKey: "YOUR_SUPERWALL_API_KEY") // <-- Replace with your key

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
