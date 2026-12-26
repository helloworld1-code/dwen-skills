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
                TextField("Bill", text: $billText, prompt: Text("0.00"))
                Picker("Tip percent", selection: $percent) {
                    ForEach(choices, id: \.self) { choice in
                        Text("\(choice)%").tag(choice)
                    }
                }
                .pickerStyle(.segmented)
            } footer: {
                if tip == nil && !billText.isEmpty {
                    Label("Enter an amount such as 850 or \(example).", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(Color.primary)
                }
            }

            Section {
                row("Tip", tip?.amount)
                row("Total", tip?.total)
                    .font(.headline)
            }
        }
        .formStyle(.grouped)
        .frame(width: 400)
        .fixedSize(horizontal: false, vertical: true)
        .toolbar {
            Button("Copy total", systemImage: "doc.on.doc", action: copyTotal)
                .keyboardShortcut("c", modifiers: [.command, .shift])
                .disabled(tip == nil)
                .help("Copy the total (Shift-Command-C)")
        }
    }

    private func row(_ title: String, _ value: Decimal?) -> some View {
        LabeledContent(title) {
            Text(value.map(money) ?? "Enter a bill")
                .foregroundStyle(Color.primary)
                .textSelection(.enabled)
        }
    }

    private func money(_ value: Decimal) -> String {
        value.formatted(.number.precision(.fractionLength(2)))
    }

    private func copyTotal() {
        guard let tip else { return }
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(money(tip.total), forType: .string)
    }
}
