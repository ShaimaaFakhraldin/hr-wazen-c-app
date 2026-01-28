echo "Build Release APK by Flavor"

#flutter build apk --flavor dev -t lib/config/env/dev/dev_main.dart --release
#flutter build apk --flavor staging -t lib/config/mock/dev/mock_main.dart --release
#flutter build apk --flavor prod -t lib/config/env/production/production_main.dart --release

flutter build apk --flavor dev -t lib/config/env/dev/dev_main.dart --release
]