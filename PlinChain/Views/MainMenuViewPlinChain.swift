import SwiftUI

struct MainMenuViewPlinChain: View {
    @ObservedObject var gameViewModel: GameViewModelPlinChain
    @State private var showContentPlinChain = false
    @State private var animateBackgroundBallsPlinChain = false
    @State private var backgroundBallsPlinChain: [BackgroundBallPlinChain] = []
    
    var body: some View {
        ZStack {
            ForEach(backgroundBallsPlinChain) { ball in
                Circle()
                    .fill(ball.color.opacity(0.2))
                    .frame(width: ball.size, height: ball.size)
                    .position(ball.position)
                    .animation(.easeInOut(duration: ball.duration).repeatForever(autoreverses: true), value: ball.position)
            }
            
            VStack(spacing: 0) {
                VStack(spacing: 20) {
                    VStack(spacing: 5) {
                        Text("PLIN")
                            .font(.system(size: 56, weight: .heavy, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.8), radius: 4, x: 3, y: 3)
                        
                        Text("CHAIN")
                            .font(.system(size: 56, weight: .heavy, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.8), radius: 4, x: 3, y: 3)
                    }
                    .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                    .opacity(showContentPlinChain ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 1.0), value: showContentPlinChain)
                    
                    if gameViewModel.settingsManagerPlinChain.bestScorePlinChain > 0 {
                        VStack(spacing: 5) {
                            Text("Best Score")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.7))
                            
                            Text("\(gameViewModel.settingsManagerPlinChain.bestScorePlinChain)")
                                .font(.system(size: 32, weight: .bold, design: .rounded))
                                .foregroundColor(.yellow)
                                .shadow(color: .black.opacity(0.8), radius: 2, x: 1, y: 1)
                        }
                        .padding(.top, 10)
                        .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                        .opacity(showContentPlinChain ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.8).delay(0.3), value: showContentPlinChain)
                    }
                }
                .padding(.top, 80)
                
                Spacer()
                
                VStack(spacing: 25) {
                    Button(action: {
                        gameViewModel.playTapFeedbackPlinChain(style: .medium)
                        gameViewModel.startNewGamePlinChain()
                    }) {
                        HStack(spacing: 15) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 24, weight: .bold))
                            
                            Text("Start Game")
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                        }
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(Color.white)
                                .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)
                        )
                    }
                    .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                    .opacity(showContentPlinChain ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.6).delay(0.5), value: showContentPlinChain)
                    
                    Button(action: {
                        gameViewModel.playTapFeedbackPlinChain()
                        withAnimation(.easeInOut(duration: 0.4)) {
                            gameViewModel.showingColorPickerPlinChain = true
                            gameViewModel.currentStatePlinChain = .colorPicker
                        }
                    }) {
                        HStack(spacing: 15) {
                            Image(systemName: "paintpalette.fill")
                                .font(.system(size: 20, weight: .semibold))
                            
                            Text("Change Colors")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.15))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                )
                        )
                    }
                    .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                    .opacity(showContentPlinChain ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.6).delay(0.6), value: showContentPlinChain)
                    
                    Button(action: {
                        gameViewModel.playTapFeedbackPlinChain()
                        withAnimation(.easeInOut(duration: 0.4)) {
                            gameViewModel.showingSettingsPlinChain = true
                            gameViewModel.currentStatePlinChain = .settings
                        }
                    }) {
                        HStack(spacing: 15) {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 20, weight: .semibold))
                            
                            Text("Settings")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.15))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                )
                        )
                    }
                    .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                    .opacity(showContentPlinChain ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.6).delay(0.7), value: showContentPlinChain)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 100)
            }
        }
        .onAppear {
            setupBackgroundAnimationsPlinChain()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                showContentPlinChain = true
            }
        }
    }
    
    private func setupBackgroundAnimationsPlinChain() {
        let screenBounds = UIScreen.main.bounds
        backgroundBallsPlinChain = []
        
        let palette = gameViewModel.colorPalettesPlinChain[gameViewModel.settingsManagerPlinChain.selectedColorPalettePlinChain]
        
        for i in 0..<6 {
            let delay = Double(i) * 0.4
            let ball = BackgroundBallPlinChain(
                id: UUID(),
                position: CGPoint(
                    x: CGFloat.random(in: 40...screenBounds.width - 40),
                    y: CGFloat.random(in: 150...screenBounds.height - 150)
                ),
                color: palette.colors.randomElement() ?? .red,
                size: CGFloat.random(in: 30...60),
                duration: Double.random(in: 3.0...6.0)
            )
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                backgroundBallsPlinChain.append(ball)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    if let index = backgroundBallsPlinChain.firstIndex(where: { $0.id == ball.id }) {
                        backgroundBallsPlinChain[index].position.y += CGFloat.random(in: -80...80)
                        backgroundBallsPlinChain[index].position.x += CGFloat.random(in: -40...40)
                    }
                }
            }
        }
    }
}

struct BackgroundBallPlinChain: Identifiable {
    let id: UUID
    var position: CGPoint
    let color: Color
    let size: CGFloat
    let duration: Double
}

#Preview {
    ZStack {
        Image("bg_mainPlinChain")
            .resizable()
            .ignoresSafeArea(.all)
        MainMenuViewPlinChain(gameViewModel: GameViewModelPlinChain())
    }
}
