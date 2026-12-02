import SwiftUI

private enum Velvet {
    static let bg = Color(red: 0.075, green: 0.035, blue: 0.09)
    static let panel = Color(red: 0.15, green: 0.075, blue: 0.16)
    static let rose = Color(red: 0.91, green: 0.39, blue: 0.57)
    static let gold = Color(red: 0.94, green: 0.76, blue: 0.43)
    static let cream = Color(red: 0.98, green: 0.92, blue: 0.85)
}

private enum Game: String, Identifiable, Hashable {
    case die = "The Golden Die", cards = "Naughty Cards"
    var id: String { rawValue }
}

struct ContentView: View {
    @State private var game: Game?

    var body: some View {
        NavigationStack {
            ZStack {
                Velvet.bg.ignoresSafeArea()
                Circle().fill(Velvet.rose.opacity(0.14)).frame(width: 260).blur(radius: 85).offset(x: 150, y: -360)
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 25) {
                        HStack(spacing: 11) {
                            Image(systemName: "heart.fill")
                                .font(.system(size: 18))
                                .foregroundStyle(Velvet.bg)
                                .frame(width: 42, height: 42)
                                .background(Velvet.gold, in: RoundedRectangle(cornerRadius: 14))
                            VStack(alignment: .leading, spacing: 2) {
                                Text("VELVET HOURS").font(.system(size: 13, weight: .heavy, design: .rounded)).tracking(2)
                                Text("A little closer, one moment at a time").font(.system(size: 10)).foregroundStyle(Velvet.cream.opacity(0.55))
                            }
                            Spacer()
                            Image(systemName: "sparkles").foregroundStyle(Velvet.gold)
                        }
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Make tonight\nfeel like yours.")
                                .font(.system(size: 38, weight: .bold, design: .serif))
                                .foregroundStyle(Velvet.cream)
                            Text("A private little world for two. Pick a game, take turns, and follow the moment.")
                                .font(.system(size: 15)).lineSpacing(4)
                                .foregroundStyle(Velvet.cream.opacity(0.68))
                        }
                        ZStack(alignment: .bottomLeading) {
                            RoundedRectangle(cornerRadius: 25)
                                .fill(LinearGradient(colors: [Color(red: 0.39, green: 0.12, blue: 0.27), Velvet.panel], startPoint: .topLeading, endPoint: .bottomTrailing))
                            Image(systemName: "moon.stars.fill")
                                .font(.system(size: 92, weight: .ultraLight))
                                .foregroundStyle(Velvet.gold.opacity(0.85))
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                                .padding(22)
                            VStack(alignment: .leading, spacing: 9) {
                                Text("YOUR EVENING, REIMAGINED").font(.system(size: 10, weight: .bold)).tracking(2).foregroundStyle(Velvet.gold)
                                Text("Less scrolling.\nMore sparks.").font(.system(size: 25, weight: .bold, design: .serif))
                                Text("Take turns. Keep it kind. Skip anything that doesn’t feel right.")
                                    .font(.system(size: 12)).foregroundStyle(Velvet.cream.opacity(0.7))
                            }
                            .foregroundStyle(Velvet.cream)
                            .padding(22)
                        }
                        .frame(height: 215)
                        VStack(alignment: .leading, spacing: 13) {
                            Text("CHOOSE YOUR GAME").font(.system(size: 11, weight: .bold)).tracking(2.3).foregroundStyle(Velvet.gold)
                            gameButton(.die, icon: "die.face.5", tint: Velvet.gold, subtitle: "Roll for a little spark of connection.")
                            gameButton(.cards, icon: "suit.heart.fill", tint: Velvet.rose, subtitle: "Truth, dare, stare, and playful moments.")
                        }
                        HStack(spacing: 7) {
                            Image(systemName: "hand.raised.fill")
                            Text("Every prompt is an invitation. Either person can pass.")
                        }
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(Velvet.cream.opacity(0.5))
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal, 22)
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(item: $game) { GameView(game: $0) }
        }
        .tint(Velvet.gold)
    }

    private func gameButton(_ item: Game, icon: String, tint: Color, subtitle: String) -> some View {
        Button { game = item } label: {
            HStack(spacing: 14) {
                Image(systemName: icon).font(.system(size: 21)).foregroundStyle(tint)
                    .frame(width: 50, height: 50).background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 15))
                VStack(alignment: .leading, spacing: 5) {
                    Text(item.rawValue).font(.system(size: 16, weight: .semibold, design: .rounded)).foregroundStyle(Velvet.cream)
                    Text(subtitle).font(.system(size: 12)).foregroundStyle(Velvet.cream.opacity(0.58)).multilineTextAlignment(.leading)
                }
                Spacer(minLength: 2)
                Image(systemName: "arrow.up.right").font(.system(size: 12, weight: .bold)).foregroundStyle(tint)
            }
            .padding(15)
            .background(Velvet.panel, in: RoundedRectangle(cornerRadius: 20))
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.07), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

