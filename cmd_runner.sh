#!/bin/bash

echo "🚀 Cleaning project..."
flutter clean
flutter pub get

echo "🎨 Generating Android splash..."
dart run flutter_native_splash:create

echo "🍏 Setting up iOS splash..."

ASSET_SRC="assets/images/splash.png"
ASSET_DST="ios/Runner/Assets.xcassets/SplashBackground.imageset"

# Create imageset folder if not exists
mkdir -p $ASSET_DST

# Copy image into imageset
cp $ASSET_SRC $ASSET_DST/splash.png

# Generate Contents.json for Xcode asset catalog
cat > $ASSET_DST/Contents.json <<EOL
{
  "images" : [
    {
      "idiom" : "universal",
      "filename" : "splash.png",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "version" : 1,
    "author" : "xcode"
  }
}
EOL

echo "📦 Copied splash.png to Assets.xcassets/SplashBackground.imageset"

# Patch LaunchScreen.storyboard
STORYBOARD="ios/Runner/Base.lproj/LaunchScreen.storyboard"

cp "$STORYBOARD" "$STORYBOARD.bak" 2>/dev/null

cat > "$STORYBOARD" <<EOL
<?xml version="1.0" encoding="UTF-8"?>
<document type="com.apple.InterfaceBuilder3.CocoaTouch.Storyboard.XIB" version="3.0" toolsVersion="16096" targetRuntime="iOS.CocoaTouch" launchScreen="YES" initialViewController="ViewController">
    <scenes>
        <scene sceneID="splash">
            <objects>
                <viewController id="ViewController" sceneMemberID="viewController">
                    <view key="view" contentMode="scaleAspectFill" id="mainView">
                        <rect key="frame" x="0.0" y="0.0" width="414" height="896"/>
                        <subviews>
                            <imageView userInteractionEnabled="NO" contentMode="scaleAspectFill" translatesAutoresizingMaskIntoConstraints="NO" image="SplashBackground" id="bgImage"/>
                        </subviews>
                        <constraints>
                            <constraint firstItem="bgImage" firstAttribute="top" secondItem="mainView" secondAttribute="top" id="top"/>
                            <constraint firstItem="bgImage" firstAttribute="bottom" secondItem="mainView" secondAttribute="bottom" id="bottom"/>
                            <constraint firstItem="bgImage" firstAttribute="leading" secondItem="mainView" secondAttribute="leading" id="leading"/>
                            <constraint firstItem="bgImage" firstAttribute="trailing" secondItem="mainView" secondAttribute="trailing" id="trailing"/>
                        </constraints>
                    </view>
                </viewController>
            </objects>
        </scene>
    </scenes>
</document>
EOL

echo "✅ iOS LaunchScreen.storyboard patched to use SplashBackground"

echo "✨ Done!"
