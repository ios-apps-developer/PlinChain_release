import SwiftUI

struct GameplayViewPlinChain: View {
    @ObservedObject var gameViewModel: GameViewModelPlinChain
    @State private var showPauseMenuPlinChain = false
    @State private var roundTransitionPlinChain = false
    @State private var showRoundLabelPlinChain = false
    
    var body: some View {
        ZStack {
            GeometryReader { geometry in
                ZStack {
                    Rectangle()
                        .fill(Color.clear)
                        .contentShape(Rectangle())
                        .onTapGesture { location in
                            gameViewModel.handleTapPlinChain(at: location)
                        }
                    
                    ForEach(gameViewModel.ballsPlinChain) { ball in
                        Circle()
                            .fill(
                                RadialGradient(
                                    gradient: Gradient(colors: [
                                        ball.color.opacity(0.9),
                                        ball.color,
                                        ball.color.opacity(0.7)
                                    ]),
                                    center: .center,
                                    startRadius: 5,
                                    endRadius: ball.radius
                                )
                            )
                            .frame(width: ball.radius * 2, height: ball.radius * 2)
                            .position(ball.position)
                            .shadow(color: ball.color.opacity(0.5), radius: 5, x: 0, y: 0)
                            .animation(.easeInOut(duration: 0.1), value: ball.position)
                    }
                    
                    ForEach(gameViewModel.dotsPlinChain) { dot in
                        Circle()
                            .fill(
                                RadialGradient(
                                    gradient: Gradient(colors: [
                                        Color.white,
                                        Color.white.opacity(0.8)
                                    ]),
                                    center: .center,
                                    startRadius: 1,
                                    endRadius: dot.radius
                                )
                            )
                            .frame(width: dot.radius * 2, height: dot.radius * 2)
                            .position(dot.position)
                            .shadow(color: .white.opacity(0.6), radius: 3, x: 0, y: 0)
                    }
                }
            }
            
            VStack {
                HStack {
                    Button(action: {
                        gameViewModel.playTapFeedbackPlinChain()
                        gameViewModel.pauseGamePlinChain()
                        withAnimation(.easeInOut(duration: 0.3)) {
                            showPauseMenuPlinChain = true
                        }
                    }) {
                        Image(systemName: "pause.fill")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(
                                Circle()
                                    .fill(Color.black.opacity(0.6))
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                    )
                            )
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 2) {
                        Text("Round")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Text("\(gameViewModel.currentRoundPlinChain)")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.8), radius: 2, x: 1, y: 1)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.black.opacity(0.6))
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .scaleEffect(showRoundLabelPlinChain ? 1.2 : 1.0)
                    .animation(.easeInOut(duration: 0.3), value: showRoundLabelPlinChain)
                    
                    Spacer()
                    
                    Color.clear
                        .frame(width: 44, height: 44)
                }
                .padding(.horizontal, 20)
                .padding(.top, 50)
                
                Spacer()
                
                if gameViewModel.ballsPlinChain.count > 0 && gameViewModel.dotsPlinChain.isEmpty {
                    VStack(spacing: 8) {
                        Text("Tap anywhere to create dots")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.9))
                            .shadow(color: .black.opacity(0.8), radius: 2, x: 1, y: 1)
                        
                        Text("Clear all colored balls to advance")
                            .font(.system(size: 14, weight: .regular, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                            .shadow(color: .black.opacity(0.6), radius: 1, x: 0, y: 1)
                    }
                    .padding(.bottom, 40)
                    .transition(.opacity)
                }
            }
            
            if roundTransitionPlinChain || gameViewModel.isTransitioningRoundsPlinChain {
                ZStack {
                    Color.black.opacity(0.8)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 20) {
                        Text("Round \(gameViewModel.currentRoundPlinChain)")
                            .font(.system(size: 48, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.8), radius: 4, x: 2, y: 2)
                        
                        if gameViewModel.isTransitioningRoundsPlinChain {
                            Text("Prepare yourself...")
                                .font(.system(size: 20, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                                .shadow(color: .black.opacity(0.6), radius: 2, x: 1, y: 1)
                        } else {
                            Text("Get Ready!")
                                .font(.system(size: 20, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                                .shadow(color: .black.opacity(0.6), radius: 2, x: 1, y: 1)
                        }
                    }
                    .scaleEffect((roundTransitionPlinChain || gameViewModel.isTransitioningRoundsPlinChain) ? 1.0 : 0.5)
                    .opacity((roundTransitionPlinChain || gameViewModel.isTransitioningRoundsPlinChain) ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.5), value: roundTransitionPlinChain)
                    .animation(.easeInOut(duration: 0.5), value: gameViewModel.isTransitioningRoundsPlinChain)
                }
                .transition(.opacity)
            }
            
            if showPauseMenuPlinChain {
                ZStack {
                    Color.black.opacity(0.8)
                        .ignoresSafeArea()
                        .onTapGesture {
                        }
                    
                    VStack(spacing: 30) {
                        Text("Game Paused")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                        
                        VStack(spacing: 20) {
                            Button(action: {
                                gameViewModel.playTapFeedbackPlinChain(style: .medium)
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    showPauseMenuPlinChain = false
                                }
                                gameViewModel.resumeGamePlinChain()
                            }) {
                                HStack(spacing: 12) {
                                    Image(systemName: "play.fill")
                                        .font(.system(size: 18, weight: .bold))
                                    Text("Resume")
                                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                                }
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color.white)
                                        .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
                                )
                            }
                            
                            Button(action: {
                                gameViewModel.playTapFeedbackPlinChain()
                                gameViewModel.returnToMainMenuPlinChain()
                            }) {
                                HStack(spacing: 12) {
                                    Image(systemName: "house.fill")
                                        .font(.system(size: 18, weight: .bold))
                                    Text("Main Menu")
                                        .font(.system(size: 20, weight: .semibold, design: .rounded))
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
                        }
                        .padding(.horizontal, 40)
                    }
                }
                .transition(.opacity)
            }
            
            if gameViewModel.showingGameOverPlinChain {
                GameOverViewPlinChain(gameViewModel: gameViewModel)
                    .transition(.opacity)
            }
        }
        .onReceive(gameViewModel.$currentRoundPlinChain) { newRound in
            if newRound > 1 {
                showRoundTransitionPlinChain()
            }
        }
    }
    
    private func showRoundTransitionPlinChain() {
        withAnimation(.easeInOut(duration: 0.5)) {
            roundTransitionPlinChain = true
            showRoundLabelPlinChain = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.easeInOut(duration: 0.5)) {
                roundTransitionPlinChain = false
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            showRoundLabelPlinChain = false
        }
    }
}

#Preview {
    ZStack {
        Image("bg_mainPlinChain")
            .resizable()
            .ignoresSafeArea(.all)
        GameplayViewPlinChain(gameViewModel: GameViewModelPlinChain())
    }
}
