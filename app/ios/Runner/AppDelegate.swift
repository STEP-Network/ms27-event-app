import Flutter
import UIKit
import UserNotifications

/// APNs without Firebase: registers for remote notifications on request from
/// Dart, hands the device token over as hex, and routes *remote* pushes that
/// carry the app's payload (`type` next to `aps`) to Dart over
/// `dk.stepnetwork.ms27/apns/events`. Everything else — local reminders from
/// flutter_local_notifications in particular — goes on to `super`, i.e. the
/// plugins. A tap that launched the app is buffered for `getInitialNotification`.
@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private static let methodChannelName = "dk.stepnetwork.ms27/apns"
  private static let eventChannelName = "dk.stepnetwork.ms27/apns/events"

  private var eventSink: FlutterEventSink?
  private var deviceTokenHex: String?
  private var launchNotification: [String: Any]?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Foreground presentation for reminders and the remote-push routing below.
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let messenger = engineBridge.applicationRegistrar.messenger()
    let methods = FlutterMethodChannel(name: Self.methodChannelName, binaryMessenger: messenger)
    methods.setMethodCallHandler { [weak self] call, result in
      guard let self else { return result(nil) }
      switch call.method {
      case "getToken":
        result(self.deviceTokenHex)
      case "register":
        UIApplication.shared.registerForRemoteNotifications()
        result(nil)
      case "getInitialNotification":
        let pending = self.launchNotification
        self.launchNotification = nil
        result(pending)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    FlutterEventChannel(name: Self.eventChannelName, binaryMessenger: messenger).setStreamHandler(self)
  }

  // MARK: - Remote notification registration

  override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
    let hex = deviceToken.map { String(format: "%02x", $0) }.joined()
    deviceTokenHex = hex
    emit(["event": "token", "token": hex])
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
    // Simulator, or a build without the Push capability: Dart stays token-less.
    emit(["event": "token_error", "message": error.localizedDescription])
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  override func application(
    _ application: UIApplication,
    didReceiveRemoteNotification userInfo: [AnyHashable: Any],
    fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
  ) {
    guard Self.isOurs(userInfo) else {
      return super.application(application, didReceiveRemoteNotification: userInfo, fetchCompletionHandler: completionHandler)
    }
    emit(Self.event("background", userInfo: userInfo))
    completionHandler(.noData)
  }

  // MARK: - UNUserNotificationCenterDelegate

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    let content = notification.request.content
    guard notification.request.trigger is UNPushNotificationTrigger, Self.isOurs(content.userInfo) else {
      return super.userNotificationCenter(center, willPresent: notification, withCompletionHandler: completionHandler)
    }
    // Flutter draws its own in-app banner; keep the badge the server set.
    emit(Self.event("foreground", userInfo: content.userInfo, title: content.title, body: content.body))
    completionHandler([.badge])
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let content = response.notification.request.content
    guard response.notification.request.trigger is UNPushNotificationTrigger, Self.isOurs(content.userInfo) else {
      return super.userNotificationCenter(center, didReceive: response, withCompletionHandler: completionHandler)
    }
    let opened = Self.event("opened", userInfo: content.userInfo, title: content.title, body: content.body)
    if let sink = eventSink {
      sink(opened)
    } else {
      launchNotification = opened
    }
    completionHandler()
  }

  // MARK: - Helpers

  private func emit(_ event: [String: Any]) {
    eventSink?(event)
  }

  /// The app's payloads carry the data keys next to `aps` (`type`, `pushId`, …).
  private static func isOurs(_ userInfo: [AnyHashable: Any]) -> Bool {
    userInfo["type"] is String
  }

  private static func event(_ name: String, userInfo: [AnyHashable: Any], title: String? = nil, body: String? = nil) -> [String: Any] {
    var data: [String: String] = [:]
    for (key, value) in userInfo {
      if let key = key as? String, key != "aps", let value = value as? String { data[key] = value }
    }
    let alert = (userInfo["aps"] as? [AnyHashable: Any])?["alert"] as? [AnyHashable: Any]
    var event: [String: Any] = ["event": name, "data": data]
    if let title = Self.nonEmpty(title) ?? alert?["title"] as? String { event["title"] = title }
    if let body = Self.nonEmpty(body) ?? alert?["body"] as? String { event["body"] = body }
    return event
  }

  private static func nonEmpty(_ s: String?) -> String? {
    guard let s, !s.isEmpty else { return nil }
    return s
  }
}

extension AppDelegate: FlutterStreamHandler {
  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    eventSink = events
    if let token = deviceTokenHex { events(["event": "token", "token": token]) }
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    eventSink = nil
    return nil
  }
}
