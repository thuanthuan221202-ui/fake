import SwiftUI
import Combine

@main struct PetOffline: App {
    var body: some Scene { WindowGroup { Arena() } }
}

struct Stats: View {
    let f:Fighter
    func bar(_ v:Int,_ maxV:Int,_ tint:Color,_ h:CGFloat) -> some View {
        GeometryReader { g in
            ZStack {
                Color.black.opacity(0.55)
                Rectangle().fill(tint.gradient).frame(width:g.size.width * CGFloat(v)/CGFloat(maxV))
                    .frame(maxWidth:.infinity,alignment:.leading)
                Text("\(v)/\(maxV)").font(.system(size:h*0.84,weight:.heavy,design:.rounded)).shadow(radius:1)
            }.clipShape(Capsule()).overlay(Capsule().stroke(.white.opacity(0.7)))
        }.frame(height:h)
    }
    var body: some View {
        VStack(spacing:2) {
            bar(f.hp,f.maxHP,.green,17)
            bar(f.mana,9893,.blue,11)
            bar(f.charge,250,.orange,10)
            if f.armor > 0 { Label("\(f.armor)",systemImage:"shield.fill").font(.caption.bold()).background(.blue) }
        }
    }
}

struct Arena: View {
    @AppStorage("heroV2") var pet = 1678
    @AppStorage("wins") var wins = 0
    @State private var board = Board()
    @State private var hero = Fighter(maxHP:3352404,hp:2175380,mana:275,charge:250)
    @State private var boss = Fighter(maxHP:57301437,hp:37561798,mana:705)
    @State private var enemy = false
    @State private var locked = false
    @State private var selected:Int?
    @State private var hidden = Set<Int>()
    @State private var time = 14
    @State private var effect = false
    @State private var hit = false
    @State private var summary = ""
    @State private var number = ""
    @State private var browsing = false
    @AppStorage("bg") var bg = ""
    @AppStorage("heroArt") var heroArt = ""
    @AppStorage("bossArt") var bossArt = ""
    @AppStorage("music") var music = ""
    @AppStorage("card") var card = 4
    @State private var picker = false
    @State private var query = ""
    @State private var boost = 0
    @State private var toast = "LƯỢT CỦA BẠN"
    @Environment(\.scenePhase) private var phase
    let clock = Timer.publish(every:1,on:.main,in:.common).autoconnect()
    var over:Bool { boss.hp == 0 || hero.hp == 0 }
    var available:Bool { !locked && !enemy && !over && !picker }
    let hue = Color(red:0.04,green:0.15,blue:0.34)
    func art(_ id:Int) -> String { "pet\(artIDs.contains(id) ? id : artIDs[0])" }

    var body:some View {
        GeometryReader { g in
            let w = g.size.width
            let h = g.size.height
            let side = min(h*0.82,w*0.435)
            let wing = (w-side)/2
            ZStack {
                Color.blue.ignoresSafeArea()
                Vault.shared.chosen(bg,fallback:"arena").resizable().ignoresSafeArea()
                ForEach([false,true],id:\.self) { right in
                    fighter(right,wing,h).position(x:right ? w-wing/2 : wing/2,y:h/2)
                }
                if !effect && !over {
                    grid(side).position(x:w/2,y:side/2+3)
                    Text("\(time)").font(.system(size:h*0.08,weight:.black,design:.rounded))
                        .foregroundColor(enemy ? .pink : .cyan).padding(5).background(hue.opacity(0.85),in:Circle())
                        .position(x:enemy ? w-wing+20 : wing-20,y:h*0.21)
                    cards(h*0.145).position(x:w/2,y:h*0.92)
                    if !toast.isEmpty {
                        Text(toast).bold().padding(6).background(hue.opacity(0.86),in:Capsule())
                            .position(x:w/2,y:h*0.37).allowsHitTesting(false)
                    }
                }
                if effect {
                    FrameStrip(card:enemy ? 9 : card)
                        .scaleEffect(x:enemy ? -1:1,y:1).frame(width:w*0.85,height:h*0.9)

                    Text(summary).font(.title2.bold()).padding(9).background(hue,in:Capsule())
                        .position(x:w/2,y:h*0.25)
                    Circle().fill(RadialGradient(colors:[.white,.cyan,.blue.opacity(0)],center:.center,startRadius:2,endRadius:h*0.14))
                        .frame(width:h*0.3,height:h*0.3)
                        .position(x: (enemy != hit) ? w-wing/2 : wing/2,y:h*0.54)
                        .animation(.easeIn(duration:0.38),value:hit)
                    if hit {
                        Text(number).font(.system(size:h*0.067,weight:.black)).foregroundColor(.red)
                            .shadow(color:.white,radius:2).position(x:enemy ? wing/2 : w-wing/2,y:h*0.34)
                    }
                }
                if over && !locked {
                    VStack {
                        Text(hero.hp == 0 ? "THẤT BẠI" : "CHIẾN THẮNG").font(.title.bold())
                        Text("Đã thắng \(wins) trận")
                        Button("Đấu lại") { reset() }.buttonStyle(.borderedProminent)
                    }.padding(22).background(hue,in:RoundedRectangle(cornerRadius:18))
                }
            }.frame(width:w,height:h)
        }
        .foregroundColor(.white)
        .overlay(alignment:.topLeading) {
            Button("Thư viện") { browsing = true }
                .font(.caption.bold()).padding(6).background(hue,in:Capsule()).padding(.top,67)
                .disabled(locked)
        }
        .onAppear { if !UserDefaults.standard.bool(forKey:"quiet") { Vault.shared.loop(music) } }
        .fullScreenCover(isPresented:$browsing) { Library { browsing=false } }
        .sheet(isPresented:$picker) { collection }
        .onReceive(clock) { _ in
            guard !locked && !over && !picker && !browsing && phase == .active else { return }
            toast = ""
            time -= 1
            if (enemy && time <= 12) || time <= 0 {
                if let p = board.best() { play(p[0],p[1]) }
                else { board = Board() }
            }
        }
    }

