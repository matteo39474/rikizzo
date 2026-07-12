import SwiftUI

struct Boiler: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
}

struct GameView: View {
    // Posizione orizzontale dell'omino (0...1 dello schermo)
    @State private var playerX: CGFloat = 0.5
    @State private var boilers: [Boiler] = []
    @State private var score = 0
    @State private var gameOver = false
    @State private var speed: CGFloat = 4
    @State private var spawnTick = 0

    let timer = Timer.publish(every: 1.0/60.0, on: .main, in: .common).autoconnect()

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let playerSize: CGFloat = 46
            let boilerW: CGFloat = 40
            let boilerH: CGFloat = 56
            let playerY = h - 90

            ZStack {
                LinearGradient(colors: [Color(red:0.05,green:0.06,blue:0.10),
                                        Color(red:0.10,green:0.11,blue:0.16)],
                               startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()

                // Boiler che scendono
                ForEach(boilers) { b in
                    BoilerView()
                        .frame(width: boilerW, height: boilerH)
                        .position(x: b.x * w, y: b.y)
                }

                // Omino
                PlayerView()
                    .frame(width: playerSize, height: playerSize)
                    .position(x: playerX * w, y: playerY)

                // Punteggio
                VStack {
                    HStack {
                        Text("Boiler schivati: \(score)")
                            .font(.headline).foregroundColor(.white)
                            .padding(10)
                        Spacer()
                    }
                    Spacer()
                }

                if gameOver {
                    VStack(spacing: 16) {
                        Text("BONK! 🔥").font(.system(size: 40, weight: .bold))
                            .foregroundColor(.white)
                        Text("Hai schivato \(score) boiler")
                            .foregroundColor(.white.opacity(0.8))
                        Button("Riprova") { restart() }
                            .font(.title3.bold())
                            .padding(.horizontal, 24).padding(.vertical, 12)
                            .background(Color.orange).foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(30)
                    .background(.black.opacity(0.6))
                    .cornerRadius(20)
                }
            }
            // Trascina l'omino a sinistra/destra
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { v in
                        guard !gameOver else { return }
                        playerX = min(max(v.location.x / w, 0.06), 0.94)
                    }
            )
            .onReceive(timer) { _ in
                guard !gameOver else { return }
                tick(w: w, h: h,
                     playerY: playerY, playerSize: playerSize,
                     boilerW: boilerW, boilerH: boilerH)
            }
        }
    }

    func tick(w: CGFloat, h: CGFloat, playerY: CGFloat, playerSize: CGFloat,
              boilerW: CGFloat, boilerH: CGFloat) {
        // muovi i boiler
        for i in boilers.indices { boilers[i].y += speed }

        // rimuovi quelli usciti + conta punto
        let before = boilers.count
        boilers.removeAll { $0.y > h + boilerH }
        let removed = before - boilers.count
        if removed > 0 {
            score += removed
            speed = min(4 + CGFloat(score) * 0.15, 12) // accelera piano piano
        }

        // spawn
        spawnTick += 1
        if spawnTick >= max(28 - score/3, 12) {
            spawnTick = 0
            boilers.append(Boiler(x: CGFloat.random(in: 0.08...0.92), y: -boilerH))
        }

        // collisione (bounding box semplice)
        let px = playerX * w
        for b in boilers {
            let bx = b.x * w
            if abs(bx - px) < (boilerW + playerSize) * 0.35 &&
               abs(b.y - playerY) < (boilerH + playerSize) * 0.40 {
                gameOver = true
            }
        }
    }

    func restart() {
        boilers = []; score = 0; speed = 4; spawnTick = 0
        playerX = 0.5; gameOver = false
    }
}

// Omino stilizzato
struct PlayerView: View {
    var body: some View {
        VStack(spacing: 0) {
            Circle().fill(Color(red:0.98,green:0.85,blue:0.6))
                .frame(width: 18, height: 18)
            RoundedRectangle(cornerRadius: 6)
                .fill(Color(red:0.2,green:0.6,blue:0.95))
                .frame(width: 22, height: 24)
        }
    }
}

// Boiler stilizzato (scaldabagno)
struct BoilerView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(LinearGradient(colors: [.white, Color(white:0.75)],
                                     startPoint: .leading, endPoint: .trailing))
            VStack(spacing: 4) {
                Circle().fill(.red).frame(width: 8, height: 8)
                Rectangle().fill(Color(white:0.4)).frame(width: 20, height: 3)
            }
        }
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(.gray, lineWidth: 1))
    }
}

#Preview { GameView() }
