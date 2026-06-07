import SwiftUI

struct ContentView: View {
    
    @State private var timeBlock: String = "X PM - X PM"
    @State private var newTask: String = ""
    
    @State private var tasks: [String] = [
        "Math Homework",
        "Study Biology",
        "Clean Room"
    ]
    
    var body: some View {
        NavigationView {
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("FlowState")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.blue)
                
                Text("Available Time")
                    .font(.headline)
                
                TextField("e.g. X PM - X PM", text: $timeBlock)
                    .textFieldStyle(.roundedBorder)
                
                Divider()
                
                Text("Tasks")
                    .font(.headline)
                
                HStack {
                    TextField("New task", text: $newTask)
                        .textFieldStyle(.roundedBorder)
                    
                    Button("Add") {
                        guard !newTask.isEmpty else { return }
                        tasks.append(newTask)
                        newTask = ""
                    }
                }
                
                List {
                    ForEach(tasks, id: \.self) { task in
                        HStack {
                            Text(task)
 
                            Spacer()

                            Button {
                                if let index = tasks.firstIndex(of: task) {
                                    tasks.remove(at: index)
                                }
                            } label: {
                                Image(systemName: "trash")
                                    .foregroundStyle(.red)
                            }
                        }
                    }
                }
                Spacer()
                
                Button {
                    // later: generate schedule
                } label: {
                    Text("Generate Flow")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
