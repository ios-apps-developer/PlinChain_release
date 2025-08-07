import SwiftUI
import StoreKit

struct SettingsViewPlinChain: View {
    @ObservedObject var gameViewModel: GameViewModelPlinChain
    @State private var showContentPlinChain = false
    @State private var showingRateAlertPlinChain = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                VStack(spacing: 20) {
                    HStack {
                        Button(action: {
                            gameViewModel.playTapFeedbackPlinChain()
                            gameViewModel.returnToMainMenuPlinChain()
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Back")
                                    .font(.system(size: 18, weight: .medium, design: .rounded))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 15)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(Color.white.opacity(0.15))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 15)
                                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                    )
                            )
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 50)
                    
                    Text("Settings")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                }
                .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                .opacity(showContentPlinChain ? 1.0 : 0.0)
                .animation(.easeInOut(duration: 0.8), value: showContentPlinChain)
                
                Spacer()
                
                VStack(spacing: 30) {
                    VStack(spacing: 20) {
                        HStack {
                            Text("Audio & Haptics")
                                .font(.system(size: 22, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(color: .black.opacity(0.6), radius: 2, x: 1, y: 1)
                            
                            Spacer()
                        }
                        .padding(.horizontal, 30)
                        
                        SettingsTogglePlinChain(
                            title: "Sound Effects",
                            subtitle: "Enable game sounds",
                            iconName: "speaker.2.fill",
                            isOn: $gameViewModel.settingsManagerPlinChain.isSoundEnabledPlinChain,
                            isVisible: showContentPlinChain,
                            gameViewModel: gameViewModel
                        )
                        
                        SettingsTogglePlinChain(
                            title: "Haptic Feedback",
                            subtitle: "Enable vibrations",
                            iconName: "iphone.radiowaves.left.and.right",
                            isOn: $gameViewModel.settingsManagerPlinChain.isVibrationEnabledPlinChain,
                            isVisible: showContentPlinChain,
                            gameViewModel: gameViewModel
                        )
                    }
                    
                    Rectangle()
                        .fill(Color.white.opacity(0.2))
                        .frame(height: 1)
                        .padding(.horizontal, 30)
                        .opacity(showContentPlinChain ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.6).delay(0.4), value: showContentPlinChain)
                    
                    VStack(spacing: 20) {
                        HStack {
                            Text("About")
                                .font(.system(size: 22, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(color: .black.opacity(0.6), radius: 2, x: 1, y: 1)
                            
                            Spacer()
                        }
                        .padding(.horizontal, 30)
                        
                        Button(action: {
                            gameViewModel.playTapFeedbackPlinChain()
                            rateAppPlinChain()
                        }) {
                            HStack(spacing: 15) {
                                Image(systemName: "star.fill")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.yellow)
                                
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Rate PlinChain")
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                        .foregroundColor(.white)
                                    
                                    Text("Support us with a review")
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                        .foregroundColor(.white.opacity(0.7))
                                }
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.white.opacity(0.5))
                            }
                            .padding(.horizontal, 25)
                            .padding(.vertical, 18)
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color.white.opacity(0.15))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 18)
                                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                    )
                            )
                        }
                        .padding(.horizontal, 30)
                        .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                        .opacity(showContentPlinChain ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.6).delay(0.5), value: showContentPlinChain)
                        
                        VStack(spacing: 8) {
                            Text("PlinChain v1.0")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text("A unique ball-chain reaction game")
                                .font(.system(size: 14, weight: .regular, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                                .multilineTextAlignment(.center)
                        }
                        .padding(.horizontal, 30)
                        .opacity(showContentPlinChain ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.6).delay(0.7), value: showContentPlinChain)
                    }
                }
                
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                showContentPlinChain = true
            }
        }
        .alert("Rate Plin Chain", isPresented: $showingRateAlertPlinChain) {
            Button("Rate Now") {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                    SKStoreReviewController.requestReview(in: windowScene)
                }
            }
            Button("Maybe Later", role: .cancel) { }
        } message: {
            Text("Enjoying Plin Chain? Please consider leaving us a review in the App Store!")
        }
    }
    
    private func rateAppPlinChain() {
        showingRateAlertPlinChain = true
    }
}

struct SettingsTogglePlinChain: View {
    let title: String
    let subtitle: String
    let iconName: String
    @Binding var isOn: Bool
    let isVisible: Bool
    let gameViewModel: GameViewModelPlinChain
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: iconName)
                .font(.system(size: 22, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
//                    .lineLimit(3)
//                    .minimumScaleFactor(0.1)
                
                Text(subtitle)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.7))
                    .minimumScaleFactor(0.5)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                
                .onChange(of: isOn) { _ in
                    gameViewModel.playTapFeedbackPlinChain()
                }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 18)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
        .scaleEffect(isVisible ? 1.0 : 0.8)
        .opacity(isVisible ? 1.0 : 0.0)
        .animation(.easeInOut(duration: 0.6).delay(0.3), value: isVisible)
    }
}

struct CustomToggleStylePlinChain: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(configuration.isOn ? Color.green : Color.gray.opacity(0.5))
                .frame(width: 50, height: 30)
                .overlay(
                    Circle()
                        .fill(Color.white)
                        .frame(width: 26, height: 26)
                        .offset(x: configuration.isOn ? 10 : -10)
                        .animation(.easeInOut(duration: 0.2), value: configuration.isOn)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
        }
    }
}

#Preview {
    ZStack {
        Image("bg_mainPlinChain")
            .resizable()
            .ignoresSafeArea(.all)
        SettingsViewPlinChain(gameViewModel: GameViewModelPlinChain())
    }
}