    func fighter(_ right:Bool,_ w:CGFloat,_ h:CGFloat) -> some View {
        let id = right ? 3065 : pet
        return ZStack {
            Circle().stroke(right ? Color.purple : .cyan,lineWidth:3).shadow(color:.white,radius:4)
                .frame(width:w*0.95).offset(y:h*0.06)
            Vault.shared.chosen(right ? bossArt : heroArt,fallback:art(id)).resizable().scaledToFit().frame(width:w*0.97,height:h*0.68)
                .scaleEffect(x:right ? -1:1,y:1)
                .offset(x:hit && enemy != right ? (right ? 9:-9) : 0,y:h*0.06)
                .animation(.spring(),value:hit)
            VStack {
                Stats(f:right ? boss : hero)
                Spacer()
                Button {
                    if !right && available { picker = true }
                } label: {
                    Text(right ? "BOSS • #3065" : "Đổi Pet • #\(pet)")
                        .bold().padding(6).frame(maxWidth:.infinity)
                        .background(hue.opacity(0.9),in:Capsule()).overlay(Capsule().stroke(.cyan))
                }.disabled(right || !available)
            }.padding(4)
        }.frame(width:w,height:h)
    }

    func grid(_ size:CGFloat) -> some View {
        let unit = size/8
        return ZStack {
            RoundedRectangle(cornerRadius:10).fill(hue.opacity(0.8))
            ForEach(0..<64,id:\.self) { i in
                let tile = board.cells[i]
                Image("tile\(tile%10)").resizable().frame(width:unit,height:unit)
                    .overlay(alignment:.bottomTrailing) {
                        if tile >= 20 {
                            Text("×\(tile/10)").font(.system(size:unit*0.32,weight:.black))
                                .padding(.horizontal,2).background(Color.black.opacity(0.62),in:Capsule())
                        }
                    }
                    .overlay(RoundedRectangle(cornerRadius:6).stroke(selected == i ? Color.white : .clear,lineWidth:3))
                    .opacity(hidden.contains(i) ? 0:1)
                    .scaleEffect(hidden.contains(i) ? 0.2:1)
                    .animation(.easeOut(duration:0.15),value:hidden)
                    .position(x:(CGFloat(i%8)+0.5)*unit,y:(CGFloat(i/8)+0.5)*unit)
            }
        }.frame(width:size,height:size).contentShape(Rectangle())
        .gesture(DragGesture(minimumDistance:0).onEnded { v in
            guard available else { return }
            let col = min(7,max(0,Int(v.startLocation.x/unit)))
            let row = min(7,max(0,Int(v.startLocation.y/unit)))
            let i = row*8+col
            let dx = v.translation.width, dy = v.translation.height
            if max(abs(dx),abs(dy)) > unit*0.25 {
                play(i,i+(abs(dx)>abs(dy) ? (dx>0 ? 1:-1) : (dy>0 ? 8:-8)))
            } else if let a = selected { play(a,i) }
            else { selected = i; toast = "" }
        })
    }

