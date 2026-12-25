pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositories {
        google()
        mavenCentral()
    }
    versionCatalogs {
        create("libs") {
            from(files("../../../guides/android/examples/01-tip-calculator/gradle/libs.versions.toml"))
        }
    }
}

rootProject.name = "PageCode"
