package com.example.tasklist

const val MAX_TITLE = 120

enum class TitleProblem { EMPTY, TOO_LONG }

/** Returns what is wrong with a title, or null if it is fine. Pass in trimmed text. */
fun findProblem(title: String): TitleProblem? = when {
    title.isEmpty() -> TitleProblem.EMPTY
    title.length > MAX_TITLE -> TitleProblem.TOO_LONG
    else -> null
}
