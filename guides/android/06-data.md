Previous: [Compose ideas you need](05-compose.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

# ![Save and load data](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/06-data.svg)

Keep settings, records and secrets on the phone, and load data from the internet.

**On this page:** [Where to save it](#where-to-save-it) · [Settings](#settings) · [Records](#records) · [Secrets](#secrets) · [Load from the internet](#load-from-the-internet) · [Backups](#backups) · [Do you need a server?](#do-you-need-a-server)

## Where to save it

| What | Use |
|---|---|
| A small setting, such as a default tip | DataStore |
| Records, such as tasks or notes | [Room](04-task-list.md#the-database) |
| Login tokens | Encrypted, with a key in the Android Keystore |
| Photos and large files | The app's own folder, with the file name in the database |
| Data shared between people | A server |

Other apps cannot read your app's own folder. Everything in it is deleted when someone removes the app.

## Settings

![](../assets/icons/circle-check.svg) The compiler accepted this example. It needs one library. Add this line inside `dependencies { }` in `app/build.gradle.kts`, then press **Sync Now**. You add other libraries the same way:

```text
implementation("androidx.datastore:datastore-preferences:1.3.0")
```

```kotlin
// Once in the whole app, outside any class.
val Context.settings by preferencesDataStore(name = "settings")

private val defaultTip = intPreferencesKey("default_tip")

fun watchDefaultTip(context: Context): Flow<Int> =
    context.settings.data.map { it[defaultTip] ?: 10 }

suspend fun saveDefaultTip(context: Context, percent: Int) {
    context.settings.edit { it[defaultTip] = percent }
}
```

Reading gives a `Flow`, so the screen updates when the setting changes. Call `saveDefaultTip` from a coroutine: `viewModelScope.launch { }` in a ViewModel. In a screen without one, such as Project 1, put `val scope = rememberCoroutineScope()` in the composable and use `scope.launch { }` when someone taps.

**Do not store passwords or tokens this way.** It is not encrypted by itself.

## Records

Use **Room**. [Project 2](04-task-list.md#the-database) shows a full example, with tests.

**Plan for change.** Once people use your app, their phones hold the old version of your data. Read [Change the database later](04-task-list.md#change-the-database-later) before you rename or remove a field.

## Secrets

![](../assets/icons/book-open.svg)

- **Best: do not keep passwords at all.** Let people sign in with [Credential Manager](https://developer.android.com/identity/credential-manager), Google's tool for passkeys, passwords and Google sign-in.
- **The [Android Keystore](https://developer.android.com/privacy-and-security/keystore)** holds keys that other apps cannot take out. Use such a key to encrypt a login token.
- **Skip `EncryptedSharedPreferences`.** Many guides still suggest it, but Google has retired that library ([Google](https://developer.android.com/privacy-and-security/cryptography)).

**Never put a private key for a paid service inside your app.** People can take an app apart and read what is in it. R8, the tool that shrinks your app, does not hide it. Keep that key on a server, and let the app ask your server.

## Load from the internet

![](../assets/icons/circle-check.svg) This code asked GitHub for public facts about the Kotlin project in an automated test, and got them. It uses **Retrofit**, one of the two libraries that Google's guide names. The other is [Ktor](https://ktor.io/docs/client-create-new-application.html).

```kotlin
@Serializable
data class Repo(val name: String, val stargazers_count: Int)

interface GitHubApi {
    @GET("repos/{owner}/{name}")
    suspend fun repo(@Path("owner") owner: String, @Path("name") name: String): Repo
}

private val json = Json { ignoreUnknownKeys = true }

val gitHub: GitHubApi = Retrofit.Builder()
    .baseUrl("https://api.github.com/")
    .addConverterFactory(json.asConverterFactory("application/json".toMediaType()))
    .build()
    .create(GitHubApi::class.java)

suspend fun describeKotlin(): String = try {
    val repo = gitHub.repo("JetBrains", "kotlin")
    "${repo.name} has ${repo.stargazers_count} stars"
} catch (_: IOException) {
    "No connection. Try again."
} catch (error: HttpException) {
    "The server answered ${error.code()}."
} catch (_: SerializationException) {
    "The answer was not what the app expected."
}
```

It needs `com.squareup.retrofit2:retrofit` and `converter-kotlinx-serialization` 3.0.0, `kotlinx-serialization-json` 1.13.0 and the Kotlin serialization plugin.

You must also ask for the internet in `AndroidManifest.xml`, above `<application>`. People do not see a question for this one:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

What to copy from it:

- **Handle all three kinds of failure.** `IOException` means that the connection failed. `HttpException` means that the server said no, such as `404`. `SerializationException` means that the answer did not have the shape you expected.
- **`ignoreUnknownKeys`** keeps the app working when the server adds a new field.
- **`suspend` keeps the screen moving.** Android stops an app that uses the network on the main thread with `NetworkOnMainThreadException`.

**Use `https`.** Android blocks plain `http` by default for apps that target Android 9 or newer. If you need it while testing, allow one address only, with a [network security configuration](https://developer.android.com/privacy-and-security/security-config).

**Testing with a server on your own computer?** Apps that target Android 17 must ask permission to reach other devices on the same Wi-Fi ([Google](https://developer.android.com/about/versions/17/behavior-changes-17)).

## Backups

![](../assets/icons/book-open.svg) Android can copy your app's data to the person's Google account and put it back on a new phone. In the manifest, `android:allowBackup` turns this on, as in the examples. Since Android 12, a separate file of `dataExtractionRules` decides which data goes along.

Leave login tokens out of the backup. Google explains how in [Back up user data](https://developer.android.com/identity/data/autobackup).

## Do you need a server?

Not for notes, timers or calculators. Data on the phone is simpler, faster and more private.

You need one when people share data, sign in on several devices, or when you must keep a key secret. The web guide shows how to build one in [The server and the database](../web/06-server.md), and an Android app can use the same API.

---

Previous: [Compose ideas you need](05-compose.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)
