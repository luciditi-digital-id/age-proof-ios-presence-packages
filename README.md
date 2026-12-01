# AgeProof Presence for iOS

## Install in your iOS app

This repository distributes the compiled AgeProof Presence SDK. The steps below
install version **1.2.1-beta.4815** using CocoaPods, the recommended integration path.
Your app must target iOS 16 or later.

### 1. Install CocoaPods

Install CocoaPods on your Mac if it is not already available. Follow the
[official CocoaPods installation guide](https://guides.cocoapods.org/using/getting-started.html).
You can check an existing installation with:

```sh
pod --version
```

### 2. Create or update your Podfile

Place the `Podfile` beside your app's `.xcodeproj`. Replace `YourApp` with your
actual application target name. The SDK version in this example is already set
for this release.

If you already have a Podfile, merge the pod declaration and deployment-target
hook into it; keep your other dependencies and any existing hook logic.

```ruby
platform :ios, '16.0'

target 'YourApp' do
  use_frameworks!

  pod 'ageProofPresence',
    :podspec => 'https://raw.githubusercontent.com/luciditi-digital-id/age-proof-ios-presence-packages/v1.2.1-beta.4815/ageProofPresence.podspec'
end

# Older transitive pods declare deployment targets rejected by current Xcode.
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'].to_f < 16.0
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
      end
    end
  end
end
```

### 3. Install the library

In Terminal, change to the directory containing your Podfile and run:

```sh
pod install
```

CocoaPods installs Presence, ML Kit, ONNX Runtime, and the required model resources
automatically. No separate model-copy step is needed for a Presence-only app.

### 4. Open the workspace

Open the generated `.xcworkspace` in Xcode and use it for future builds. Select
your application scheme. If migrating from standard AgeProof, remove that package
product from your app target: Presence already includes the holder APIs.

### 5. Add permission descriptions

Add these entries to your app's `Info.plist`, using wording that explains their
purpose to your users:

- `NSCameraUsageDescription` — required for camera access.
- `NSBluetoothAlwaysUsageDescription` — also required for nearby mDoc presentation.

### 6. Import and initialize the SDK

Import the SDK in your Swift integration code:

```swift
import ageProofPresence
```

Initialize the SDK using the API key and environment supplied to you by Luciditi,
then connect activation and presentation methods to your app's flows. Your API
configuration and account eligibility must support the features you intend to use.

### 7. Build and test on an iPhone

Select a physical iPhone, configure your app's signing team, then build and run.
The pinned Google MLImage framework does not support arm64 simulator linking.
Test initialization, camera permissions, face capture, cancellation, and any mDoc
presentation flows you use.

### 8. Save the dependency versions

Commit both `Podfile` and `Podfile.lock` so your team resolves the same SDK and
native dependency versions.

## Upgrade to another release

Change the version in the podspec URL to the release supplied to you, then run:

```sh
pod update ageProofPresence
```

Review and commit the updated Podfile and lockfile. Existing published releases
retain their own podspecs; these dependency guarantees apply to this release.

## Dependencies and packaging

The podspec resolves Google ML Kit BarcodeScanning 9.0.0, FaceDetection 9.0.0,
MLKitVision 10.0.0, and ONNX Runtime Objective-C 1.23.0, including their transitive
dependencies. It also packages Compose resources and the three ONNX models.
Do not add a separate ONNX or TensorFlow Lite pod: Presence uses ONNX for face
matching and liveness inference. Google may include its own inference components
transitively; those are managed by its podspecs.

The SDK is a static framework. Do not link the standard AgeProof holder as well:
Presence already includes its holder APIs. The Presence-only installation is
validated by the publishing pipeline with an unsigned Release iPhone build and
checksums of the bundled ONNX models. Camera/face matching and end-to-end mDoc
flows still require device acceptance testing.

Combining Presence and the separately packaged Verifier in one app requires
additional native linking and resource handling. That combined setup is outside
the minimal Presence-only installation.

## Swift Package Manager

The binary Swift package is also provided, but SPM alone does not resolve the
native CocoaPods dependencies. Prefer the single-pod installation above. Do not
install the Presence binary through both SPM and CocoaPods in the same target.
