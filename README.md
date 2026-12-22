# Cohortwire iOS SDK

The Swift package for the [Cohortwire](https://cohortwire.com) iOS SDK.

## Requirements

- iOS 15 or later
- Xcode 27 or later
- A Cohortwire API key for your app

## Installation

In Xcode, choose **File → Add Package Dependencies…**, enter

```
https://github.com/tangotreelabs/ios-cohortwire-sdk
```

choose the dependency rule **Up to Next Minor Version** from `0.3.0`, and add the `CohortwireSDK` library to your app target.

In a `Package.swift`:

```swift
.package(url: "https://github.com/tangotreelabs/ios-cohortwire-sdk", .upToNextMinor(from: "0.3.0"))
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

## "Upload Symbols Failed" warning

Xcode may show this warning for `CohortwireSDK.framework` when you upload your app to App Store Connect. It doesn't block the upload.

## Support

[support@tangotreelabs.com](mailto:support@tangotreelabs.com)

## License

See [LICENSE](LICENSE).
