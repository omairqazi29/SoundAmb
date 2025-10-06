import SwiftUI
struct ContentView: View {
    @State private var selectedSounds: Set<String> = []
    let sounds = ["🌧️ Rain", "🌊 Ocean", "🌲 Forest", "🔥 Fire", "⚪️ White Noise", "☕️ Cafe"]
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.cyan.opacity(0.6), Color.teal.opacity(0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            VStack(spacing: 30) {
                Text("🎵 Sound Amb").font(.system(size: 38, weight: .bold)).foregroundColor(.white).padding(.top, 50)
                Text("Mix ambient sounds").font(.title3).foregroundColor(.white.opacity(0.8))
                VStack(spacing: 15) {
                    ForEach(sounds, id: \.self) { sound in
                        Button(action: { toggleSound(sound) }) {
                            HStack {
                                Text(sound).foregroundColor(.white).font(.title3)
                                Spacer()
                                if selectedSounds.contains(sound) {
                                    Image(systemName: "checkmark.circle.fill").foregroundColor(.green).font(.title2)
                                }
                            }
                            .padding()
                            .background(selectedSounds.contains(sound) ? Color.white.opacity(0.3) : Color.white.opacity(0.1))
                            .cornerRadius(15)
                        }
                    }
                }.padding(.horizontal)
                if !selectedSounds.isEmpty {
                    VStack(spacing: 10) {
                        Text("Now Playing").font(.headline).foregroundColor(.white)
                        Text("\(selectedSounds.count) sounds").font(.title).foregroundColor(.white)
                    }.padding().background(Color.white.opacity(0.2)).cornerRadius(15)
                }
                Spacer()
            }
        }
    }
    func toggleSound(_ sound: String) {
        if selectedSounds.contains(sound) {
            selectedSounds.remove(sound)
        } else {
            selectedSounds.insert(sound)
        }
    }
}
#Preview { ContentView() }
