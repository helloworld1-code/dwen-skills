import SwiftUI

struct ContentView: View {
    @Bindable var list: TaskList
    @State private var selection: TaskItem.ID?
    @FocusState private var isTyping: Bool

    var body: some View {
        List(list.tasks, selection: $selection) { task in
            row(task)
        }
        .onDeleteCommand {
            // The Delete key removes the selected task.
            if let selection { list.delete(selection) }
        }
        .overlay {
            if list.isLoaded && list.tasks.isEmpty {
                ContentUnavailableView("No tasks yet", systemImage: "checklist", description: Text("Write one above and press Return."))
            }
        }
        .safeAreaInset(edge: .top, spacing: 0) { newTask }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            Text(list.isLoaded ? list.leftToDo : " ")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(.bar)
        }
        .frame(minWidth: 300, minHeight: 300)
        .task {
            list.load()
            isTyping = true
        }
    }

    private var newTask: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                TextField("New task", text: $list.newTitle)
                    .textFieldStyle(.roundedBorder)
                    .focused($isTyping)
                    .onSubmit(add)
                Button("Add task", action: add)
            }
            if let message = list.message {
                Label(message, systemImage: "exclamationmark.triangle.fill")
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(.bar)
    }

    private func row(_ task: TaskItem) -> some View {
        HStack {
            Toggle(isOn: Binding { task.isDone } set: { list.setDone(task.id, $0) }) {
                Text(task.title)
                    .strikethrough(task.isDone)
            }
            .toggleStyle(.checkbox)
            Spacer() // Not part of the check box, so a click here selects the row.
            Button("Delete \(task.title)", systemImage: "trash") { list.delete(task.id) }
                .labelStyle(.iconOnly) // The words stay for screen readers.
                .buttonStyle(.borderless)
                .help("Delete")
        }
        .padding(.vertical, 4)
    }

    private func add() {
        list.add()
        isTyping = true
        if let message = list.message {
            AccessibilityNotification.Announcement(message).post()
        }
    }
}
