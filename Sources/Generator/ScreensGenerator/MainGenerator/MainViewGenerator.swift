import SwiftUI

enum GeneratorDestination: Hashable {
    case contacts
    case calendar
    case media
}

struct MainViewGenerator: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                NavigationLink(value: GeneratorDestination.contacts) {
                    Text("Contacts")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(8)
                }

                NavigationLink(value: GeneratorDestination.calendar) {
                    Text("Calendar")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(8)
                }

                NavigationLink(value: GeneratorDestination.media) {
                    Text("Media")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8)
                }
            }
            .padding()
            .foregroundColor(.white)
            .navigationDestination(for: GeneratorDestination.self) { destination in
                switch destination {
                case .contacts:
                    ContactsView()
                case .calendar:
                    CalendarView()
                case .media:
                    MediaView()
                }
            }
        }
    }
}
