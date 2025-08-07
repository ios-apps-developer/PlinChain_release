import SwiftUI
import AVFoundation

class AudioManagerPlinChain: ObservableObject {
    private var audioPlayer: AVAudioPlayer?
    
    init() {
        setupAudio()
    }
    
    private func setupAudio() {
        guard let url = Bundle.main.url(forResource: "tapPlinChain", withExtension: "wav") else { return }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
        } catch {
            print("\(error)")
        }
    }
    
    func playTapSoundPlinChain() {
        audioPlayer?.stop()
        audioPlayer?.currentTime = 0
        audioPlayer?.play()
    }
}

class HapticManagerPlinChain {
    static let shared = HapticManagerPlinChain()
    
    private init() {}
    
    func playHapticPlinChain(style: UIImpactFeedbackGenerator.FeedbackStyle = .light) {
        let impact = UIImpactFeedbackGenerator(style: style)
        impact.impactOccurred()
    }
}

enum GameStatePlinChain {
    case loading
    case onboarding
    case mainMenu
    case gameplay
    case gameOver
    case settings
    case colorPicker
}

struct BallPlinChain: Identifiable {
    let id = UUID()
    var position: CGPoint
    var velocity: CGVector
    var color: Color
    var radius: CGFloat = 15
}

struct DotPlinChain: Identifiable {
    let id = UUID()
    var position: CGPoint
    var velocity: CGVector
    var radius: CGFloat = 4
}

struct ColorPalettePlinChain {
    let id = UUID()
    let name: String
    let colors: [Color]
}

class SettingsManagerPlinChain: ObservableObject {
    @Published var isSoundEnabledPlinChain: Bool {
        didSet { UserDefaults.standard.set(isSoundEnabledPlinChain, forKey: "soundEnabledPlinChain") }
    }
    
    @Published var isVibrationEnabledPlinChain: Bool {
        didSet { UserDefaults.standard.set(isVibrationEnabledPlinChain, forKey: "vibrationEnabledPlinChain") }
    }
    
    @Published var hasCompletedOnboardingPlinChain: Bool {
        didSet { UserDefaults.standard.set(hasCompletedOnboardingPlinChain, forKey: "onboardingCompletedPlinChain") }
    }
    
    @Published var bestScorePlinChain: Int {
        didSet { UserDefaults.standard.set(bestScorePlinChain, forKey: "bestScorePlinChain") }
    }
    
    @Published var selectedColorPalettePlinChain: Int {
        didSet { UserDefaults.standard.set(selectedColorPalettePlinChain, forKey: "selectedPalettePlinChain") }
    }
    
    init() {
        self.isSoundEnabledPlinChain = UserDefaults.standard.object(forKey: "soundEnabledPlinChain") as? Bool ?? true
        self.isVibrationEnabledPlinChain = UserDefaults.standard.object(forKey: "vibrationEnabledPlinChain") as? Bool ?? true
        self.hasCompletedOnboardingPlinChain = UserDefaults.standard.object(forKey: "onboardingCompletedPlinChain") as? Bool ?? false
        self.bestScorePlinChain = UserDefaults.standard.object(forKey: "bestScorePlinChain") as? Int ?? 0
        self.selectedColorPalettePlinChain = UserDefaults.standard.object(forKey: "selectedPalettePlinChain") as? Int ?? 0
    }
}

class GameViewModelPlinChain: ObservableObject {
    @Published var currentStatePlinChain: GameStatePlinChain = .loading
    @Published var ballsPlinChain: [BallPlinChain] = []
    @Published var dotsPlinChain: [DotPlinChain] = []
    @Published var currentRoundPlinChain = 1
    @Published var isGamePausedPlinChain = false
    @Published var showingColorPickerPlinChain = false
    @Published var showingGameOverPlinChain = false
    @Published var showingSettingsPlinChain = false
    @Published var isTransitioningRoundsPlinChain = false
    @Published var hasPlayerMovedPlinChain = false
    
