import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let deviceChannel = FlutterMethodChannel(
      name: "pegma/device_info",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    deviceChannel.setMethodCallHandler { call, result in
      guard call.method == "getInfo" else {
        result(FlutterMethodNotImplemented)
        return
      }
      var systemInfo = utsname()
      uname(&systemInfo)
      let model = withUnsafeBytes(of: &systemInfo.machine) {
        String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self)
      }
      result([
        "osName": "iOS",
        "osVersion": UIDevice.current.systemVersion,
        "model": model,
      ])
    }
  }
}
