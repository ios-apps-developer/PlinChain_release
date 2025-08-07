import SwiftUI

struct OnboardingViewPlinChain: View {
    @ObservedObject var gameViewModel: GameViewModelPlinChain
    @State private var currentPagePlinChain = 0
    @State private var showContentPlinChain = false
    
    let onboardingPagesPlinChain = [
        OnboardingPagePlinChain(
            title: "Welcome to\nPLIN CHAIN",
            subtitle: "Tap anywhere to create 4 white dots that move in different directions",
            iconName: "hand.tap.fill",
            description: "Touch the screen to spawn dots that fly up, down, left, and right"
        ),
        OnboardingPagePlinChain(
            title: "How to Win",
            subtitle: "Clear all colored balls from the screen with one tap",
            iconName: "target",
            description: "When dots hit balls, the ball disappears and creates 4 new dots. Clear all balls to advance!"
        )
    ]
    
    var body: some View {
        ZStack {
            
            VStack(spacing: 0) {
                TabView(selection: $currentPagePlinChain) {
                    ForEach(0..<onboardingPagesPlinChain.count, id: \.self) { index in
                        OnboardingPageContentPlinChain(
                            page: onboardingPagesPlinChain[index],
                            isVisible: showContentPlinChain
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                VStack(spacing: 0) {
                    HStack(spacing: 10) {
                        ForEach(0..<onboardingPagesPlinChain.count, id: \.self) { index in
                            Circle()
                                .fill(currentPagePlinChain == index ? Color.white : Color.white.opacity(0.3))
                                .frame(width: 10, height: 10)
                                .scaleEffect(currentPagePlinChain == index ? 1.2 : 1.0)
                                .animation(.easeInOut(duration: 0.3), value: currentPagePlinChain)
                        }
                    }
                    .padding(.bottom, 10)
                    
                    HStack(spacing: 40) {
                        if currentPagePlinChain == 0 {
                            Button(action: skipOnboardingPlinChain) {
                                Text("Skip")
                                    .font(.system(size: 18, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 12)
                            }
                            .transition(.opacity)
                        } else {
                            Button(action: previousPagePlinChain) {
                                HStack(spacing: 8) {
                                    Image(systemName: "chevron.left")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("Back")
                                        .font(.system(size: 18, weight: .medium, design: .rounded))
                                }
                                .foregroundColor(.white.opacity(0.8))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 12)
                            }
                            .transition(.opacity)
                        }
                        
                        Spacer()
                        
                        Button(action: nextActionPlinChain) {
                            HStack(spacing: 8) {
                                Text(currentPagePlinChain == onboardingPagesPlinChain.count - 1 ? "Start" : "Next")
                                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                                
                                if currentPagePlinChain < onboardingPagesPlinChain.count - 1 {
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 16, weight: .semibold))
                                }
                            }
                            .foregroundColor(.black)
                            .padding(.horizontal, 25)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(Color.white)
                                    .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                            )
                        }
                        .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                        .animation(.easeInOut(duration: 0.5).delay(0.8), value: showContentPlinChain)
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 50)
                }
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.8)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                showContentPlinChain = true
            }
        }
    }
    
    private func nextActionPlinChain() {
        gameViewModel.playTapFeedbackPlinChain(style: .medium)
        if currentPagePlinChain < onboardingPagesPlinChain.count - 1 {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentPagePlinChain += 1
            }
        } else {
            completeOnboardingPlinChain()
        }
    }
    
    private func previousPagePlinChain() {
        gameViewModel.playTapFeedbackPlinChain()
        if currentPagePlinChain > 0 {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentPagePlinChain -= 1
            }
        }
    }
    
    private func skipOnboardingPlinChain() {
        gameViewModel.playTapFeedbackPlinChain()
        completeOnboardingPlinChain()
    }
    
    private func completeOnboardingPlinChain() {
        gameViewModel.settingsManagerPlinChain.hasCompletedOnboardingPlinChain = true
        withAnimation(.easeInOut(duration: 0.5)) {
            gameViewModel.currentStatePlinChain = .mainMenu
        }
    }
}

struct OnboardingPageContentPlinChain: View {
    let page: OnboardingPagePlinChain
    let isVisible: Bool
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            Image(systemName: page.iconName)
                .font(.system(size: 80, weight: .ultraLight))
                .foregroundColor(.white)
                .scaleEffect(isVisible ? 1.0 : 0.5)
                .opacity(isVisible ? 1.0 : 0.0)
                .animation(.easeInOut(duration: 0.8).delay(0.2), value: isVisible)
            
            Text(page.title)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                .opacity(isVisible ? 1.0 : 0.0)
                .offset(y: isVisible ? 0 : 30)
                .animation(.easeInOut(duration: 0.8).delay(0.4), value: isVisible)
            
            Text(page.subtitle)
                .font(.system(size: 20, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .shadow(color: .black.opacity(0.6), radius: 2, x: 1, y: 1)
                .opacity(isVisible ? 1.0 : 0.0)
                .offset(y: isVisible ? 0 : 20)
                .animation(.easeInOut(duration: 0.8).delay(0.5), value: isVisible)
            
            Text(page.description)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(.white.opacity(0.7))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .shadow(color: .black.opacity(0.4), radius: 1, x: 0, y: 1)
                .opacity(isVisible ? 1.0 : 0.0)
                .offset(y: isVisible ? 0 : 15)
                .animation(.easeInOut(duration: 0.8).delay(0.6), value: isVisible)
            
            Spacer()
        }
        .padding(.horizontal, 30)
    }
}

struct OnboardingPagePlinChain {
    let title: String
    let subtitle: String
    let iconName: String
    let description: String
}

#Preview {
    OnboardingViewPlinChain(gameViewModel: GameViewModelPlinChain())
}
