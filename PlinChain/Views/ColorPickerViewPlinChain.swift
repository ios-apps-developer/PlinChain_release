import SwiftUI

struct ColorPickerViewPlinChain: View {
    @ObservedObject var gameViewModel: GameViewModelPlinChain
    @State private var showContentPlinChain = false
    @State private var previewBallsPlinChain: [PreviewBallPlinChain] = []
    @State private var selectedPalettePlinChain: Int
    
    init(gameViewModel: GameViewModelPlinChain) {
        self.gameViewModel = gameViewModel
        self._selectedPalettePlinChain = State(initialValue: gameViewModel.settingsManagerPlinChain.selectedColorPalettePlinChain)
    }
    
    var body: some View {
        ZStack {
            
            ForEach(previewBallsPlinChain) { ball in
                Circle()
                    .fill(ball.color.opacity(0.3))
                    .frame(width: ball.size, height: ball.size)
                    .position(ball.position)
                    .animation(.easeInOut(duration: ball.duration).repeatForever(autoreverses: true), value: ball.position)
            }
            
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
                    
                    Text("Choose Color Palette")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                }
                .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                .opacity(showContentPlinChain ? 1.0 : 0.0)
                .animation(.easeInOut(duration: 0.8), value: showContentPlinChain)
                
                Spacer()
                
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 25) {
                        ForEach(0..<gameViewModel.colorPalettesPlinChain.count, id: \.self) { index in
                            ColorPaletteCardPlinChain(
                                palette: gameViewModel.colorPalettesPlinChain[index],
                                isSelected: selectedPalettePlinChain == index,
                                isVisible: showContentPlinChain
                            ) {
                                selectPalettePlinChain(index)
                            }
                            .animation(.easeInOut(duration: 0.5).delay(Double(index) * 0.1), value: showContentPlinChain)
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical, 20)
                }
                
                Button(action: savePalettePlinChain) {
                    HStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 20, weight: .bold))
                        Text("Save Changes")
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
                .padding(.horizontal, 40)
                .padding(.bottom, 10)
                .scaleEffect(showContentPlinChain ? 1.0 : 0.8)
                .opacity(showContentPlinChain ? 1.0 : 0.0)
                .animation(.easeInOut(duration: 0.6).delay(0.5), value: showContentPlinChain)
            }
        }
        .onAppear {
            setupPreviewAnimationsPlinChain()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                showContentPlinChain = true
            }
        }
        .onChange(of: selectedPalettePlinChain) { _ in
            updatePreviewAnimationsPlinChain()
        }
    }
    
    private func selectPalettePlinChain(_ index: Int) {
        gameViewModel.playTapFeedbackPlinChain()
        withAnimation(.easeInOut(duration: 0.3)) {
            selectedPalettePlinChain = index
        }
    }
    
    private func savePalettePlinChain() {
        gameViewModel.playTapFeedbackPlinChain(style: .medium)
        gameViewModel.settingsManagerPlinChain.selectedColorPalettePlinChain = selectedPalettePlinChain
        gameViewModel.returnToMainMenuPlinChain()
    }
    
    private func setupPreviewAnimationsPlinChain() {
        updatePreviewAnimationsPlinChain()
    }
    
    private func updatePreviewAnimationsPlinChain() {
        let screenBounds = UIScreen.main.bounds
        previewBallsPlinChain = []
        
        let palette = gameViewModel.colorPalettesPlinChain[selectedPalettePlinChain]
        
        for i in 0..<4 {
            let delay = Double(i) * 0.2
            let ball = PreviewBallPlinChain(
                id: UUID(),
                position: CGPoint(
                    x: CGFloat.random(in: 50...screenBounds.width - 50),
                    y: CGFloat.random(in: 200...screenBounds.height - 200)
                ),
                color: palette.colors.randomElement() ?? .red,
                size: CGFloat.random(in: 40...80),
                duration: Double.random(in: 4.0...8.0)
            )
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                previewBallsPlinChain.append(ball)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    if let index = previewBallsPlinChain.firstIndex(where: { $0.id == ball.id }) {
                        previewBallsPlinChain[index].position.y += CGFloat.random(in: -100...100)
                        previewBallsPlinChain[index].position.x += CGFloat.random(in: -50...50)
                    }
                }
            }
        }
    }
}

struct ColorPaletteCardPlinChain: View {
    let palette: ColorPalettePlinChain
    let isSelected: Bool
    let isVisible: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 15) {
                Text(palette.name)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.8), radius: 2, x: 1, y: 1)
                
                HStack(spacing: 8) {
                    ForEach(0..<palette.colors.count, id: \.self) { index in
                        Circle()
                            .fill(palette.colors[index])
                            .frame(width: 30, height: 30)
                            .shadow(color: palette.colors[index].opacity(0.5), radius: 3, x: 0, y: 0)
                            .scaleEffect(isVisible ? 1.0 : 0.5)
                            .animation(.easeInOut(duration: 0.4).delay(Double(index) * 0.05), value: isVisible)
                    }
                }
                
                if isSelected {
                    HStack(spacing: 5) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.green)
                        
                        Text("Selected")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.green)
                    }
                    .transition(.opacity)
                }
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 25)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(isSelected ? 0.25 : 0.15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(isSelected ? Color.white.opacity(0.6) : Color.white.opacity(0.3), lineWidth: isSelected ? 2 : 1)
                    )
            )
            .scaleEffect(isSelected ? 1.05 : 1.0)
            .animation(.easeInOut(duration: 0.3), value: isSelected)
        }
        .scaleEffect(isVisible ? 1.0 : 0.8)
        .opacity(isVisible ? 1.0 : 0.0)
    }
}

struct PreviewBallPlinChain: Identifiable {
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
        ColorPickerViewPlinChain(gameViewModel: GameViewModelPlinChain())
    }
}
