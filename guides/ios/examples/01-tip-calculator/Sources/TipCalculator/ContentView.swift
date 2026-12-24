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
            Section("Bill") {
                billField
                if tip == nil && !billText.isEmpty {
                    Text("Enter an amount such as 850 or \(example).")
                        .foregroundStyle(.red)
                }
            }

            Section("Tip") {
                Picker("Tip percent", selection: $percent) {
                    ForEach(choices, id: \.self) { choice in
                        Text("\(choice)%").tag(choice)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("Result") {
                row("Tip", tip?.amount)
                row("Total", tip?.total)
                    .fontWeight(.bold)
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

    private func row(_ title: String, _ value: Decimal?) -> some View {
        LabeledContent(title) {
            if let value {
                Text(value, format: .number.precision(.fractionLength(2)))
            } else {
                Text("Enter a bill")
            }
        }
    }
}
