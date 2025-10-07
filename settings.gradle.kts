pluginManagement {
    plugins {
        val flutterGradlePluginVersion by extra("1.0.0")
        id("dev.flutter.flutter-gradle-plugin") version flutterGradlePluginVersion
    }
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
        maven("https://storage.googleapis.com/download.flutter.io")
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.PREFER_SETTINGS)
    repositories {
        google()
        mavenCentral()
        maven("https://storage.googleapis.com/download.flutter.io")
    }
}

rootProject.name = "nexus_ai_pro"
include(":app")