struct Board {
    // Tens are the multiplier. Units are the element.
    var cells = [
        20,15,43,13,24,24,22,13,
        30,31,34,62,23,34,30,24,
        13,14,12,30,32,13,35,44,
        14,13,42,15,11,11,23,10,
        15,30,11,23,10,15,10,25,
        25,20,11,13,44,11,15,11,
        12,11,15,15,12,15,13,13,
        15,10,12,12,23,12,15,13
    ]
    func hits() -> Set<Int> {
        var found = Set<Int>()
        for i in cells.indices {
            for d in [1,8] where (d == 1 ? i % 8 < 6 : i < 48) {
                let k = cells[i]%10
                if cells[i+d]%10 == k && cells[i+2*d]%10 == k {
                    found.formUnion([i,i+d,i+2*d])
                }
            }
        }
        return found
    }
    func valid(_ a:Int,_ b:Int) -> Bool {
        guard cells.indices.contains(a), cells.indices.contains(b),
              abs(a/8-b/8) + abs(a%8-b%8) == 1 else { return false }
        var c = self
        c.cells.swapAt(a,b)
        return !c.hits().isEmpty
    }
    func best() -> [Int]? {
        var choice: [Int]?
        var score = 0
        for i in cells.indices {
            for j in [i+1,i+8] where valid(i,j) {
                var c = self
                c.cells.swapAt(i,j)
                let total = c.hits().reduce(0) { $0 + c.cells[$1]/10 }
                if total > score { choice = [i,j]; score = total }
            }
        }
        return choice
    }
    mutating func clear(_ group:Set<Int>) {
        for x in 0..<8 {
            let col = stride(from:x+56,through:x,by:-8)
            let kept = col.filter { !group.contains($0) }.map { cells[$0] }
            for (k,i) in col.enumerated() {
                cells[i] = k < kept.count ? kept[k] : [10,10,10,20,20,30,40,60].randomElement()! + Int.random(in:0..<6)
            }
        }
    }
}

struct Bubble {
    var remaining = 0
    var percent = 0
    var cap = 0
    init(stars: Int = 0) {
        if stars > 0 {
            remaining = stars >= 4 ? 2 : 1
            percent = stars >= 4 ? 50 : 20
            cap = stars >= 4 ? 250000 : 100000
        }
    }
    mutating func returnHit(_ amount: Int) -> Int {
        guard remaining > 0 else { return 0 }
        remaining -= 1
        return min(cap,max(amount,0)*percent/100)
    }
}

struct Combat {
    var hp = 3818
    var maxHP = 3818
    var sword = 1291
    var defense = 375
    var stars = 4
    var mana = 100
    var rage = 100
    var boss = 30000
    var bossMax = 30000
    var shield = 0
    var weaken = false
    var bubble = Bubble()
    var bossCrit=0,venom=0,burn=0,elemental=0,reduction=0,healCut=0
    var noReflect=false
    var afflicted=0,boost=0
    var hero=0,mp=100,ap=100,factor=5,crit=0,cool=0,wait=0,stun=0
    var enabled=true,broken=false
    var armor=0,attack=450,pierce=0,piercePct=0,bossReduction=0
    var stackHP=0,stackATK=0,stackCap=0,stacks=0
    var healing=100,energy=100,criticalBonus=150
    mutating func gain(_ count:Int) {
        let n=min(stackCap-stacks,count)
        stacks+=n;maxHP+=n*stackHP;sword+=n*stackATK
    }
    var won:Bool { boss == 0 }
    var ended:Bool { won || hp == 0 }
    var ready:Bool { enabled && !ended && wait==0 && mana >= mp && rage >= ap }

    init(level:Int=12,stars:Int=4,stage:Int=1) {
        self.stars = stars
        bossMax = 30000 + (stage-1)*3500
        boss = bossMax
    }
    mutating func damageBoss(_ d:Int) -> Int {
        let guardValue=max(0,armor*(100-piercePct)/100-pierce)
        let rate=crit+(boost>0 ? 15:0)
        let bonus=criticalBonus+(boost>0 ? (stars==4 ? 35:20):0)
        let raw=Int.random(in:0..<100)<rate ? d*bonus/100:d
        let amount=min(boss,max(0,raw*1000/(1000+guardValue)*(100-bossReduction)/100))
        boss -= amount
        return amount
    }
    mutating func cast(yuki:Bool) -> Int {
        guard ready else {return 0}
        mana -= 100
        rage -= 100
        if yuki {
            if stars >= 3 {mana += 50; rage += 50}
            bubble = Bubble(stars:max(1,stars))
        } else {
            shield += defense
        }
        return damageBoss((yuki ? 7:5)*sword)
    }
    mutating func collect(_ gems:[Int]) -> Int {
        let total = gems.reduce(0,+)
        mana = min(300,mana + (total*4 + gems[2]*12)*energy/100)
        rage = min(300,rage + (total*4 + gems[4]*12)*energy/100)
        let mult=afflicted>0 ? (100-healCut):100
        let baseHeal=gems[5]*145+gems[0]*45
        let restored=baseHeal*healing*mult/10000
        hp=min(maxHP,hp+restored)
        if hero==3021 && total>=5 {gain(1)}
        if [3025,3033].contains(hero) {gain(gems.filter{$0>0}.count)}
        shield = min(maxHP,shield + gems[3]*120)
        return damageBoss(sword*(total + gems[1]*2)/3)
    }
    mutating func receive(_ raw:Int) -> (loss:Int, reflected:Int) {
        let attackValue=Int.random(in:0..<100)<bossCrit ? raw*3/2:raw
        let tick=afflicted>0 ? maxHP*venom/100+burn:0
        let incoming=attackValue*(100+elemental)/100
        let after=max(0,incoming-defense)*max(0,100-reduction)/100/(weaken ? 2:1)+tick
        afflicted=(healCut+venom+burn)>0 ? 1:0
        boost=max(0,boost-1)
        weaken=false
        let dealt = min(hp,max(0,after-shield))
        shield = max(0,shield-after)
        hp -= dealt
        let reflected = bubble.returnHit(dealt)
        let back=noReflect ? 0:min(boss,reflected)
        boss-=back
        return (dealt,back)
    }
}

