"""Copies the Kotlin code out of the guide's pages, so that the build can check it."""
import re
from pathlib import Path

here = Path(__file__).parent
pages = here.parents[2] / "guides" / "android"
IMPORTS = {
    "basics": [],
    "compose": """
android.os.Build
androidx.compose.foundation.background
androidx.compose.foundation.clickable
androidx.compose.foundation.isSystemInDarkTheme
androidx.compose.foundation.layout.*
androidx.compose.foundation.lazy.LazyColumn
androidx.compose.foundation.lazy.items
androidx.compose.foundation.selection.toggleable
androidx.compose.material3.*
androidx.compose.runtime.*
androidx.compose.runtime.saveable.rememberSaveable
androidx.compose.ui.Alignment
androidx.compose.ui.Modifier
androidx.compose.ui.platform.LocalContext
androidx.compose.ui.semantics.Role
androidx.compose.ui.tooling.preview.Preview
androidx.compose.ui.unit.dp
androidx.navigation3.runtime.NavKey
androidx.navigation3.runtime.entryProvider
androidx.navigation3.runtime.rememberNavBackStack
androidx.navigation3.ui.NavDisplay
kotlinx.serialization.Serializable
""".split(),
    "data": """
android.content.Context
androidx.datastore.preferences.core.edit
androidx.datastore.preferences.core.intPreferencesKey
androidx.datastore.preferences.preferencesDataStore
java.io.IOException
kotlinx.coroutines.flow.Flow
kotlinx.coroutines.flow.map
kotlinx.serialization.Serializable
kotlinx.serialization.SerializationException
kotlinx.serialization.json.Json
okhttp3.MediaType.Companion.toMediaType
retrofit2.HttpException
retrofit2.Retrofit
retrofit2.converter.kotlinx.serialization.asConverterFactory
retrofit2.http.GET
retrofit2.http.Path
""".split(),
}
for name, page in {"basics": "02-kotlin.md", "compose": "05-compose.md", "data": "06-data.md"}.items():
    text = (pages / page).read_text()
    blocks = re.findall(r"^```kotlin\n(.*?)^```", text, re.S | re.M)
    assert blocks, page
    out = here / "src/main/java/pages" / name / "Code.kt"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(f"package pages.{name}\n\n" + "".join(f"import {i}\n" for i in IMPORTS[name]) + "\n" + "\n".join(blocks))
    print(page, len(blocks), "pieces of code")
    if name == "basics":
        expected = re.search(r"^```text\n(.*?)^```", text, re.S | re.M).group(1)
        target = here / "src/test/resources/expected.txt"
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(expected)
