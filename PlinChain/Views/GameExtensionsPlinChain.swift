import SwiftUI
import UIKit

extension View {
    func glowEffectPlinChain(color: Color, radius: CGFloat = 10) -> some View {
        self
            .shadow(color: color.opacity(0.6), radius: radius, x: 0, y: 0)
            .shadow(color: color.opacity(0.3), radius: radius * 2, x: 0, y: 0)
    }
    
    func pulsatingEffectPlinChain(scale: CGFloat = 1.1, duration: Double = 1.0) -> some View {
        self
            .scaleEffect(scale)
            .animation(.easeInOut(duration: duration).repeatForever(autoreverses: true), value: scale)
    }
    
    func glassEffectPlinChain() -> some View {
        self
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(.ultraThinMaterial)
                    )
            )
    }
}

extension Color {
    static let gameBackgroundPlinChain = Color.black.opacity(0.8)
    static let glassEffectPlinChain = Color.white.opacity(0.15)
    static let textPrimaryPlinChain = Color.white
    static let textSecondaryPlinChain = Color.white.opacity(0.7)
    static let accentPlinChain = Color.cyan
    
    func ballGradientPlinChain() -> LinearGradient {
        LinearGradient(
            gradient: Gradient(colors: [
                self.opacity(0.9),
                self,
                self.opacity(0.7)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

extension Animation {
    static let gameBouncePlinChain = Animation.spring(response: 0.6, dampingFraction: 0.8, blendDuration: 0)
    static let gameEaseInOutPlinChain = Animation.easeInOut(duration: 0.3)
    static let gameSlowPlinChain = Animation.easeInOut(duration: 1.0)
}

struct HapticFeedbackPlinChain {
    static func lightImpact() {
        let impact = UIImpactFeedbackGenerator(style: .light)
        impact.impactOccurred()
    }
    
    static func mediumImpact() {
        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.impactOccurred()
    }
    
    static func heavyImpact() {
        let impact = UIImpactFeedbackGenerator(style: .heavy)
        impact.impactOccurred()
    }
    
    static func success() {
        let feedback = UINotificationFeedbackGenerator()
        feedback.notificationOccurred(.success)
    }
    
    static func error() {
        let feedback = UINotificationFeedbackGenerator()
        feedback.notificationOccurred(.error)
    }
}

struct PrimaryButtonStylePlinChain: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 25)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.gameEaseInOutPlinChain, value: configuration.isPressed)
    }
}

struct SecondaryButtonStylePlinChain: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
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
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.gameEaseInOutPlinChain, value: configuration.isPressed)
    }
}

struct IconButtonStylePlinChain: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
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
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.gameEaseInOutPlinChain, value: configuration.isPressed)
    }
}

struct StarShapePlinChain: Shape {
    let points: Int
    let innerRadius: Double
    let outerRadius: Double
    
    func path(in rect: CGRect) -> Path {
        guard points >= 2 else { return Path() }
        
        let center = CGPoint(x: rect.width / 2, y: rect.height / 2)
        var path = Path()
        let angle = .pi / Double(points)
        
        let firstPoint = CGPoint(
            x: center.x + CGFloat(cos(-.pi / 2) * outerRadius),
            y: center.y + CGFloat(sin(-.pi / 2) * outerRadius)
        )
        path.move(to: firstPoint)
        
        for point in 1..<points * 2 {
            let radius = point % 2 == 0 ? outerRadius : innerRadius
            let theta = -.pi / 2 + angle * Double(point)
            
            let pointOnCircle = CGPoint(
                x: center.x + CGFloat(cos(theta) * radius),
                y: center.y + CGFloat(sin(theta) * radius)
            )
            
            path.addLine(to: pointOnCircle)
        }
        
        path.closeSubpath()
        return path
    }
}

struct ParticlePlinChain: Identifiable {
    let id = UUID()
    var position: CGPoint
    var velocity: CGVector
    var color: Color
    var size: CGFloat
    var opacity: Double
    var life: Double
}

class ParticleSystemPlinChain: ObservableObject {
    @Published var particles: [ParticlePlinChain] = []
    private var timer: Timer?
    
    func startSystem() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0/60.0, repeats: true) { _ in
            self.updateParticles()
        }
    }
    
    func stopSystem() {
        timer?.invalidate()
        timer = nil
    }
    
    func addParticles(at position: CGPoint, count: Int = 10, colors: [Color] = [.white]) {
        for _ in 0..<count {
            let particle = ParticlePlinChain(
                position: position,
                velocity: CGVector(
                    dx: CGFloat.random(in: -100...100),
                    dy: CGFloat.random(in: -100...100)
                ),
                color: colors.randomElement() ?? .white,
                size: CGFloat.random(in: 2...6),
                opacity: 1.0,
                life: Double.random(in: 1.0...3.0)
            )
            particles.append(particle)
        }
    }
    
    private func updateParticles() {
        particles = particles.compactMap { particle in
            var updatedParticle = particle
            updatedParticle.position.x += particle.velocity.dx / 60.0
            updatedParticle.position.y += particle.velocity.dy / 60.0
            updatedParticle.life -= 1.0/60.0
            updatedParticle.opacity = max(0, particle.life / 3.0)
            
            return updatedParticle.life > 0 ? updatedParticle : nil
        }
    }
}

struct GameConstantsPlinChain {
    static let ballRadius: CGFloat = 15
    static let dotRadius: CGFloat = 4
    static let dotSpeed: CGFloat = 150
    static let minBallsPerRound = 3
    static let maxBallsPerRound = 12
    static let gameTickRate = 1.0/60.0
    static let ballBounceMargin: CGFloat = 100
    static let ballVelocityRange: ClosedRange<CGFloat> = -100...100
}