// Offline rules. Selection patterns come from the interface, balance is simulated.
struct Technique {
    let id:Int
    var rows:Bool { [3001,3008,3081,200024].contains(id) }
    var bomb:Bool { [3005,3018,200021].contains(id) }
    var cards:Bool { [2301,3013,3031].contains(id) }
    var stars:Int = 0
    var count:Int {
        if id==3014 {return stars>=3 ? 2:1}
        if id==3018 {return stars>=4 ? 2:1}
        switch id {
        case 3005,3029:return 1
        case 3007,3008,3012,3016,3027,200025:return 2
        case 3001,3081,200021,200024:return 3
        default:return 0
        }
    }
    var title:String {
        if rows {return "Quét hàng"}
        if bomb {return "Đặt bom"}
        if count>0 {return "Chọn đá"}
        if cards {return "Chọn thẻ"}
        switch id {
        case 3010:return "Bong bóng"
        case 2001:return "Canh lực"
        case 3011,3015,3017,3019,3021,3023,3025,3033:return "Tiếp sức"
        case 403,2005:return "Hồi phục"
        case 196,1125:return "Suy yếu"
        default:return "Cường công"
        }
    }
    var detail:String {
        if rows {return "Chọn \(count) hàng để thu toàn bộ đá."}
        if [3012,3014,3018,3027,200025].contains(id) {return "Chọn "+String(count)+" ô nổ ngang và dọc."}
        if bomb {return "Chọn \(count) ô đặt bom. Nổ lan sang các ô kề."}
        if count>0 {return "Chạm \(count) ô để thu đá và gây sát thương."}
        if cards {return "Chọn tấn công, hồi máu hoặc tạo giáp."}
        switch id {
        case 2001:return "Chạm khi thanh lực đạt ×3 để đánh mạnh nhất."
        case 3011,3015,3017,3019,3021,3023,3025,3033:return "5 Kiếm, hồi 20% máu và 40 mana."
        case 403,2005:return "5 Kiếm và hồi 30% máu."
        case 196,1125:return "5 Kiếm và giảm một nửa đòn kế tiếp của boss."
        default:return "5 Kiếm và nhận giáp."
        }
    }
    func targets(_ selected:Set<Int>)->Set<Int> {
        var result=Set<Int>()
        for i in selected {
            if [3012,3014,3018,3027,200025].contains(id) {
                for j in 0..<64 where i/8==j/8 || i%8==j%8 {result.insert(j)}
            } else if rows { result.formUnion((i/8*8)..<(i/8*8+8)) }
            else if bomb {
                for j in 0..<64 where abs(j/8-i/8)+abs(j%8-i%8)<=1 { result.insert(j) }
            } else {result.insert(i)}
        }
        return result
    }
}
extension Combat {
    mutating func skill(_ t:Technique,_ option:Int)->Int {
        guard ready else {return 0}
        if t.id==3010 {let d=cast(yuki:true);wait=cool;return d}
        mana-=mp
        rage-=ap
        wait=cool
        if t.id==2301 {
            gain(1)
            if option==1 {mana=min(300,mana+100)}
            if option==2 {rage=min(300,rage+100)}
            if option==3 {stun=1}
            let extra=stars>=4 ? min(boss,500000)*(broken ? 10:5)/100:0
            let amount=damageBoss((8-option)*sword+extra)
            if option==2 {hp=min(maxHP,hp+amount/10)}
            if stacks>=5 {hp=min(maxHP,hp+maxHP*(stacks>=20 ? 60:stacks>=10 ? 30:10)/100)}
            return amount
        }
        if t.id==2005 {
            let amount=damageBoss(7*sword)
            hp=min(maxHP,hp+amount/10)
            return amount
        }
        if t.id==200025 {boost=3}
        if t.id==3014 && stars==4 && Int.random(in:0..<100)<30 {afflicted=0}
        if t.id==3018 && Int.random(in:0..<100)<(stars>=3 ? 33:stars==2 ? 11:5) {weaken=true}
        if t.id != 3027 {gain(t.id==3021 ? 2:1)}
        if [3027,3029].contains(t.id) && stacks>=10 {hp=min(maxHP,hp+maxHP/5)}
        var factor=self.factor
        if t.cards {
            if option==1 {factor=8}
            if option==2 {hp=min(maxHP,hp+maxHP/2)}
            if option==3 {shield+=defense*4}
        } else {
            switch t.id {
            case 2001:factor=3*option
            case 3011,3015,3017,3019,3021,3023,3025,3033:
                hp=min(maxHP,hp+maxHP/5);mana=min(300,mana+40)
                if t.id==3011 {rage=min(300,rage+40)}
            case 403,2005:hp=min(maxHP,hp+maxHP*3/10)
            case 196,1125:weaken=true
            default:if t.count==0 {shield+=defense}
            }
        }
        return damageBoss(factor*sword)
    }
}