    let colorPalettesPlinChain: [ColorPalettePlinChain] = [
        ColorPalettePlinChain(name: "Classic", colors: [.red, .blue, .green, .yellow, .purple, .orange]),
        ColorPalettePlinChain(name: "Ocean", colors: [.blue, .cyan, .teal, Color(red: 0.1, green: 0.5, blue: 0.8), Color(red: 0.0, green: 0.4, blue: 0.7), Color(red: 0.2, green: 0.6, blue: 0.9)]),
        ColorPalettePlinChain(name: "Sunset", colors: [.orange, .red, .pink, Color(red: 1.0, green: 0.6, blue: 0.0), Color(red: 0.9, green: 0.3, blue: 0.4), Color(red: 1.0, green: 0.4, blue: 0.7)]),
        ColorPalettePlinChain(name: "Forest", colors: [.green, Color(red: 0.0, green: 0.8, blue: 0.0), Color(red: 0.2, green: 0.6, blue: 0.2), Color(red: 0.4, green: 0.8, blue: 0.2), Color(red: 0.1, green: 0.5, blue: 0.1), Color(red: 0.3, green: 0.7, blue: 0.3)])
    ]
    
    private var gameTimerPlinChain: Timer?
    @ObservedObject var settingsManagerPlinChain = SettingsManagerPlinChain()
    @ObservedObject var audioManagerPlinChain = AudioManagerPlinChain()
    
    init() {
        startLoadingSequencePlinChain()
    }
    
    func startLoadingSequencePlinChain() {
        let loadingTime = Double.random(in: 3.0...6.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + loadingTime) {
            withAnimation(.easeInOut(duration: 0.5)) {
                if self.settingsManagerPlinChain.hasCompletedOnboardingPlinChain {
                    self.currentStatePlinChain = .mainMenu
                } else {
                    self.currentStatePlinChain = .onboarding
                }
            }
        }
    }
    
