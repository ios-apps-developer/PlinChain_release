import SwiftUI

struct GameOverViewPlinChain: View {
    @ObservedObject var gameViewModel: GameViewModelPlinChain
    @State private var showContentPlinChain = false
    @State private var confettiAnimationPlinChain = false
    
    private var isNewRecordPlinChain: Bool {
        gameViewModel.currentRoundPlinChain == gameViewModel.settingsManagerPlinChain.bestScorePlinChain &&
        gameViewModel.currentRoundPlinChain > 1
    }
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()
                .onTapGesture {
                }
            
            if isNewRecordPlinChain && confettiAnimationPlinChain {
                ForEach(0..<20, id: \.self) { index in
                    ConfettiPiecePlinChain(delay: Double(index) * 0.1)
                }
            }
            
            VStack(spacing: 40) {
                Spacer()
                
                VStack(spacing: 15) {
                    if isNewRecordPlinChain {
                        Text("NEW RECORD!")
                            .font(.system(size: 28, weight: .heavy, design: .rounded))
                            .foregroundColor(.yellow)
                            .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                            .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                            .opacity(showContentPlinChain ? 1.0 : 0.0)
                            .animation(.easeInOut(duration: 0.6).delay(0.2), value: showContentPlinChain)
                    }
                    
                    Text("Game Over")
                        .font(.system(size: 42, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.8), radius: 4, x: 3, y: 3)
                        .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                        .opacity(showContentPlinChain ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.8), value: showContentPlinChain)
                }
                
                VStack(spacing: 25) {
                    VStack(spacing: 8) {
                        Text("You completed")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                        
                        HStack(spacing: 8) {
                            Text("\(gameViewModel.currentRoundPlinChain)")
                                .font(.system(size: 48, weight: .bold, design: .rounded))
                                .foregroundColor(isNewRecordPlinChain ? .yellow : .white)
                            
                            Text("rounds")
                                .font(.system(size: 20, weight: .semibold, design: .rounded))
                                .foregroundColor(.white.opacity(0.9))
                        }
                        .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                    }
                    .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                    .opacity(showContentPlinChain ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.8).delay(0.3), value: showContentPlinChain)
                    
                    if gameViewModel.settingsManagerPlinChain.bestScorePlinChain > 0 {
                        HStack(spacing: 15) {
                            Image(systemName: "crown.fill")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.yellow)
                            
                            VStack(spacing: 2) {
                                Text("Best Score")
                                    .font(.system(size: 14, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.7))
                                
                                Text("\(gameViewModel.settingsManagerPlinChain.bestScorePlinChain)")
                                    .font(.system(size: 24, weight: .bold, design: .rounded))
                                    .foregroundColor(.yellow)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.black.opacity(0.4))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
                                )
                        )
                        .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                        .opacity(showContentPlinChain ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.6).delay(0.5), value: showContentPlinChain)
                    }
                }
                
                Spacer()
                
                VStack(spacing: 20) {
                    Button(action: {
                        gameViewModel.playTapFeedbackPlinChain(style: .medium)
                        withAnimation(.easeInOut(duration: 0.3)) {
                            gameViewModel.showingGameOverPlinChain = false
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            gameViewModel.startNewGamePlinChain()
                        }
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "arrow.clockwise")
                                .font(.system(size: 20, weight: .bold))
                            Text("Play Again")
                                .font(.system(size: 20, weight: .bold, design: .rounded))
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
                    .animation(.easeInOut(duration: 0.6).delay(0.7), value: showContentPlinChain)
                    
                    Button(action: {
                        gameViewModel.playTapFeedbackPlinChain()
                        gameViewModel.returnToMainMenuPlinChain()
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "house.fill")
                                .font(.system(size: 18, weight: .bold))
                            Text("Main Menu")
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
                    .animation(.easeInOut(duration: 0.6).delay(0.8), value: showContentPlinChain)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 60)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                showContentPlinChain = true
                
                if isNewRecordPlinChain {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        confettiAnimationPlinChain = true
                    }
                }
            }
        }
    }
}

struct ConfettiPiecePlinChain: View {
    let delay: Double
    @State private var positionPlinChain = CGPoint(x: UIScreen.main.bounds.width/2, y: -20)
    @State private var rotationPlinChain: Double = 0
    @State private var opacityPlinChain: Double = 1
    
    private let colors: [Color] = [.red, .blue, .green, .yellow, .purple, .orange, .pink]
    private let endPosition = CGPoint(x: CGFloat.random(in: 0...UIScreen.main.bounds.width), 
                                    y: UIScreen.main.bounds.height + 50)
    
    var body: some View {
        Rectangle()
            .fill(colors.randomElement() ?? .yellow)
            .frame(width: 8, height: 8)
            .rotationEffect(.degrees(rotationPlinChain))
            .opacity(opacityPlinChain)
            .position(positionPlinChain)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                    withAnimation(.easeIn(duration: 2.5)) {
                        positionPlinChain = endPosition
                        rotationPlinChain = Double.random(in: 0...720)
                        opacityPlinChain = 0
                    }
                }
            }
    }
}

#Preview {
    GameOverViewPlinChain(gameViewModel: GameViewModelPlinChain())
}
