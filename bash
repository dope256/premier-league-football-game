cd react-native-app
npm install
npm start

cd native-android-app
# Open in Android Studio

cd unity-game
# Open with Unity Editor (2022 LTS or higher)

cd react-native-app
npm run build:android

cd native-android-app
# In Android Studio: Build > Generate Signed Bundle / APK

# In Unity Editor:
# File > Build Settings > Android
# Create Production Build

keytool -genkey -v -keystore premiere-league-game.keystore \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias premiere-league-game

  jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 \
  -keystore premiere-league-game.keystore \
  app-release.apk premiere-league-game

  # Create internal test track
# Invite testers via email
# Run beta for 1-2 weeks

# Run tests
cd flutter-app && flutter test
cd react-native-app && npm test
cd native-android-app && ./gradlew test