private struct Prompt: Identifiable {
    let id = UUID()
    let kind: String
    let text: String
}

private let dicePrompts = [
    "Hold a comfortable gaze for ten seconds. First smile wins.",
    "Give your partner a warm hug, if they’re up for one.",
    "Share a small moment with them that still makes you smile.",
    "Pick a song that feels like the two of you and listen together.",
    "Name one little thing your partner does that brightens your day.",
    "Offer a gentle affectionate gesture. Ask first if you’re unsure."
].map { Prompt(kind: "YOUR MOMENT", text: $0) }

private let cardDeck: [Prompt] = {
    let truth = [
        "What was your first impression of me?",
        "What tiny thing makes you feel especially cared for?",
        "Which song reminds you of us?",
        "What date would you love for us to plan?",
        "What do you admire about how I treat people?",
        "What kind of compliment do you remember longest?",
        "What silly thing do you hope we always do together?",
        "When do you feel most understood by me?",
        "What would our perfect slow morning look like?",
        "What new thing would you like us to try as a team?",
        "What memory of us would you happily relive?",
        "What does a thoughtful surprise look like to you?",
        "What would you like more of in our time together?",
        "Which of my habits makes you smile?",
        "What place would you like to explore with me?",
        "What helps you feel safe enough to be yourself?"
    ]
    let dare = [
        "Give your partner a sincere three-part compliment.",
        "Pick a song and invite your partner to dance for one minute.",
        "Make up a two-line poem about your partner.",
        "Each name one thing you are grateful for.",
        "Recreate the way you first greeted each other.",
        "Choose a cozy pose and take three slow breaths together.",
        "Share a favorite memory, if your partner is comfortable.",
        "Let your partner choose the next song.",
        "Do your best impression of your partner’s happy dance.",
        "Plan a tiny at-home date in 30 seconds.",
        "Draw a heart in the air and let your partner guess it.",
        "Say one kind thing you have never said out loud before.",
        "Offer a hug, hand squeeze, or wave; your partner chooses.",
        "Invent a secret handshake together.",
        "Make your partner laugh without touching them.",
        "Each take a bite of a shared snack at the same time."
    ]
    let stare = [
        "Look at each other gently for five seconds. Blink, smile, or pass.",
        "Hold a comfortable gaze while you count three slow breaths.",
        "Try not to smile at each other for ten seconds.",
        "Look at each other, then say the first kind word that comes to mind.",
        "Share a quiet moment. The first to laugh picks the next card.",
        "Each name a color you love while holding a gentle gaze.",
        "Remember a moment you felt proud of your partner.",
        "Look away and back with your best dramatic movie expression.",
        "Hold hands only if you both want to, and share a quiet five-count.",
        "Share a silent smile. No pressure to hold the gaze.",
        "Say one word each for how tonight feels.",
        "Name one detail about your partner that you appreciate.",
        "Take one slow breath together, looking wherever feels comfortable.",
        "Try a playful eyebrow-raise contest. First laugh wins.",
        "Choose a gentle gaze, a goofy face, or pass.",
        "Look at your partner and tell them one thing you admire."
    ]
    return truth.map { Prompt(kind: "TRUTH", text: $0) }
        + dare.map { Prompt(kind: "DARE", text: $0) }
        + stare.map { Prompt(kind: "STARE", text: $0) }
}()

private struct GameView: View {
    @Environment(\.dismiss) private var dismiss
    let game: Game
    @State private var result: Prompt?
    @State private var category = "TRUTH"
    @State private var used = Set<UUID>()
    @State private var turn = 1
    @State private var animating = false

    private var isCards: Bool { game == .cards }
    private var accent: Color {
        switch category { case "DARE": Velvet.rose; case "STARE": Color(red: 0.67, green: 0.61, blue: 0.94); default: Velvet.gold }
    }
    private var remaining: [Prompt] {
        cardDeck.filter { $0.kind == category && !used.contains($0.id) }
    }

