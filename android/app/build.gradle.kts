plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Read version from pubspec.yaml
val pubspecFile = file("../../pubspec.yaml")
val versionNameFromPubspec = if (pubspecFile.exists()) {
    pubspecFile.readText().let { content ->
        Regex("version:\\s*(\\d+\\.\\d+\\.\\d+)\\+(\\d+)").find(content)?.groupValues?.get(1) ?: "1.0.0"
    }
} else {
    "1.0.0"
}

val versionCodeFromPubspec = if (pubspecFile.exists()) {
    pubspecFile.readText().let { content ->
        Regex("version:\\s*(\\d+\\.\\d+\\.\\d+)\\+(\\d+)").find(content)?.groupValues?.get(2)?.toIntOrNull() ?: 1
    }
} else {
    1
}

android {
    namespace = "com.codestopapp.jotnotes"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.codestopapp.jotnotes"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Explicitly set version from pubspec.yaml to ensure it's reflected in APK/AAB
        versionCode = versionCodeFromPubspec
        versionName = versionNameFromPubspec
    }
    
    // Ensure native libraries are aligned for 16 KB page sizes (required for Android 15+)
    // AGP 8.1+ defaults to uncompressed native libs, and useLegacyPackaging=false ensures proper alignment
    packaging {
        jniLibs {
            useLegacyPackaging = false
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
