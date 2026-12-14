import SwiftUI

@main struct PukiOffline:App {
    var body: some Scene { WindowGroup { Lobby().preferredColorScheme(.dark) } }
}
func petName(_ id:Int) -> String {id==3010 ? "MG Yuki":"Pet #\(id)"}
struct Lobby:View {
    @AppStorage("id") var id=3010
    @AppStorage("rank") var stars=4
    @AppStorage("lv") var level=12
    @AppStorage("stage") var stage=1
    @AppStorage("muted") var mute=false
    @AppStorage("foe") var foe=17
    @State private var page=0
    @State private var details=true
    @State private var pack=false
    var stats:Combat { Combat(level:level,stars:stars,stage:stage) }
    var body:some View {
        Group {
            if page==1 { Duel(id:id,foe:foe,stats:stats) { win in
                if win {stage+=1}
                page=0
            }}
            else { home.onAppear{ art.play("home",loop:true) } }
        }.buttonStyle(Jewel()).foregroundColor(.white).fontDesign(.rounded)
        .fullScreenCover(isPresented:$pack){ Gallery(hero:$id,boss:$foe) }
    }
    var home:some View {
        ZStack {
            Sky("bgRoom")
            LinearGradient(colors:[navy.opacity(0.5),.clear,navy.opacity(0.65)],startPoint:.top,endPoint:.bottom).ignoresSafeArea()
            VStack(spacing:6) {
                HStack {
                    Text("PUKIWO").font(.title2.weight(.black)).italic().foregroundColor(.yellow)
                    Text("NGOẠI TUYẾN").font(.caption.bold()).foregroundColor(ice)
                    Spacer()
                    Text("Vàng ∞    ◆ Kim cương ∞").bold()
                    Button {mute.toggle(); if mute {art.stop()} else {art.play("home",loop:true)}} label:{Image(systemName:mute ? "speaker.slash.fill":"speaker.wave.2.fill")}
                }
                GeometryReader { g in
                    HStack(spacing:10){
                        statsPanel.frame(width:g.size.width*0.23)
                        ZStack {
                            Ellipse().stroke(ice,lineWidth:3).background(.cyan.opacity(0.15),in:Ellipse())
                                .frame(height:g.size.height*0.15).offset(y:g.size.height*0.36)
                            Motion(pet:id).frame(height:g.size.height*0.86).id(id)
                        }.frame(maxWidth:.infinity).contentShape(Rectangle()).onTapGesture{details.toggle()}
                        if details { skillInfo.frame(width:g.size.width*0.32) }
                    }.frame(height:g.size.height)
                }
                HStack(spacing:7){
                    Button("Kho Pet"){pack=true}
                    Button("Kỹ năng"){details.toggle()}
                    Button(level<50 ? "Nâng cấp":"Cấp tối đa"){level=min(50,level+1)}
                        .disabled(level>=50)
                    Button("★ \(stars)/4"){stars=stars%4+1}
                    Spacer()
                    Button("Đấu boss • \(stage)"){page=1}.buttonStyle(Jewel(gold:true))
                }.lineLimit(1).minimumScaleFactor(0.75)
            }.padding(.horizontal,9).padding(.vertical,5)
        }
    }
    var statsPanel:some View {
        VStack(spacing:4){
            Text(petName(id)).font(.headline).foregroundColor(.yellow)
            Text("Cấp \(level) • "+String(repeating:"★",count:stars)).foregroundColor(ice)
            Divider()
            stat("Máu",stats.maxHP,1)
            stat("Kiếm",stats.sword,6)
            stat("Giáp",stats.defense,5)
            Text(id==3010 ? "Chí mạng 10%":"Chỉ số mô phỏng").font(.caption)
        }.font(.subheadline.bold()).minimumScaleFactor(0.7).panel()
    }
    func stat(_ name:String,_ value:Int,_ tile:Int)->some View {
        HStack {Picture("diamond_\(tile)").frame(width:24,height:24);Text(name);Spacer();Text("\(value)")}
    }
    var skillInfo:some View {
        ScrollView {
            VStack(alignment:.leading,spacing:7){
                HStack {
                    Picture(art.card(id),small:true).frame(width:40,height:46)
                    Text(Technique(id:id).title).font(.headline).foregroundColor(.yellow)
                }
                Text("100 mana • 100 nộ").foregroundColor(ice)
                if id==3010 {
                    Text("Gây sát thương bằng 7 Kiếm. Bong bóng phản 20% sát thương, tối đa 100.000 trong 1 lượt.")
                    Text("★ 3  Hoàn 50 mana và 50 nộ.").foregroundColor(stars>=3 ? .yellow:.gray)
                    Text("★ 4  Phản 50%, tối đa 250.000 trong 2 lượt.").foregroundColor(stars>=4 ? .yellow:.gray)
                } else {Text(Technique(id:id).detail)
                    Text("Hiệu quả mô phỏng").foregroundColor(.yellow)}
                if let record=art.skills[String(id)] {
                    Text("APK • #"+String(id)+(record.controls.isEmpty ? "":" • Điều khiển riêng")).foregroundColor(ice)
                    if record.afterSwap {Text("APK có xử lý sau ghép ô")}
                    if record.inTurn {Text("APK có dữ liệu trong lượt")}
                    if record.collectFX {Text("APK có hiệu ứng thu đá")}
                }
                Text("Đổi sao để thử các mốc. Cấp và sao dùng chung trong bản thử.").font(.caption2)
            }.frame(maxWidth:.infinity,alignment:.leading)
        }.font(.system(size:14,weight:.semibold)).panel()
    }
}
