import SwiftUI
import Combine

struct Duel:View {
    let id:Int
    let foe:Int
    let stats:Combat
    let leave:(Bool)->Void
    @State private var game=Combat()
    @State private var board=Board()
    @State private var chosen:Int?
    @State private var clearing=Set<Int>()
    @State private var busy=false
    @State private var enemy=false
    @State private var action=""
    @State private var message="Vuốt để ghép 3 ô"
    @State private var seconds=15
    @State private var serial=0
    @Environment(\.scenePhase) var phase
    let timer=Timer.publish(every:1,on:.main,in:.common).autoconnect()
    @State private var picking=false
    @State private var picks=Set<Int>()
    @State private var option=1
    @State private var forceStep=0
    let pulse=Timer.publish(every:0.24,on:.main,in:.common).autoconnect()
    var technique:Technique {Technique(id:id,stars:game.stars)}
    var canPlay:Bool {!busy && !game.ended && !enemy}
    var body:some View {
        GeometryReader {g in
            let w=g.size.width
            let h=g.size.height
            let side=min(h*0.81,w*0.455)
            let wing=(w-side)*0.5
            ZStack {
                Sky("GameBGArena")
                fighter(false,wing,h).position(x:wing/2,y:h/2)
                fighter(true,wing,h).position(x:w-wing/2,y:h/2)
                if action.isEmpty && !game.ended {
                    grid(side).position(x:w/2,y:side/2+3)
                } else if !action.isEmpty {
                    Motion(pet:enemy ? foe:id,action:action,fx:true)
                        .frame(width:w*0.44,height:h*0.76)
                        .position(x:enemy ? wing/2:w-wing/2,y:h*0.5).id(serial)
                }
                VStack {
                    Spacer()
                    HStack(spacing:6){
                        Button("Về nhà"){leave(game.won)}.disabled(busy)
                        Text(message + (game.stacks>0 ? " • +"+String(game.stacks):"")).font(.system(size:13,weight:.bold)).lineLimit(2)
                            .minimumScaleFactor(0.7).frame(maxWidth:.infinity).panel()
                        if !game.ended {
                            Button("Gợi ý"){if let p=board.best(){chosen=p[0];message="Đổi ô sáng sang "+(p[1]==p[0]+1 ? "phải":"dưới")}}.disabled(!canPlay || picking)
                            Button(picking ? "Hủy" : (!game.enabled ? "Đánh thường" : game.wait>0 ? "Hồi • "+String(game.wait) : technique.title)) {activate()}
                                .buttonStyle(Jewel(gold:true)).opacity(game.ready ? 1:0.45)
                                .disabled(!canPlay || !game.ready)
                        }
                    }.padding(.horizontal,5).frame(height:h*0.17)
                }
                if picking && technique.count==0 {
                    VStack {
                        if technique.cards {
                            Text("Chọn thẻ").bold()
                            HStack {
                                Button(id==2301 ? "Xanh • 7":"8 Kiếm"){fire(1)}
                                Button(id==2301 ? "Đỏ • 6":"Hồi máu"){fire(2)}
                                Button(id==2301 ? "Vàng • 5":"Giáp"){fire(3)}
                            }
                        } else {
                            Text("Canh lực").bold()
                            HStack {
                                ForEach(0..<5,id:\.self){j in
                                    Text("×\(3-abs(j-2))").bold().padding(8)
                                        .background(j==forceStep ? Color.orange:navy,in:Capsule())
                                }
                            }
                            Button("Ra chiêu"){fire(3-abs(forceStep-2))}
                        }
                    }.padding().panel()
                }
                if game.ended && !busy {
                    VStack(spacing:12){
                        Text(game.won ? "CHIẾN THẮNG":"THẤT BẠI").font(.title.bold()).foregroundColor(.yellow)
                        Button(game.won ? "Màn tiếp theo":"Thử lại"){leave(game.won)}
                    }.padding(16).panel()
                }
            }.frame(width:w,height:h)
        }.onAppear {game=stats;art.play("fight2",loop:true)}
        .onReceive(pulse){_ in
            if picking && id==2001 {forceStep=(forceStep+1)%5}
        }
        .onReceive(timer){_ in
            guard canPlay && !picking && phase == .active else {return}
            seconds-=1
            if seconds<=0,let p=board.best(){turn(p)}
        }
    }
    func meter(_ title:String,_ value:Int,_ cap:Int,_ color:Color)->some View {
        ZStack {
            GeometryReader { g in
                Rectangle().fill(.black.opacity(0.45))
                Rectangle().fill(color.gradient).frame(width:g.size.width*CGFloat(value)/CGFloat(cap))
            }
            Text("\(title) \(value)/\(cap)").font(.system(size:11,weight:.heavy)).shadow(radius:2)
        }.frame(height:14).clipShape(Capsule())
    }
    func fighter(_ right:Bool,_ width:CGFloat,_ height:CGFloat)->some View {
        let p=right ? foe:id
        let moving = !action.isEmpty && right==enemy
        let anim = moving ? action : (right ? game.won : game.hp==0) ? "die":"idle"
        return VStack(spacing:2) {
            Text((right ? "Boss • ":"")+petName(p)).font(.system(size:14,weight:.black)).shadow(radius:2)
            meter("HP",right ? game.boss:game.hp,right ? game.bossMax:game.maxHP,.green)
            if !right {
                meter("Mana",game.mana,300,.blue)
                meter("Nộ",game.rage,300,.orange)
            } else {
                Text(game.bubble.remaining>0 ? "Phản \(game.bubble.percent)% • \(game.bubble.remaining) lượt":"").font(.caption.bold()).frame(height:30)
            }
            ZStack {
                Motion(pet:p,action:anim).scaleEffect(x:right ? -1:1,y:1)
                if right && game.bubble.remaining>0 {
                    Circle().fill(.cyan.opacity(0.22)).overlay(Circle().stroke(ice,lineWidth:3)).shadow(color:ice,radius:6)
                }
            }.frame(maxHeight:.infinity)
            Text(right ? (enemy ? "Lượt boss":"") : (canPlay ? "Lượt bạn • \(seconds)s":"Giáp +\(game.shield)"))
                .font(.caption.bold()).padding(4).background(navy.opacity(0.8),in:Capsule())
            Spacer().frame(height:height*0.17)
        }.padding(4).frame(width:width,height:height)
    }
    func grid(_ size:CGFloat)->some View {
        let unit=size/8
        return ZStack {
            RoundedRectangle(cornerRadius:8).fill(navy.opacity(0.87))
            ForEach(0..<64,id:\.self){ i in
                let value=board.cells[i]
                let element=[4,6,2,5,3,1][value%10]
                Picture("diamond_\(element)").frame(width:unit,height:unit)
                    .overlay(alignment:.bottomTrailing) {
                        if value>=20 {
                            Text("×\(value/10)").font(.system(size:unit*0.32,weight:.heavy)).shadow(color:.black,radius:2).background(.black.opacity(0.42),in:Capsule())
                        }
                    }
                    .overlay(RoundedRectangle(cornerRadius:5).stroke(picks.contains(technique.rows ? i/8*8:i) ? Color.yellow : (chosen==i ? Color.white:.clear),lineWidth:3))
                    .scaleEffect(clearing.contains(i) ? 0.01:1)
                    .animation(.easeInOut(duration:0.13),value:clearing)
                    .position(x:(CGFloat(i%8)+0.5)*unit,y:(CGFloat(i/8)+0.5)*unit)
            }
        }.frame(width:size,height:size).contentShape(Rectangle())
        .gesture(DragGesture(minimumDistance:0).onEnded{v in
            guard canPlay else {return}
            let i=min(7,max(0,Int(v.startLocation.x/unit)))+8*min(7,max(0,Int(v.startLocation.y/unit)))
            if picking {
                guard technique.count>0 else {return}
                let key=technique.rows ? i/8*8:i
                if picks.contains(key){picks.remove(key)} else {picks.insert(key)}
                if picks.count==technique.count {fire(1)}
                else {message="Còn chọn "+String(technique.count-picks.count)}
                return
            }
            let x=v.translation.width,y=v.translation.height
            if max(abs(x),abs(y))>unit*0.25 {
                let step=abs(x)>abs(y) ? (x>0 ? 1:-1) : (y>0 ? 8:-8)
                turn([i,i+step])
            } else if let a=chosen {turn([a,i])} else {chosen=i}
        })
    }
    func activate(){
        picks=[]
        chosen=nil
        if picking {picking=false;message="Vuốt để ghép 3 ô";return}
        if technique.count>0 || technique.cards || id==2001 {
            picking=true
            message=technique.detail
        } else {fire(1)}
    }
    func fire(_ n:Int){
        picking=false
        option=n
        turn(nil)
    }
    @MainActor func resolve(_ pair:[Int], initial:Set<Int> = []) async -> [Int] {
        if !pair.isEmpty {board.cells.swapAt(pair[0],pair[1])}
        var pending=initial
        var sums=[Int](repeating:0,count:6)
        try? await Task.sleep(nanoseconds:190_000_000)
        while !pending.isEmpty || !board.hits().isEmpty {
            let hits=pending.isEmpty ? board.hits():pending
            pending=[]
            for i in hits {let t=board.cells[i];sums[t%10]+=t/10}
            clearing=hits
            art.play("match\(min(6,hits.count-2))")
            try? await Task.sleep(nanoseconds:190_000_000)
            board.clear(hits)
            clearing=[]
            try? await Task.sleep(nanoseconds:190_000_000)
        }
        if board.best()==nil {board=Board()}
        return sums
    }
    func turn(_ pair:[Int]?) {
        guard canPlay else{return}
        chosen=nil
        if let p=pair,!board.valid(p[0],p[1]) {message="Chưa ghép được 3 ô";return}
        if pair==nil && !game.ready {return}
        busy=true
        Task { @MainActor in
            let damage:Int
            if let p=pair {
                let gems=await resolve(p)
                game.wait=max(0,game.wait-1)
                damage=game.collect(gems)
            } else {
                var total=game.skill(technique,option)
                let marked=technique.targets(picks)
                picks=[]
                if !marked.isEmpty {
                    var gems=await resolve([],initial:marked)
                    if [3012,3014,200025].contains(id) {gems[1]*=2}
                    if id==3027 {
                        game.gain(gems[2])
                        if game.stacks>=10 {game.hp=min(game.maxHP,game.hp+game.maxHP/5)}
                    }
                    total+=game.collect(gems)
                }
                damage=total
            }
            serial+=1
            action=(pair==nil && art.motions["flash_pet_\(id)_att_2"] != nil) ? "att_2":"att_1"
            message=(pair==nil && id==3010 ? "7 Kiếm":"Tấn công")+"  −\(damage) HP"
            try? await Task.sleep(nanoseconds:1_350_000_000)
            action=""
            if game.stun>0 {game.stun-=1;message="Choáng • Bạn đi tiếp"} else if !game.won,let p=board.best(){
                enemy=true
                message="Lượt boss"
                art.play("turn")
                try? await Task.sleep(nanoseconds:650_000_000)
                let gems=await resolve(p)
                serial+=1
                action="att_1"
                let weight=5+gems.reduce(0,+)+gems[1]
                let raw=game.attack*weight/7
                let result=game.receive(raw)
                message="Mất \(result.loss) HP • Phản \(result.reflected) ST"
                try? await Task.sleep(nanoseconds:1_350_000_000)
                action=""
                enemy=false
            }
            seconds=15
            busy=false
        }
    }
}