    func cards(_ size:CGFloat) -> some View {
        HStack(spacing:3) {
            ForEach(0..<5,id:\.self) { i in
                Button {
                    if i == 0 { picker = true }
                    if i == 1 { hero.hp = hero.maxHP; toast = "Hồi đầy HP" }
                    if i == 2 { hero.mana = 9893; toast = "Đầy năng lượng" }
                    if i == 3 { hero.armor += 250000; toast = "+250.000 giáp" }
                    if i == 4 && hero.charge == 250 { boost = 3000000; hero.charge = 0; toast = "Cường hóa đòn kế" }
                } label: {
                    VStack(spacing:0) {
                        Image(i == 0 || i == 4 ? art(pet) : "tile\([0,5,2,3,0][i])").resizable().scaledToFit()
                        Text(["Pet","HP ∞","MP ∞","Giáp ∞","Kỹ năng"][i]).font(.system(size:size*0.21,weight:.bold))
                    }.frame(width:size*0.93,height:size).background(hue,in:RoundedRectangle(cornerRadius:5))
                    .overlay(RoundedRectangle(cornerRadius:5).stroke(.yellow))
                }.disabled(!available || (i == 4 && hero.charge < 250))
            }
        }
    }
    var collection:some View {
        NavigationStack {
            ScrollView {
                Text("Vàng ∞  •  Kim cương ∞  •  81 hình Pet").bold()
                LazyVGrid(columns:[GridItem(.adaptive(minimum:90))]) {
                    ForEach((artIDs+catalog.filter { !artIDs.contains($0) }).filter { query.isEmpty || String($0).contains(query) },id:\.self) { id in
                        Button {
                            pet = id
                            heroArt = ""
                            picker = false
                        } label: {
                            VStack {
                                Image(art(id)).resizable().scaledToFit().frame(height:76)
                                Text("#\(id)").bold()
                                if !artIDs.contains(id) { Text("Ảnh tạm").font(.caption) }
                            }.padding(5).frame(maxWidth:.infinity).background(hue,in:RoundedRectangle(cornerRadius:10))
                        }
                    }
                }.padding()
            }.navigationTitle("Chọn Pet").navigationBarTitleDisplayMode(.inline)
                .searchable(text:$query,prompt:"Tìm mã Pet")
                .toolbar { Button("Đóng") { picker = false } }
        }.preferredColorScheme(.dark)
    }
    func reset() {
        board = Board()
        boss = Fighter(maxHP:57301437,hp:37561798,mana:705)
        hero = Fighter(maxHP:3352404,hp:2175380,mana:275,charge:250)
        time = 14
        enemy = false
        boost = 0
        toast = "LƯỢT CỦA BẠN"
    }
    func play(_ a:Int,_ b:Int) {
        selected = nil
        guard board.valid(a,b) else { Vault.shared.fx("swap_bad"); toast = "Chưa ghép được 3 ô"; return }
        locked = true
        Vault.shared.fx("swap")
        toast = ""
        board.cells.swapAt(a,b)
        Task { @MainActor in
            var sums = [Int](repeating:0,count:6)
            try? await Task.sleep(nanoseconds:190_000_000)
            while !board.hits().isEmpty {
                let group = board.hits()
                for i in group {
                    let v = board.cells[i]
                    sums[v%10] += v/10
                }
                hidden = group
                Vault.shared.fx("combo")
                try? await Task.sleep(nanoseconds:240_000_000)
                board.clear(group)
                hidden = []
                try? await Task.sleep(nanoseconds:280_000_000)
            }
            if board.best() == nil { board = Board() }
            let labels = ["Hút","Kiếm","Sét","Giáp","Lửa","Máu"]
            summary = sums.indices.filter { sums[$0]>0 }.map { "\(labels[$0]) ×\(sums[$0])" }.joined(separator:"  ")
            effect = true
            try? await Task.sleep(nanoseconds:420_000_000)
            hit = true
            try? await Task.sleep(nanoseconds:380_000_000)
            let damage:Int
            if enemy {
                let raw = boss.attack(sums,bonus:0)
                damage = hero.receive(raw/3)
            } else {
                let raw = hero.attack(sums,bonus:boost + (pet%7)*12000)
                damage = boss.receive(raw)
                boost = 0
                if boss.hp == 0 { wins += 1 }
            }
            Vault.shared.fx("hit_heavy")
            number = "−" + damage.formatted()
            try? await Task.sleep(nanoseconds:1_400_000_000)
            number = ""
            effect = false
            hit = false
            if over { Vault.shared.fx(hero.hp == 0 ? "defeat":"victory") }
            enemy.toggle()
            time = 14
            toast = enemy ? "LƯỢT CỦA BOSS" : "LƯỢT CỦA BẠN"
            locked = false
        }
    }
}
