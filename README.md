# Cohortwire iOS SDK

The Swift package for the Cohortwire iOS SDK.

## Requirements

- iOS 15 or later
- Xcode 27 or later
- A Cohortwire API key for your app

## Integrate with an AI coding agent

[doc/integration-guide.md](doc/integration-guide.md) walks an AI coding agent, such as Claude Code or Cursor, through adding the SDK to your app: checks, setup, the customer user id, an event plan for you to approve, and a report at the end. Paste this prompt into the agent, in your app's folder:

```text
Add the Cohortwire iOS SDK to this iOS app.
1. Clone https://github.com/tangotreelabs/ios-cohortwire-sdk (git clone --depth 1) into a new
   temporary folder outside this repository. If that fails, stop and show me the error.
2. Read `doc/integration-guide.md` in the clone, and follow it step by step.
   Stop where it says to stop, and ask me before you add any event.
3. Delete the clone when you are done.
```

To review an existing integration without changing it:

```text
Review this app's Cohortwire integration. Clone https://github.com/tangotreelabs/ios-cohortwire-sdk
(git clone --depth 1) into a new temporary folder outside this repository, read
`doc/integration-guide.md` there, and check the app against it, including the "Before you finish"
list. Change nothing in the app; list each problem with its file and line.
```

For a Flutter app, use the [Cohortwire Flutter plugin](https://pub.dev/packages/cohortwire) instead.

## Installation

In Xcode, choose **File → Add Package Dependencies…**, enter

```
https://github.com/tangotreelabs/ios-cohortwire-sdk
```

choose the dependency rule **Up to Next Minor Version** from `0.3.1`, and add the `CohortwireSDK` library to your app target.

In a `Package.swift`:

```swift
.package(url: "https://github.com/tangotreelabs/ios-cohortwire-sdk", .upToNextMinor(from: "0.3.1"))
```

## Configure

Call `configure` once, as early as possible in launch:

```swift
import CohortwireSDK
import SwiftUI

@main
struct MyApp: App {
    init() {
        Cohortwire.shared.configure(apiKey: "YOUR_API_KEY")
    }

    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
```

With an app delegate, call it in `application(_:didFinishLaunchingWithOptions:)`.

The SDK logs errors only. To see more while you integrate, pass `logLevel: .info`; `.off` silences it.

## Customer user id

Set your own id for the signed-in user, so events can be matched to your users. It is kept across launches; pass `nil` to clear it when the user signs out.

```swift
Cohortwire.shared.setCustomerUserId("user-1234")
```

If you know the id at launch, pass it to `configure(apiKey:customerUserId:)` instead.

## Events

```swift
Cohortwire.shared.sendEvent(.PURCHASE, parameters: ["product_id": "pro_yearly", "price": 49.99, "currency": "USD"])
Cohortwire.shared.sendEvent(.CUSTOM, name: "onboarding_skipped")
```

`EventType` lists the predefined events. For anything else use `.CUSTOM` with a `name` of 1 to 128 characters from `A-Z`, `a-z`, `0-9`, `-` and `_`. `parameters` takes JSON values: strings, numbers, booleans, arrays and dictionaries.

## Install id and SDK status

```swift
let id = Cohortwire.shared.getCohortwireId()
let disabled = Cohortwire.shared.isSdkDisabled()
```

`getCohortwireId()` returns the id of this install, a lowercase UUID, and works before `configure`. It is `nil` only when the app runs before the device is first unlocked after a restart; call it again later.

`isSdkDisabled()` is `true` when Cohortwire has switched the SDK off for this session or rejected the API key. Events are ignored while it is.

## Data the SDK collects

Use this list for your privacy policy and your App Store privacy answers.

| Data | Details |
|---|---|
| Cohortwire install id | A random UUID. It is stored in the app and in the keychain, so it survives a reinstall, and it syncs through iCloud Keychain to the user's other devices |
| Vendor identifier (IDFV) | Sent with every event when the system provides it |
| Customer user id | Only if you set one |
| Events | The events you send, with their names and parameters, and automatic install and app open events |
| App and device details | App bundle id and version, iOS version, device model and SDK version |
| Install details | Sent once per install: whether it looks like a new install, a reinstall or an update, the signals behind that, and the App Store storefront country |
| Country | Derived from the network connection when an event reaches our servers |

The SDK does not read the advertising identifier (IDFA) and does not show the App Tracking Transparency prompt. Its privacy manifest is inside the framework.

Don't put data in event parameters that you don't want sent to Cohortwire.

## "Upload Symbols Failed" warning

Xcode may show this warning for `CohortwireSDK.framework` when you upload your app to App Store Connect. It doesn't block the upload.

## Support

[support@tangotreelabs.com](mailto:support@tangotreelabs.com)

To report a security problem, see [SECURITY.md](SECURITY.md).

## License

See [LICENSE](LICENSE).