    var body: some View {
        ZStack {
            Velvet.bg.ignoresSafeArea()
            VStack(spacing: 20) {
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left").font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(Velvet.cream).frame(width: 42, height: 42)
                            .background(.white.opacity(0.07), in: Circle())
                    }.buttonStyle(.plain)
                    Spacer()
                    Text(isCards ? "NAUGHTY CARDS" : "THE GOLDEN DIE")
                        .font(.system(size: 10, weight: .bold)).tracking(2).foregroundStyle(Velvet.gold)
                    Spacer()
                    Image(systemName: "sparkles").foregroundStyle(Velvet.gold).frame(width: 42, height: 42)
                }
                if isCards {
                    VStack(spacing: 6) {
                        Text("A little playful. Always your choice.")
                            .font(.system(size: 15, weight: .medium, design: .serif)).foregroundStyle(Velvet.cream)
                        Text("TURN \(turn)  •  \(remaining.count) LEFT")
                            .font(.system(size: 10, weight: .bold)).tracking(1.5).foregroundStyle(Velvet.cream.opacity(0.48))
                    }
                    HStack(spacing: 8) {
                        ForEach(["TRUTH", "DARE", "STARE"], id: \.self) { kind in
                            Button {
                                category = kind
                                result = nil
                            } label: {
                                Text(kind).font(.system(size: 10, weight: .bold)).tracking(0.7)
                                    .foregroundStyle(category == kind ? Velvet.bg : Velvet.cream.opacity(0.7))
                                    .frame(maxWidth: .infinity).padding(.vertical, 12)
                                    .background(category == kind ? categoryColor(kind) : .white.opacity(0.07), in: Capsule())
                            }.buttonStyle(.plain)
                        }
                    }
                } else {
                    Text("Turn \(turn) • Take it in turns")
                        .font(.system(size: 13, weight: .medium)).foregroundStyle(Velvet.cream.opacity(0.6))
                }

                if !isCards {
                    ZStack {
                        RoundedRectangle(cornerRadius: 32)
                            .fill(LinearGradient(colors: [Velvet.gold, Color(red: 0.72, green: 0.43, blue: 0.22)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 185, height: 185)
                            .shadow(color: Velvet.gold.opacity(0.2), radius: 28, y: 10)
                        Image(systemName: result == nil ? "sparkles" : "heart.fill")
                            .font(.system(size: 62, weight: .light)).foregroundStyle(Velvet.bg.opacity(0.82))
                            .rotationEffect(.degrees(animating ? 360 : 0))
                            .animation(.spring(duration: 0.6), value: animating)
                    }
                    .padding(.vertical, 6)
                }

                if let result {
                    VStack(spacing: 12) {
                        Text(result.kind).font(.system(size: 10, weight: .bold)).tracking(2).foregroundStyle(isCards ? categoryColor(result.kind) : Velvet.gold)
                        Text(result.text).font(.system(size: 23, weight: .semibold, design: .serif))
                            .lineSpacing(5).multilineTextAlignment(.center).foregroundStyle(Velvet.cream)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(24)
                    .background(Velvet.panel, in: RoundedRectangle(cornerRadius: 28))
                    .overlay(RoundedRectangle(cornerRadius: 28).stroke((isCards ? categoryColor(result.kind) : Velvet.gold).opacity(0.25), lineWidth: 1))
                    .transition(.scale(scale: 0.92).combined(with: .opacity))
                } else {
                    Spacer()
                    Text(isCards ? "Choose Truth, Dare, or Stare, then shuffle to begin." : "Roll the die to reveal your moment.")
                        .font(.system(size: 15, weight: .medium, design: .serif))
                        .multilineTextAlignment(.center).foregroundStyle(Velvet.cream.opacity(0.72))
                        .padding(.horizontal, 20)
                    Spacer()
                }

                Spacer(minLength: 0)
                HStack(spacing: 10) {
                    if isCards && result != nil {
                        Button("PASS") { result = nil; turn += 1 }
                            .font(.system(size: 11, weight: .bold)).tracking(1)
                            .foregroundStyle(Velvet.cream).padding(.horizontal, 20).padding(.vertical, 16)
                            .background(.white.opacity(0.08), in: Capsule())
                    }
                    Button(action: next) {
                        HStack(spacing: 9) {
                            Image(systemName: isCards ? "shuffle" : "die.face.5")
                            Text(buttonTitle).tracking(1.1)
                        }
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(Velvet.bg).frame(maxWidth: .infinity).padding(.vertical, 17)
                        .background(accent, in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .disabled(animating)
                    .opacity(1)
                }
                if isCards {
                    Text("Pass, pause, or stop whenever you like.")
                        .font(.system(size: 11, weight: .medium)).foregroundStyle(Velvet.cream.opacity(0.45))
                }
            }
            .padding(.horizontal, 22).padding(.top, 12).padding(.bottom, 14)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var buttonTitle: String {
        if isCards { return remaining.isEmpty ? "RESHUFFLE DECK" : (result == nil ? "DRAW A CARD" : "NEXT CARD") }
        return result == nil ? "ROLL THE DIE" : "ROLL AGAIN"
    }

    private func next() {
        guard !animating else { return }
        animating = true
        if isCards && remaining.isEmpty {
            used.subtract(cardDeck.filter { $0.kind == category }.map(\.id))
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + (isCards ? 0.28 : 0.5)) {
            if isCards {
                if let pick = remaining.randomElement() {
                    withAnimation(.spring(duration: 0.35)) { result = pick; used.insert(pick.id); turn += 1 }
                }
            } else {
                var pick = dicePrompts.randomElement()
                if dicePrompts.count > 1 && pick?.id == result?.id { pick = dicePrompts.first { $0.id != result?.id } }
                withAnimation(.spring(duration: 0.35)) { result = pick; turn += 1 }
            }
            animating = false
        }
    }

    private func categoryColor(_ kind: String) -> Color {
        switch kind { case "DARE": Velvet.rose; case "STARE": Color(red: 0.67, green: 0.61, blue: 0.94); default: Velvet.gold }
    }
}
