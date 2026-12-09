import CoreKit
import SwiftUI

struct ContentView: View {
    @State private var text = "twice daily at 8:00 and 20:00"

    var body: some View {
        NavigationStack {
            Form {
                TextField("How often?", text: $text)
                Section("Dose times") {
                    switch parse(text) {
                    case .success(let schedule):
                        ForEach(schedule.times, id: \.self) { time in
                            Text(time.description)
                        }
                    case .failure(let error):
                        Text("Can't read that yet: \(String(describing: error))")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Schedule check")
        }
    }

    private func parse(_ text: String) -> Result<DoseSchedule, ScheduleParseError> {
        do {
            return .success(try DoseSchedule.parse(text))
        } catch {
            return .failure(error)   // `error` is a ScheduleParseError thanks to typed throws
        }
    }
}

#Preview {
    ContentView()
}
