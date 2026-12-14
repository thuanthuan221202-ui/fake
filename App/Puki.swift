import SwiftUI

@main struct PukiOffline:App {
    var body:some Scene { WindowGroup { Offline().ignoresSafeArea().statusBarHidden().preferredColorScheme(.dark) } }
}

struct Lobby:View {
    @AppStorage("id") var id=3010
    @AppStorage("foe") var foe=17
    @AppStorage("muted") var mute=false
    @AppStorage("mode11") var mode=0
    @AppStorage("campaignIndex") var cam=0
    @AppStorage("fairyIndex") var fairy=0
    @AppStorage("elo11") var elo=1000
    @AppStorage("support") var support=0
    @AppStorage("spirit") var spirit=0
    @AppStorage("tier") var tier=1
    @AppStorage("costume") var costume=""
    @AppStorage("luckyBreak") var broken=false
    @AppStorage("profile11") var saved="{}"
    @State private var pack=false
    @State private var playing=false
    @State private var tab=0
    @State private var stone=7
    @State private var count=3
    @State private var note=""
    @State private var rival=2301
    var levels:[String:[Int]] { (try? JSONDecoder().decode([String:[Int]].self,from:Data(saved.utf8))) ?? [:] }
    var level:Int {levels[String(id)]?.first ?? World.cap(id)}
    var stars:Int {levels[String(id)]?.last ?? World.rank(id)}
    func set(_ l:Int,_ s:Int) {
        var dict=levels
        dict[String(id)]=[l,s]
        if let d=try? JSONEncoder().encode(dict){saved=String(decoding:d,as:UTF8.self)}
        note=""
    }
    var stages:[Row] {World.list(mode)}
    var idx:Int {min(max(0,mode==1 ? cam:fairy),max(0,stages.count-1))}
    var opponent:Row {
        if !stages.isEmpty {return stages[idx]}
        let target=mode==3 ? rival:foe
        let v=World.values(target,World.cap(target),World.rank(target))
        return ["bid":target,"hp":v[0]*(mode==3 ? 16:10),"ar":v[2],"dmg":v[1]]
    }
    var game:Combat {makeGame()}
    func makeGame()->Combat {Combat.match(id,level,stars,opponent,support,spirit,tier,costume,broken)}
    var p:Row {World.pet(id)}
    var card:Row {p.obj("card")}
    var values:[Int] {World.values(id,level,stars)}
    var title:String {
        if mode==3 {return "Elo "+String(elo)}
        if stages.isEmpty {return "Tự do"}
        return (mode==1 ? "Đảo ":"Vùng ")+String(opponent.num(mode==1 ? "cpt":"land"))+" • "+String(idx+1)
    }
    var body:some View {
        Group {
            if playing {
                Duel(id:id,foe:opponent.num("bid"),stats:game) {win in
                    if mode==3 {elo=max(0,elo+(win ? 15 : -15))}
                    if win && idx+1<stages.count {select(idx+1)}
                    playing=false
                    tab=2
                }
            } else {home.onAppear{art.play("home",loop:true)}}
        }.buttonStyle(Jewel()).foregroundColor(.white).fontDesign(.rounded)
        .fullScreenCover(isPresented:$pack){ Gallery(hero:$id,boss:$foe) }
        .onChange(of:id){_ in note="";tab=0}
        .onChange(of:foe){_ in mode=0;tab=2}
    }
    func select(_ n:Int) {if mode==1 {cam=n} else if mode==2 {fairy=n}}
    var home:some View {
        ZStack {
            Sky("bgRoom")
            LinearGradient(colors:[navy.opacity(0.6),.clear,navy.opacity(0.7)],startPoint:.top,endPoint:.bottom).ignoresSafeArea()
            VStack(spacing:5) {
                HStack {
                    Text("PUKIWO").font(.title2.weight(.black)).italic().foregroundColor(.yellow)
                    Text("OFFLINE  1.1").font(.caption.bold()).foregroundColor(ice)
                    Spacer()
                    Text("Vàng ∞    ◆ Kim cương ∞").bold()
                    Button {mute.toggle(); if mute {art.stop()} else {art.play("home",loop:true)}} label:{Image(systemName:mute ? "speaker.slash.fill":"speaker.wave.2.fill")}
                }
                GeometryReader {g in
                    HStack(spacing:7) {
                        ScrollView {summary}.frame(width:g.size.width*0.23).panel()
                        VStack {
                            Motion(pet:tab==2 ? opponent.num("bid"):id).id(tab==2 ? opponent.num("bid"):id)
                            Text(tab==2 ? petName(opponent.num("bid")):petName(id)).bold().foregroundColor(.yellow).lineLimit(1)
                        }.frame(maxWidth:.infinity)
                        ScrollView {
                            VStack(alignment:.leading,spacing:7) {
                                if tab==0 {skill}
                                if tab==1 {training}
                                if tab==2 {mapPanel}
                                if tab==3 {team}
                            }.frame(maxWidth:.infinity,alignment:.leading)
                        }.id(tab).frame(width:g.size.width*0.39).panel()
                    }.frame(height:g.size.height)
                }
                ScrollView(.horizontal,showsIndicators:false){
                    HStack(spacing:5){
                        Button("Kho Pet"){pack=true}
                        ForEach(0..<4,id:\.self){i in
                            Button(["Kỹ năng","Nâng cấp","Chọn ải","Đội hình"][i]){tab=i}.foregroundColor(tab==i ? .yellow:.white)
                        }
                        Button("Chiến • "+title){playing=true}.buttonStyle(Jewel(gold:true))
                    }.padding(.vertical,3)
                }.frame(height:43)
            }.font(.system(size:14,weight:.semibold)).padding(.horizontal,8).padding(.vertical,4)
        }
    }
    var summary:some View {
        VStack(spacing:5) {
            Text(petName(id)).foregroundColor(.yellow)
            Text("Cấp "+String(level)+" "+String(repeating:"★",count:stars)).foregroundColor(ice)
            Divider()
            ForEach(0..<9,id:\.self){i in
                HStack {
                    Text(["Máu","Kiếm","Giáp","Chí mạng","Kim","Mộc","Thủy","Hỏa","Thổ"][i])
                    Spacer()
                    Text(String(values[i])+(i==3 ? "%":"")).foregroundColor(i<4 ? .white:ice)
                }
            }
            Text("#"+String(id)).font(.caption)
        }
    }
    @ViewBuilder var skill:some View {
        HStack {
            Picture(art.card(id),small:true).frame(width:44,height:50)
            Text(id==1207 ? "Nội tại" : (card.isEmpty ? "Ghép đá":Technique(id:id).title)).foregroundColor(.yellow)
        }
        if level==13 && [193,383].contains(id){Text("Thưởng cấp 13 • +1.000 HP và +20 Kiếm").foregroundColor(ice)}
        if !card.isEmpty {
            Text("\(game.mp) mana • \(game.ap) nộ • Hồi \(game.cool) lượt").foregroundColor(ice)
            if level<card.num("r_lv"){Text("Mở kỹ năng ở cấp 13").foregroundColor(.orange)}
            Text(World.lore[String(id)] ?? "")
            if game.stackCap>0 {Text("Mỗi điểm +\(game.stackHP) HP, +\(game.stackATK) Kiếm • Tối đa \(game.stackCap)").foregroundColor(ice)}
            Text("Mô tả tham khảo. Trận offline mô phỏng một số hiệu ứng và điều kiện kích hoạt.").font(.caption).foregroundColor(.yellow)
        } else {Text(p.isEmpty ? "Chỉ có hình ảnh, dùng chỉ số mẫu.":"Không có thẻ riêng trong cấu hình. Ghép đá để chiến đấu và tích năng lượng.")}
        Text("Đấu với "+petName(opponent.num("bid"))+" • "+title).foregroundColor(ice)
    }
    var training:some View {
        let cap=World.cap(id), top=World.rank(id)
        let rate=World.chance(level,stone,count)
        return VStack(alignment:.leading,spacing:6){
            Text("Cấp \(level)/\(cap) • \(stars)/\(top) sao").foregroundColor(.yellow)
            Stepper("Cấp đá • \(stone)",value:$stone,in:1...8)
            Stepper("Số đá • \(count)",value:$count,in:1...3)
            if level<cap {
                Button(String(format:"Nâng • %.2f%% • 30 vàng",rate)){
                    if Double.random(in:0..<100)<rate {set(level+1,stars);note="Thành công"}else{note="Chưa thành công"}
                }
            }
            Text(note).foregroundColor(ice)
            HStack {
                Button("Cấp 1"){set(1,0)}
                Button("Tối đa"){set(cap,top)}
            }
            if top>0 {Stepper("Sao • \(stars)",value:Binding(get:{stars},set:{set(level,$0)}),in:0...top)}
            if id==2301 {
                Toggle("Đột phá GL Lucky",isOn:$broken).disabled(stars<4)
                Text("3 loại vật liệu ×30 • 10 hồn • 3.000 đá cấp 7 • 1.500 sinh mệnh")
            }
            Text("Thử tự do • Vật liệu vô hạn. Tỷ lệ cơ bản chưa gồm thưởng tài khoản.").font(.caption)
        }
    }
    var mapPanel:some View {
        VStack(alignment:.leading,spacing:7) {
            ForEach(0..<4,id:\.self){i in
                Button((mode==i ? "✓ ":"")+World.names[i]){mode=i}
            }
            if !stages.isEmpty {
                Text(title+" / "+String(stages.count)).foregroundColor(.yellow)
                Stepper("Chọn màn",value:Binding(get:{idx},set:{select($0)}),in:0...(stages.count-1))
                Slider(value:Binding(get:{Double(idx)},set:{select(Int($0))}),in:0...Double(stages.count-1),step:1)
            }
            if mode==3 {
                Button("Đổi đối thủ AI"){rival=World.pets.keys.randomElement() ?? 2301}
                Text("Đấu tập • Elo \(elo) • ±15")
            }
            Text("\(opponent.num("hp")) HP • \(opponent.num("dmg")) Kiếm • \(opponent.num("ar")) Giáp")
            Text("Chơi ngoại tuyến • Luật boss và AI mô phỏng.").font(.caption)
        }
    }
    var team:some View {
        VStack(alignment:.leading,spacing:7) {
            Text("Vào trận • \(game.hp) HP • \(game.sword) Kiếm • \(game.defense) Giáp").foregroundColor(.yellow)
            Text("Chọn hỗ trợ trong Kho Pet.").font(.caption)
            if support==id {Text("Hãy chọn Pet hỗ trợ khác Pet chính.").foregroundColor(.yellow)}
            if support>0 {Button(petName(support)+" ×"){support=0}}
            Stepper("Linh Thú • Cấp \(tier)",value:$tier,in:1...3)
            Button("Bỏ Linh Thú"){spirit=0}
            ForEach(1...5,id:\.self){ i in
                HStack {
                    Picture("image_linhthu_000"+String(i),small:true).frame(width:40,height:40)
                    Button((spirit==i ? "✓ ":"")+passive(i)){spirit=i}
                }
            }
            Text("Avatar • Chỉ cộng chỉ số cố định").foregroundColor(ice)
            Button("Bỏ Avatar"){costume=""}
            LazyVStack(alignment:.leading){
                ForEach(World.avatars.keys.sorted(),id:\.self){key in
                    Button(avatarLabel(key)){costume=key}
                }
            }
        }
    }
    func passive(_ i:Int)->String {World.spirits.first(where:{$0.num("id")==i})?.obj("skill_detail").str("lv_"+String(tier)) ?? ""}
    func avatarLabel(_ key:String)->String {
        let ex=World.avatars.obj(key).obj("ex")
        return (costume==key ? "✓ ":"")+"#"+key+"  "+ex.keys.sorted().map{$0+" +"+String(ex.num($0))}.joined(separator:" ")
    }
}
