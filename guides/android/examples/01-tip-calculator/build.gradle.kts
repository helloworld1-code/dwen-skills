// Android's build plugin brings Kotlin with it. The Compose plugin sets which Kotlin version is used.
plugins {
    alias(libs.plugins.android.application) apply false
    alias(libs.plugins.compose.compiler) apply false
}
