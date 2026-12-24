package com.example.tipcalculator

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.input.TextFieldLineLimits
import androidx.compose.foundation.text.input.rememberTextFieldState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SegmentedButton
import androidx.compose.material3.SegmentedButtonDefaults
import androidx.compose.material3.SingleChoiceSegmentedButtonRow
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import java.math.BigDecimal
import java.text.NumberFormat
import java.util.Locale

private val percents = listOf(0, 5, 10, 15, 20)

@Composable
fun TipScreen() {
    val billField = rememberTextFieldState()
    var percent by rememberSaveable { mutableIntStateOf(10) }

    val locale = LocalConfiguration.current.locales[0]
    val billText = billField.text.toString()
    val bill = parseBill(billText, locale)
    val tip = bill?.let { Tip(it, percent) }
    val showError = billText.isNotBlank() && bill == null

    Scaffold { innerPadding ->
        Column(
            modifier = Modifier
                .padding(innerPadding)
                .imePadding()
                .verticalScroll(rememberScrollState())
                .padding(20.dp),
            verticalArrangement = Arrangement.spacedBy(20.dp),
        ) {
            Text(
                text = stringResource(R.string.app_name),
                style = MaterialTheme.typography.headlineMedium,
                modifier = Modifier.semantics { heading() },
            )

            OutlinedTextField(
                state = billField,
                label = { Text(stringResource(R.string.bill)) },
                isError = showError,
                supportingText = if (showError) {
                    { Text(stringResource(R.string.bill_error, money(BigDecimal("99.5"), locale))) }
                } else {
                    null
                },
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
                lineLimits = TextFieldLineLimits.SingleLine,
                modifier = Modifier.fillMaxWidth(),
            )

            SingleChoiceSegmentedButtonRow(Modifier.fillMaxWidth()) {
                percents.forEachIndexed { index, choice ->
                    SegmentedButton(
                        selected = percent == choice,
                        onClick = { percent = choice },
                        shape = SegmentedButtonDefaults.itemShape(index, percents.size),
                        icon = {},
                    ) {
                        Text(stringResource(R.string.percent, choice), maxLines = 1)
                    }
                }
            }

            ResultRow(stringResource(R.string.tip), tip?.amount, locale)
            ResultRow(stringResource(R.string.total), tip?.total, locale, bold = true)
        }
    }
}

@Composable
private fun ResultRow(label: String, value: BigDecimal?, locale: Locale, bold: Boolean = false) {
    val style: TextStyle = MaterialTheme.typography.titleLarge.copy(
        fontWeight = if (bold) FontWeight.Bold else FontWeight.Normal,
    )
    Row(
        // Screen readers read the label and the amount together.
        modifier = Modifier.fillMaxWidth().semantics(mergeDescendants = true) {},
        horizontalArrangement = Arrangement.SpaceBetween,
    ) {
        Text(label, style = style)
        Text(value?.let { money(it, locale) } ?: stringResource(R.string.enter_bill), style = style)
    }
}

private fun money(value: BigDecimal, locale: Locale): String =
    NumberFormat.getNumberInstance(locale).apply {
        minimumFractionDigits = 2
        maximumFractionDigits = 2
    }.format(value)
