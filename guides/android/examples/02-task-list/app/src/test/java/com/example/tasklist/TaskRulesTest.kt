package com.example.tasklist

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class TaskRulesTest {
    @Test
    fun acceptsANormalTitle() = assertNull(findProblem("Buy rice"))

    @Test
    fun rejectsAnEmptyTitle() = assertEquals(TitleProblem.EMPTY, findProblem(""))

    @Test
    fun allowsExactlyTheLimit() {
        assertNull(findProblem("a".repeat(MAX_TITLE)))
        assertEquals(TitleProblem.TOO_LONG, findProblem("a".repeat(MAX_TITLE + 1)))
    }
}
