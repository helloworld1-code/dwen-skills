import java.io.ByteArrayOutputStream
import java.io.PrintStream
import kotlinx.coroutines.runBlocking
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Assume.assumeFalse
import org.junit.Test

class PagesTest {
    @Test
    fun basicsPrintWhatThePageSays() {
        val before = System.out
        val written = ByteArrayOutputStream()
        System.setOut(PrintStream(written))
        try {
            pages.basics.main()
        } finally {
            System.setOut(before)
        }
        val expected = javaClass.getResource("/expected.txt")!!.readText()
        assertEquals(expected.trim(), written.toString().replace("\r\n", "\n").trim())
    }

    @Test
    fun loadsFromTheInternet() {
        val answer = runBlocking { pages.data.describeKotlin() }
        println("The page's network code answered: $answer")
        // GitHub limits how often one address may ask. That is not a mistake in the code.
        assumeFalse(answer.startsWith("The server answered 403") || answer.startsWith("The server answered 429"))
        assertTrue(answer, Regex("kotlin has \\d+ stars").matches(answer))
    }
}