    func startNewGamePlinChain() {
        gameTimerPlinChain?.invalidate()
        gameTimerPlinChain = nil
        
        currentRoundPlinChain = 1
        ballsPlinChain.removeAll()
        dotsPlinChain.removeAll()
        isTransitioningRoundsPlinChain = false
        isGamePausedPlinChain = false
        showingGameOverPlinChain = false
        hasPlayerMovedPlinChain = false
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.setupRoundPlinChain()
            withAnimation(.easeInOut(duration: 0.5)) {
                self.currentStatePlinChain = .gameplay
            }
        }
    }
    
    func setupRoundPlinChain() {
        let ballCount = min(3 + currentRoundPlinChain, 12)
        let screenBounds = UIScreen.main.bounds
        let palette = colorPalettesPlinChain[settingsManagerPlinChain.selectedColorPalettePlinChain]
        
        for _ in 0..<ballCount {
            let position = CGPoint(
                x: CGFloat.random(in: 50...screenBounds.width - 50),
                y: CGFloat.random(in: 200...screenBounds.height - 200)
            )
            
            let velocity = CGVector(
                dx: CGFloat.random(in: -100...100),
                dy: CGFloat.random(in: -100...100)
            )
            
            let ball = BallPlinChain(
                position: position,
                velocity: velocity,
                color: palette.colors.randomElement() ?? .red
            )
            
            ballsPlinChain.append(ball)
        }
        
        startGameTimerPlinChain()
    }
    
    func startGameTimerPlinChain() {
        gameTimerPlinChain?.invalidate()
        gameTimerPlinChain = Timer.scheduledTimer(withTimeInterval: 1.0/60.0, repeats: true) { _ in
            self.updateGameStatePlinChain()
        }
    }
    
    func updateGameStatePlinChain() {
        guard currentStatePlinChain == .gameplay && !isGamePausedPlinChain else { return }
        
        let screenBounds = UIScreen.main.bounds
        
        for i in 0..<ballsPlinChain.count {
            ballsPlinChain[i].position.x += ballsPlinChain[i].velocity.dx / 60.0
            ballsPlinChain[i].position.y += ballsPlinChain[i].velocity.dy / 60.0
            
            if ballsPlinChain[i].position.x <= ballsPlinChain[i].radius {
                ballsPlinChain[i].position.x = ballsPlinChain[i].radius
                ballsPlinChain[i].velocity.dx = abs(ballsPlinChain[i].velocity.dx)
            }
            if ballsPlinChain[i].position.x >= screenBounds.width - ballsPlinChain[i].radius {
                ballsPlinChain[i].position.x = screenBounds.width - ballsPlinChain[i].radius
                ballsPlinChain[i].velocity.dx = -abs(ballsPlinChain[i].velocity.dx)
            }
            if ballsPlinChain[i].position.y <= ballsPlinChain[i].radius + 100 {
                ballsPlinChain[i].position.y = ballsPlinChain[i].radius + 100
                ballsPlinChain[i].velocity.dy = abs(ballsPlinChain[i].velocity.dy)
            }
            if ballsPlinChain[i].position.y >= screenBounds.height - ballsPlinChain[i].radius - 100 {
                ballsPlinChain[i].position.y = screenBounds.height - ballsPlinChain[i].radius - 100
                ballsPlinChain[i].velocity.dy = -abs(ballsPlinChain[i].velocity.dy)
            }
        }
        
        var newDots: [DotPlinChain] = []
        var ballsToRemove: Set<UUID> = []
        var newDotsToAdd: [CGPoint] = []
        
        for dot in dotsPlinChain {
            var updatedDot = dot
            updatedDot.position.x += dot.velocity.dx / 60.0
            updatedDot.position.y += dot.velocity.dy / 60.0
            
            if updatedDot.position.x < -10 || updatedDot.position.x > screenBounds.width + 10 ||
               updatedDot.position.y < -10 || updatedDot.position.y > screenBounds.height + 10 {
                continue
            }
            
            var hitBall = false
            for ball in ballsPlinChain {
                if ballsToRemove.contains(ball.id) { continue }
                
                let distance = sqrt(pow(updatedDot.position.x - ball.position.x, 2) + pow(updatedDot.position.y - ball.position.y, 2))
                if distance < ball.radius + updatedDot.radius {
                    ballsToRemove.insert(ball.id)
                    newDotsToAdd.append(ball.position)
                    hitBall = true
                    break
                }
            }
            
            if !hitBall {
                newDots.append(updatedDot)
            }
        }
        
        dotsPlinChain = newDots
        ballsPlinChain.removeAll { ball in ballsToRemove.contains(ball.id) }
        
        for position in newDotsToAdd {
            createDotsAtPositionPlinChain(position)
        }
        
        if ballsPlinChain.isEmpty && !isTransitioningRoundsPlinChain {
            nextRoundPlinChain()
            return
        }
        
        if dotsPlinChain.isEmpty && !ballsPlinChain.isEmpty && !isTransitioningRoundsPlinChain && hasPlayerMovedPlinChain {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                if self.currentStatePlinChain == .gameplay && 
                   self.dotsPlinChain.isEmpty && 
                   !self.ballsPlinChain.isEmpty && 
                   !self.isTransitioningRoundsPlinChain &&
                   !self.showingGameOverPlinChain &&
                   self.hasPlayerMovedPlinChain {
                    self.gameOverPlinChain()
                }
            }
        }
    }
    
    func handleTapPlinChain(at location: CGPoint) {
        guard currentStatePlinChain == .gameplay && !isGamePausedPlinChain && !isTransitioningRoundsPlinChain else { return }
        
        hasPlayerMovedPlinChain = true
        
        createDotsAtPositionPlinChain(location)
        
        playTapFeedbackPlinChain()
    }
    
    func playTapFeedbackPlinChain(style: UIImpactFeedbackGenerator.FeedbackStyle = .light) {
        if settingsManagerPlinChain.isSoundEnabledPlinChain {
            audioManagerPlinChain.playTapSoundPlinChain()
        }
        
        if settingsManagerPlinChain.isVibrationEnabledPlinChain {
            HapticManagerPlinChain.shared.playHapticPlinChain(style: style)
        }
    }
    
    func createDotsAtPositionPlinChain(_ position: CGPoint) {
        let speed: CGFloat = 150.0
        let directions: [CGVector] = [
            CGVector(dx: 0, dy: -speed),
            CGVector(dx: 0, dy: speed),
            CGVector(dx: speed, dy: 0),
            CGVector(dx: -speed, dy: 0)
        ]
        
        for direction in directions {
            let dot = DotPlinChain(position: position, velocity: direction)
            dotsPlinChain.append(dot)
        }
    }
    
    func nextRoundPlinChain() {
        gameTimerPlinChain?.invalidate()
        gameTimerPlinChain = nil
        
        isTransitioningRoundsPlinChain = true
        currentRoundPlinChain += 1
        
        dotsPlinChain.removeAll()
        ballsPlinChain.removeAll()
        
        hasPlayerMovedPlinChain = false
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            guard self.currentStatePlinChain == .gameplay else { return }
            
            self.setupRoundPlinChain()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                if self.currentStatePlinChain == .gameplay {
                    self.isTransitioningRoundsPlinChain = false
                }
            }
        }
    }
    
    func gameOverPlinChain() {
        gameTimerPlinChain?.invalidate()
        
        if currentRoundPlinChain > settingsManagerPlinChain.bestScorePlinChain {
            settingsManagerPlinChain.bestScorePlinChain = currentRoundPlinChain
        }
        
        withAnimation(.easeInOut(duration: 0.3)) {
            showingGameOverPlinChain = true
        }
    }
    
    func pauseGamePlinChain() {
        isGamePausedPlinChain = true
        gameTimerPlinChain?.invalidate()
    }
    
    func resumeGamePlinChain() {
        isGamePausedPlinChain = false
        startGameTimerPlinChain()
    }
    
    func returnToMainMenuPlinChain() {
        gameTimerPlinChain?.invalidate()
        gameTimerPlinChain = nil
        
        ballsPlinChain.removeAll()
        dotsPlinChain.removeAll()
        currentRoundPlinChain = 1
        hasPlayerMovedPlinChain = false
        
        withAnimation(.easeInOut(duration: 0.5)) {
            currentStatePlinChain = .mainMenu
            showingGameOverPlinChain = false
            showingSettingsPlinChain = false
            showingColorPickerPlinChain = false
            isGamePausedPlinChain = false
            isTransitioningRoundsPlinChain = false
        }
    }
}

struct ContentView: View {
    @StateObject private var gameViewModelPlinChain = GameViewModelPlinChain()
    
    var body: some View {
        ZStack {
            Image("bg_mainPlinChain")
                .resizable()
                .ignoresSafeArea(.all)
            
            switch gameViewModelPlinChain.currentStatePlinChain {
            case .loading:
                LoadingViewPlinChain()
                    .transition(.opacity)
                
            case .onboarding:
                OnboardingViewPlinChain(gameViewModel: gameViewModelPlinChain)
                    .transition(.slide)
                
            case .mainMenu:
                MainMenuViewPlinChain(gameViewModel: gameViewModelPlinChain)
                    .transition(.slide)
                
            case .gameplay:
                GameplayViewPlinChain(gameViewModel: gameViewModelPlinChain)
                    .transition(.slide)
                
            case .settings:
                SettingsViewPlinChain(gameViewModel: gameViewModelPlinChain)
                    .transition(.slide)
                
            case .colorPicker:
                ColorPickerViewPlinChain(gameViewModel: gameViewModelPlinChain)
                    .transition(.slide)
                
            case .gameOver:
                EmptyView()
            }
        }
        .environmentObject(gameViewModelPlinChain)
    }
}

#Preview {
    ContentView()
}
