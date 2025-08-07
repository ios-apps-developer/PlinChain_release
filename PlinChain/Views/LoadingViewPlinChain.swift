import SwiftUI

struct LoadingViewPlinChain: View {
    @State private var rotationAnglePlinChain: Double = 0
    @State private var ballAnimationsPlinChain: [BallAnimationPlinChain] = []
    @State private var showProgressPlinChain = false
    
    let ballColorsPlinChain: [Color] = [.red, .blue, .green, .yellow, .purple, .orange]
    
    var body: some View {
        ZStack {
            
            ForEach(ballAnimationsPlinChain) { ball in
                Circle()
                    .fill(ball.color.opacity(0.3))
                    .frame(width: ball.size, height: ball.size)
                    .position(ball.position)
                    .animation(.easeInOut(duration: ball.duration).repeatForever(autoreverses: true), value: ball.position)
            }
            
            VStack(spacing: 50) {
                Spacer()
                
                VStack(spacing: 10) {
                    Text("PLIN")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                    
                    Text("CHAIN")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                }
                .scaleEffect(showProgressPlinChain ? 1.0 : 0.8)
                .animation(.easeInOut(duration: 1.0), value: showProgressPlinChain)
                
                ZStack {
                    Circle()
                        .fill(
                            AngularGradient(
                                gradient: Gradient(colors: ballColorsPlinChain),
                                center: .center,
                                startAngle: .degrees(0),
                                endAngle: .degrees(360)
                            )
                        )
                        .frame(width: 60, height: 60)
                        .rotationEffect(.degrees(rotationAnglePlinChain))
                        .animation(.linear(duration: 2.0).repeatForever(autoreverses: false), value: rotationAnglePlinChain)
                        .shadow(color: .white.opacity(0.5), radius: 10)
                    
                    Circle()
                        .fill(Color.white.opacity(0.9))
                        .frame(width: 40, height: 40)
                        .shadow(color: .black.opacity(0.3), radius: 2)
                }
                .opacity(showProgressPlinChain ? 1.0 : 0.0)
                .scaleEffect(showProgressPlinChain ? 1.0 : 0.5)
                .animation(.easeInOut(duration: 0.8).delay(0.5), value: showProgressPlinChain)
                
                Text("Loading...")
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.white)
                    .opacity(0.8)
                    .shadow(color: .black.opacity(0.8), radius: 2, x: 1, y: 1)
                    .opacity(showProgressPlinChain ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.5).delay(1.0), value: showProgressPlinChain)
                
                Spacer()
            }
        }
        .onAppear {
            setupBackgroundAnimationsPlinChain()
            startAnimationsPlinChain()
        }
    }
    
    private func setupBackgroundAnimationsPlinChain() {
        let screenBounds = UIScreen.main.bounds
        ballAnimationsPlinChain = []
        
        for i in 0..<8 {
            let delay = Double(i) * 0.3
            let ball = BallAnimationPlinChain(
                id: UUID(),
                position: CGPoint(
                    x: CGFloat.random(in: 30...screenBounds.width - 30),
                    y: CGFloat.random(in: 100...screenBounds.height - 100)
                ),
                color: ballColorsPlinChain.randomElement() ?? .red,
                size: CGFloat.random(in: 20...40),
                duration: Double.random(in: 2.0...4.0)
            )
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                ballAnimationsPlinChain.append(ball)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    if let index = ballAnimationsPlinChain.firstIndex(where: { $0.id == ball.id }) {
                        ballAnimationsPlinChain[index].position.y += CGFloat.random(in: -50...50)
                    }
                }
            }
        }
    }
    
    private func startAnimationsPlinChain() {
        withAnimation(.linear(duration: 2.0).repeatForever(autoreverses: false)) {
            rotationAnglePlinChain = 360
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            showProgressPlinChain = true
        }
    }
}

struct BallAnimationPlinChain: Identifiable {
    let id: UUID
    var position: CGPoint
    let color: Color
    let size: CGFloat
    let duration: Double
}

#Preview {
    LoadingViewPlinChain()
}
