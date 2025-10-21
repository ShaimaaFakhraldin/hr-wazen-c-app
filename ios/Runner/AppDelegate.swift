import Flutter
import UIKit
import GoogleMaps
import Firebase
import flutter_local_notifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
   GMSServices.provideAPIKey("AIzaSyDydN82GLQ6s8RqKGT5y-EA2uQFT6VDaRw")
    GeneratedPluginRegistrant.register(with: self)
        FirebaseApp.configure()
        UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
