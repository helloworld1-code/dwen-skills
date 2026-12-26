import SwiftUI

struct ContentView: View {
    @State private var billText = ""
    @State private var percent = 10

    private let choices = [0, 5, 10, 15, 20]
    private let example = Decimal(99.5).formatted(.number.precision(.fractionLength(2)))

    private var tip: Tip? {
        Tip.parseBill(billText).map { Tip(bill: $0, percent: percent) }
    }

    var body: some View {
        Form {
            Section {
                billField
                if tip == nil && !billText.isEmpty {
                    Label {
                        Text("Enter an amount such as 850 or \(example).")
                            .fixedSize(horizontal: false, vertical: true) // Use more lines, never cut the text off.
                    } icon: {
                        Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.red)
                    }
                }
            } header: {
                heading("Bill")
            }

            Section {
                Picker("Tip percent", selection: $percent) {
                    ForEach(choices, id: \.self) { choice in
                        Text("\(choice)%").tag(choice)
                    }
                }
                .pickerStyle(.segmented)
            } header: {
                heading("Tip")
            }

            Section {
                row("Tip", tip?.amount)
                row("Total", tip?.total)
                    .font(.headline) // Bold, and it grows with the text size that people choose.
            } header: {
                heading("Result")
            }
        }
        .formStyle(.grouped)
        .scrollDismissesKeyboard(.immediately)
    }

    private var billField: some View {
        TextField("Bill amount", text: $billText, prompt: Text("0.00"))
        #if os(iOS)
            .keyboardType(.decimalPad)
        #endif
    }

    /// The standard grey headings are a little too faint. `Color.primary` is the main text color.
    /// A plain `.primary` would stay grey here, because it follows the style of the heading.
    private func heading(_ title: String) -> some View {
        Text(title).foregroundStyle(Color.primary)
    }

    private func row(_ title: String, _ value: Decimal?) -> some View {
        LabeledContent(title) {
            Group {
                if let value {
                    Text(value, format: .number.precision(.fractionLength(2)))
                } else {
                    Text("Enter a bill")
                }
            }
            .foregroundStyle(Color.primary)
        }
    }
}
