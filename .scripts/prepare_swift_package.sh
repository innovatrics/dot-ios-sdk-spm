#!/usr/bin/env bash

set -e
set -x

download_zip() {
  curl --fail --silent --show-error --location --output "$2" "$1"
  if ! unzip -tq "$2" > /dev/null
  then
    echo "Downloaded product is not a valid zip: $1"
    exit 1
  fi
}

if [ $# != 1 ]
  then
    printf "Invalid arguments count. Should be 1\n"
    exit 1
fi

while [ $# -gt 0 ]; do
  case "$1" in
    --release_version=*)
      RELEASE_VERSION="${1#*=}"
      ;;
    *)
      printf "Invalid argument $1\n"
      exit 1
  esac
  shift
done

cp ".template/Package_template.swift" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-core/$RELEASE_VERSION/DotCore.zip" DotCore.zip
CHECKSUM=$(sha256sum DotCore.zip | awk '{print $1}')
sed -i "s/{checksum_core}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-serialization/$RELEASE_VERSION/DotSerialization.zip" DotSerialization.zip
CHECKSUM=$(sha256sum DotSerialization.zip | awk '{print $1}')
sed -i "s/{checksum_serialization}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-capture/$RELEASE_VERSION/DotCapture.zip" DotCapture.zip
CHECKSUM=$(sha256sum DotCapture.zip | awk '{print $1}')
sed -i "s/{checksum_capture}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-camera/$RELEASE_VERSION/DotCamera.zip" DotCamera.zip
CHECKSUM=$(sha256sum DotCamera.zip | awk '{print $1}')
sed -i "s/{checksum_camera}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-document-commons/$RELEASE_VERSION/DotDocumentCommons.zip" DotDocumentCommons.zip
CHECKSUM=$(sha256sum DotDocumentCommons.zip | awk '{print $1}')
sed -i "s/{checksum_document_commons}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-commons/$RELEASE_VERSION/DotFaceCommons.zip" DotFaceCommons.zip
CHECKSUM=$(sha256sum DotFaceCommons.zip | awk '{print $1}')
sed -i "s/{checksum_face_commons}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-nfc/$RELEASE_VERSION/DotNfc.zip" DotNfc.zip
CHECKSUM=$(sha256sum DotNfc.zip | awk '{print $1}')
sed -i "s/{checksum_nfc}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-document-core/$RELEASE_VERSION/DotDocumentCore.zip" DotDocumentCore.zip
CHECKSUM=$(sha256sum DotDocumentCore.zip | awk '{print $1}')
sed -i "s/{checksum_document_core}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-document-detection/$RELEASE_VERSION/DotDocumentDetection.zip" DotDocumentDetection.zip
CHECKSUM=$(sha256sum DotDocumentDetection.zip | awk '{print $1}')
sed -i "s/{checksum_document_detection}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-document-barcode/$RELEASE_VERSION/DotDocumentBarcode.zip" DotDocumentBarcode.zip
CHECKSUM=$(sha256sum DotDocumentBarcode.zip | awk '{print $1}')
sed -i "s/{checksum_document_barcode}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-palm-core/$RELEASE_VERSION/DotPalmCore.zip" DotPalmCore.zip
CHECKSUM=$(sha256sum DotPalmCore.zip | awk '{print $1}')
sed -i "s/{checksum_palm_core}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-palm-detection/$RELEASE_VERSION/DotPalmDetection.zip" DotPalmDetection.zip
CHECKSUM=$(sha256sum DotPalmDetection.zip | awk '{print $1}')
sed -i "s/{checksum_palm_detection}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-fingers-core/$RELEASE_VERSION/DotFingersCore.zip" DotFingersCore.zip
CHECKSUM=$(sha256sum DotFingersCore.zip | awk '{print $1}')
sed -i "s/{checksum_fingers_core}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-fingers-detection/$RELEASE_VERSION/DotFingersDetection.zip" DotFingersDetection.zip
CHECKSUM=$(sha256sum DotFingersDetection.zip | awk '{print $1}')
sed -i "s/{checksum_fingers_detection}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-fingers-transformation/$RELEASE_VERSION/DotFingersTransformation.zip" DotFingersTransformation.zip
CHECKSUM=$(sha256sum DotFingersTransformation.zip | awk '{print $1}')
sed -i "s/{checksum_fingers_transformation}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-lite-core/$RELEASE_VERSION/DotFaceLiteCore.zip" DotFaceLiteCore.zip
CHECKSUM=$(sha256sum DotFaceLiteCore.zip | awk '{print $1}')
sed -i "s/{checksum_face_lite_core}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-lite-detection/$RELEASE_VERSION/DotFaceLiteDetection.zip" DotFaceLiteDetection.zip
CHECKSUM=$(sha256sum DotFaceLiteDetection.zip | awk '{print $1}')
sed -i "s/{checksum_face_lite_detection}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-core/$RELEASE_VERSION/DotFaceProCore.zip" DotFaceProCore.zip
CHECKSUM=$(sha256sum DotFaceProCore.zip | awk '{print $1}')
sed -i "s/{checksum_face_core}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-verification/$RELEASE_VERSION/DotFaceProVerification.zip" DotFaceProVerification.zip
CHECKSUM=$(sha256sum DotFaceProVerification.zip | awk '{print $1}')
sed -i "s/{checksum_verification}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-expression-neutral/$RELEASE_VERSION/DotFaceProExpressionNeutral.zip" DotFaceProExpressionNeutral.zip
CHECKSUM=$(sha256sum DotFaceProExpressionNeutral.zip | awk '{print $1}')
sed -i "s/{checksum_expression_neutral}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-detection-fast/$RELEASE_VERSION/DotFaceProDetectionFast.zip" DotFaceProDetectionFast.zip
CHECKSUM=$(sha256sum DotFaceProDetectionFast.zip | awk '{print $1}')
sed -i "s/{checksum_detection_fast}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-background-uniformity/$RELEASE_VERSION/DotFaceProBackgroundUniformity.zip" DotFaceProBackgroundUniformity.zip
CHECKSUM=$(sha256sum DotFaceProBackgroundUniformity.zip | awk '{print $1}')
sed -i "s/{checksum_background_uniformity}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-detection-balanced/$RELEASE_VERSION/DotFaceProDetectionBalanced.zip" DotFaceProDetectionBalanced.zip
CHECKSUM=$(sha256sum DotFaceProDetectionBalanced.zip | awk '{print $1}')
sed -i "s/{checksum_detection_balanced}/$CHECKSUM/g" Package.swift

download_zip "https://s3.eu-central-1.amazonaws.com/ios-frameworks.innovatrics.com/dot-face-pro-passive-liveness/$RELEASE_VERSION/DotFaceProPassiveLiveness.zip" DotFaceProPassiveLiveness.zip
CHECKSUM=$(sha256sum DotFaceProPassiveLiveness.zip | awk '{print $1}')
sed -i "s/{checksum_passive}/$CHECKSUM/g" Package.swift

sed -i "s/{version}/$RELEASE_VERSION/g" Package.swift

rm -rf *.zip
exit 0
        



