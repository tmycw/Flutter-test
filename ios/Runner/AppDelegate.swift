import Flutter
import UIKit

// Flutter 3.44 官方 UIScene 生命周期模板。
// iOS 27 / Xcode 27 起，用最新 SDK 构建的 UIKit App 必须采用 UIScene，否则启动即闪退。
// 迁移要点：
//   1. 用 @main 替代旧的 @UIApplicationMain
//   2. 遵循 FlutterImplicitEngineDelegate
//   3. 插件注册从 didFinishLaunchingWithOptions 移到 didInitializeImplicitFlutterEngine
//   4. 配套的 SceneDelegate.swift 与 Info.plist 中的 UIApplicationSceneManifest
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
  }
}
