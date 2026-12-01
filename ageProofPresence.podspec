Pod::Spec.new do |spec|
    spec.name                     = 'ageProofPresence'
    spec.version                  = '1.2.1-beta.4815'
    spec.homepage                 = 'https://github.com/luciditi-digital-id/age-proof-ios-presence-packages'
    spec.source                   = { :http => 'https://github.com/luciditi-digital-id/age-proof-ios-presence-packages/releases/download/v1.2.1-beta.4815/ageProofPresence.xcframework.zip', :sha256 => '7bf3425d2780b1f46d61638c75a3f4478386d6eaee32f2dd3bd7fecd117eda74' }
    spec.authors                  = 'Arissian'
    spec.license                  = { :type => 'Commercial', :text => 'See LICENSE' }
    spec.summary                  = 'Luciditi Age Proof with Presence Library'
    spec.vendored_frameworks      = 'ageProofPresence.xcframework'
    # Compose reads these resources from the app bundle, rather than a .bundle
    # or the static framework. Stage one architecture-independent copy before
    # CocoaPods collects resource paths, retaining the complete directory tree.
    spec.prepare_command = <<-'CMD'
set -eu
source_resources="ageProofPresence.xcframework/ios-arm64/ageProofPresence.framework/composeResources"
if [ ! -d "$source_resources" ]; then
    echo "error: AgeProof Presence archive is missing Compose resources" >&2
    exit 1
fi
for model in sface.onnx minifasnet_v1se.onnx minifasnet_v2.onnx; do
    if [ ! -s "$source_resources/luciditi_libraries.ageproof.presence.generated.resources/files/$model" ]; then
        echo "error: AgeProof Presence archive is missing model $model" >&2
        exit 1
    fi
done
mkdir -p compose-resources
/usr/bin/ditto "$source_resources" compose-resources/composeResources
CMD
    spec.resources = 'compose-resources'
    spec.libraries                = 'c++'
    spec.ios.deployment_target    = '16.0'
    spec.dependency 'GoogleMLKit/BarcodeScanning', '9.0.0'
    spec.dependency 'GoogleMLKit/FaceDetection', '9.0.0'
    spec.dependency 'MLKitVision', '10.0.0'
    spec.dependency 'onnxruntime-objc', '1.23.0'
end

