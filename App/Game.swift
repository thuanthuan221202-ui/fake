import SwiftUI

@main struct PetOffline: App {
    var body: some Scene { WindowGroup { Arena() } }
}

struct Arena: View {
    @AppStorage("pet") var pet = catalog[0]
    @AppStorage("wins") var wins = 0
    @State private var board = Board()
    @State private var hp = 120
    @State private var moves = 12
    @State private var selected: Int?
    @State private var guide = [Int]()
    @State private var picker = false
    @State private var query = ""
    @State private var message = "Chạm hai ô cạnh nhau để ghép ít nhất 3 ô."
    let icons = ["🐲","🦊","🐳","🦉","🐯","🐼","🐸","🦁"]
    let symbols = ["flame.fill","moon.fill","drop.fill","leaf.fill","star.fill"]
    let colors: [Color] = [.orange,.purple,.cyan,.mint,.yellow]
    var finished: Bool { hp == 0 || moves == 0 }
    var power: Int { 3 + pet % 3 }
    func tap(_ i: Int) {
        guide = []
        guard let a = selected else { selected = i; return }
        selected = nil
        if a == i { return }
        let count = board.move(a,i)
        guard count > 0 else { message = "Nước đi chưa hợp lệ. Thử lại nhé!"; return }
        moves -= 1
        hp = max(0, hp - count * power)
        message = "Ghép \(count) ô • Gây \(count * power) sát thương"
        if hp == 0 { wins += 1 }
    }
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                HStack {
                    Text("Đảo sao").font(.title.bold())
                    Spacer()
                    Text("🪙 ∞   💎 ∞").font(.title2.bold())
                }
                HStack {
                    Text("🐙").font(.system(size: 46))
                    VStack(alignment: .leading) {
                        Text("Bạch tuộc • \(hp)/120 HP").bold()
                        ProgressView(value: Double(hp), total: 120).tint(.pink)
                    }
                    Text("\(moves) lượt")
                }
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 5), count: 6), spacing: 5) {
                    ForEach(0..<36, id: \.self) { i in
                        let c = board.cells[i]
                        Button { tap(i) } label: {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(colors[c].opacity(0.19))
                                .aspectRatio(1, contentMode: .fit)
                                .overlay(Image(systemName: symbols[c]).font(.title2).foregroundColor(colors[c]))
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(selected == i || guide.contains(i) ? Color.white : Color.clear, lineWidth: 3))
                        }.disabled(finished)
                    }
                }
                Text(hp == 0 ? "Chiến thắng!" : moves == 0 ? "Hết lượt!" : message)
                    .font(.subheadline.bold())
                HStack {
                    Button("\(icons[pet % icons.count]) Pet #\(pet) • ×\(power)") { picker = true }
                    Spacer()
                    if finished {
                        Button("Trận mới") {
                            hp = 120
                            moves = 12
                            board = Board()
                            message = "Ghép 3 ô cùng loại để tấn công."
                        }
                    } else {
                        Button("Gợi ý") { selected = nil; guide = board.hint() ?? [] }
                    }
                }.buttonStyle(.borderedProminent).tint(.indigo)
                Text("Đã thắng \(wins) trận • Chơi ngoại tuyến").foregroundColor(.secondary)
            }.padding().frame(maxWidth: 500)
        }
        .frame(maxWidth: .infinity)
        .background(LinearGradient(colors: [Color(red: 0.12, green: 0.13, blue: 0.28), .black], startPoint: .top, endPoint: .bottom).ignoresSafeArea())
        .preferredColorScheme(.dark)
        .sheet(isPresented: $picker) {
            NavigationStack {
                List(catalog.filter { query.isEmpty || String($0).contains(query) }, id: \.self) { id in
                    Button {
                        pet = id
                        picker = false
                    } label: {
                        HStack {
                            Text("\(icons[id % icons.count])  Pet #\(id) • ×\(3 + id % 3)")
                            Spacer()
                            if pet == id { Image(systemName: "checkmark") }
                        }
                    }
                }
                .navigationTitle("Pet mô phỏng")
                .searchable(text: $query, prompt: "Tìm trong \(catalog.count) mã Pet")
            }
        }
    }
}
