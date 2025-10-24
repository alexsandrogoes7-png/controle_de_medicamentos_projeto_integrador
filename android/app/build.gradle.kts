plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.controle_de_medicamentos_novo"
    compileSdk = 36   // Subido para atender todos os plugins
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.controle_de_medicamentos_novo"
        minSdk = flutter.minSdkVersion
        targetSdk = 36   // Subido para atender todos os plugins
        versionCode = 1
        versionName = "1.0.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true // habilita core library desugaring
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug") // temporário para gerar APK
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.8.22")
    implementation("androidx.core:core-ktx:1.12.0")
    // Dependência necessária para desugaring
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
