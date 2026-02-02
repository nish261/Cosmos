import SwiftUI

struct OnboardingView: View {
    @State private var name: String = ""
    @State private var birthDate = Date()
    @State private var birthTime = Date()
    @State private var birthPlace: String = ""
    @State private var currentStep = 0
    @State private var isCalculating = false
    
    var body: some View {
        ZStack {
            Color.cosmicBackground.edgesIgnoringSafeArea(.all)
            
            if isCalculating {
                CalculatingChartView()
            } else {
                switch currentStep {
                case 0:
                    BirthDetailsView(
                        name: $name,
                        birthDate: $birthDate,
                        birthTime: $birthTime,
                        birthPlace: $birthPlace,
                        onContinue: {
                            currentStep = 1
                        }
                    )
                case 1:
                    ProcessingView(onComplete: {
                        isCalculating = true
                        calculateChart()
                    })
                default:
                    EmptyView()
                }
            }
        }
    }
    
    func calculateChart() {
        Task {
            // Simulate chart calculation
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            
            // Create user with calculated essence
            let astroService = AstrologyService()
            let birthInfo = BirthInfo(
                name: name,
                date: birthDate,
                time: birthTime,
                location: birthPlace
            )
            
            let user = astroService.calculateEssence(from: birthInfo)
            
            await MainActor.run {
                UserStore.shared.saveUser(user)
                isCalculating = false
            }
        }
    }
}

struct BirthDetailsView: View {
    @Binding var name: String
    @Binding var birthDate: Date
    @Binding var birthTime: Date
    @Binding var birthPlace: String
    var onContinue: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Enter the Cosmos")
                .font(.system(.title, design: .serif))
                .foregroundColor(.cosmicGold)
            
            VStack(spacing: 16) {
                CosmicTextField(placeholder: "Full Name", text: $name)
                
                DatePicker("Birth Date", selection: $birthDate, displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .foregroundColor(.white)
                
                DatePicker("Birth Time", selection: $birthTime, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.compact)
                    .foregroundColor(.white)
                
                CosmicTextField(placeholder: "Birth Place (City, Country)", text: $birthPlace)
            }
            .padding()
            
            Button(action: onContinue) {
                Text("Calculate My Chart")
                    .font(.headline)
                    .foregroundColor(.cosmicBackground)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.cosmicGold)
                    )
            }
            .buttonStyle(PlainButtonStyle())
            .disabled(name.isEmpty || birthPlace.isEmpty)
            .opacity(name.isEmpty || birthPlace.isEmpty ? 0.5 : 1.0)
            .padding(.horizontal)
        }
        .padding()
    }
}

struct ProcessingView: View {
    var onComplete: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Mapping the Cosmos")
                .font(.system(.title2, design: .serif))
                .foregroundColor(.cosmicGold)
            
            Button(action: onComplete) {
                Text("Reveal My Essence")
                    .font(.headline)
                    .foregroundColor(.cosmicBackground)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.cosmicGold)
                    )
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal)
        }
        .padding()
    }
}

struct CalculatingChartView: View {
    @State private var rotation: Double = 0
    
    var body: some View {
        VStack(spacing: 32) {
            ZStack {
                Circle()
                    .stroke(Color.cosmicAccent.opacity(0.3), lineWidth: 2)
                    .frame(width: 100, height: 100)
                
                Circle()
                    .trim(from: 0, to: 0.7)
                    .stroke(Color.cosmicGold, lineWidth: 3)
                    .frame(width: 100, height: 100)
                    .rotationEffect(.degrees(rotation))
            }
            .onAppear {
                withAnimation(
                    Animation.linear(duration: 2)
                        .repeatForever(autoreverses: false)
                ) {
                    rotation = 360
                }
            }
            
            Text("Calculating Your Essence...")
                .font(.system(.headline, design: .serif))
                .foregroundColor(.cosmicGold)
        }
    }
}

struct CosmicTextField: View {
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .textFieldStyle(PlainTextFieldStyle())
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(0.1))
            )
            .foregroundColor(.white)
    }
}
