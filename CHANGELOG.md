# Changelog

## 0.3.1

- Fewer and shorter log messages, mainly at `logLevel: .debug`.
- New [integration guide](doc/integration-guide.md) for AI coding agents, with prompts in the README.
- No changes to the API or its behaviour.

## 0.3.0

First public release.

- `configure(apiKey:logLevel:customerUserId:)`
- `setCustomerUserId(_:)`
- `sendEvent(_:name:parameters:)` with predefined event types and `CUSTOM` events
- `getCohortwireId()` and `isSdkDisabled()`
- Requires iOS 15 and Xcode 27
