import Foundation
typealias Row = [String:Any]
extension Dictionary where Key == String, Value == Any {
    func num(_ k:String,_ fallback:Int=0)->Int {self[k] as? Int ?? fallback}
    func obj(_ k:String)->Row {self[k] as? Row ?? [:]}
    func str(_ k:String)->String {self[k] as? String ?? ""}
    func rows(_ k:String)->[Row] {self[k] as? [Row] ?? []}
}
enum World {
    static func read(_ key:String)->Any {
        let root=Bundle.main.bundleURL.pathExtension=="app" ? Bundle.main.bundleURL:URL(fileURLWithPath:FileManager.default.currentDirectoryPath)
        let url=root.appendingPathComponent("Vault/"+key+".json")
        guard let data=try? Data(contentsOf:url), let value=try? JSONSerialization.jsonObject(with:data) else{return [:] as Row}
        return value
    }
    static let pets=Dictionary(uniqueKeysWithValues:((read("roster") as? [Row]) ?? []).map{($0.num("id"),$0)})
    static let campaign=read("campaign") as? [Row] ?? []
    static let fairy=read("fairy") as? [Row] ?? []
    static let spirits=read("spirits") as? [Row] ?? []
    static let lore=read("lore") as? [String:String] ?? [:]
    static let avatars=(read("wardrobe") as? Row)?.obj("avatars") ?? [:]
    static let names=["Tự do","Phó bản","Thần Tiên","Đấu trường"]
    static func list(_ mode:Int)->[Row] {mode==1 ? campaign : (mode==2 ? fairy : [])}
    static func pet(_ id:Int)->Row {pets[id] ?? [:]}
    static func cap(_ id:Int)->Int {max(12,pet(id).obj("card").num("r_lv"))}
    static func rank(_ id:Int)->Int {pet(id).obj("star").num("max")}
    static func values(_ id:Int,_ level:Int,_ stars:Int)->[Int] {
        let p=pet(id), n=Double(max(0,min(level,cap(id))-1)), s=Double(min(rank(id),max(0,stars)))
        let growth=pow(1.1+n/1000,n)
        let base:[Int]=[p.num("hp",600),p.num("dmg",360),p.num("ar",50),p.num("crit",2)]+["m","e","w","f","g"].map{p.obj("resist").num($0)}
        let rate=[1.06,1.01,1.07,1.01,1.05,1.05,1.05,1.05,1.05]
        return base.indices.map{ j -> Int in
            let mul=Int((growth*pow(rate[j],s)*1000).rounded())
            return base[j]*mul/1000 + (j==3 ? Int(s):0)
        }
    }
    static func chance(_ level:Int,_ stone:Int,_ count:Int)->Double {
        let weight=stone>level ? 7500.0 : 2500.0/pow(3.0,Double(level-stone))
        return min(100,Double(count)*weight*(level>=7 ? pow(Double(level),0.45):1)/100)
    }
}
func petName(_ id:Int)->String {World.pets[id]?["name"] as? String ?? "Pet #\(id)"}
extension Combat {
    static func match(_ id:Int,_ level:Int,_ stars:Int,_ enemy:Row,_ support:Int,_ spirit:Int,_ tier:Int,_ avatar:String,_ broken:Bool)->Combat {
        var g=Combat(stars:stars)
        let v=World.values(id,level,stars),p=World.pet(id),card=p.obj("card")
        g.hero=id
        g.hp=v[0];g.sword=v[1];g.defense=v[2];g.crit=v[3]
        g.enabled = !card.isEmpty && id != 1207 && level>=card.num("r_lv")
        g.mp=card.num("mp",100);g.ap=card.num("ap",100)
        g.factor=card.num("factor",5);g.cool=card.num("cd",1)
        g.broken=broken && id==2301
        if id==1207 || support==1207 {g.hp+=2000}
        if level==13 && [193,383].contains(id){g.hp+=1000;g.sword+=20}
        let ex=World.avatars.obj(avatar).obj("ex")
        g.crit+=ex.num("crit");g.reduction=ex.num("reduce_dmg")
        g.hp+=ex.num("hp");g.sword+=ex.num("dmg");g.defense+=ex.num("ar")
        if support != id && World.pets[support] != nil {
            let sv=World.values(support,World.cap(support),0)
            g.hp+=sv[0];g.sword+=sv[1]/4
        }
        if let lt=World.spirits.first(where:{$0.num("id")==spirit}) {
            func value(_ r:Row,_ k:String)->Int {let a=r[k] as? [Int] ?? [];return a.indices.contains(tier-1) ? a[tier-1]:0}
            let b=lt.obj("bonus")
            g.hp+=value(b,"hp");g.sword+=value(b,"dmg");g.defense+=value(b,"ar")
            let f=value(lt.obj("passive").rows("effect").first ?? [:],"factor")
            switch spirit {
            case 1:g.sword+=g.sword*f/100
            case 2:g.healing+=f
            case 3:g.energy+=f
            case 4:g.criticalBonus+=f
            default:g.defense+=g.defense*f/100
            }
        }
        g.maxHP=g.hp
        if let b=card.rows("effect_stack").first {
            g.stackHP=b.num("buff_hp");g.stackATK=b.num("buff_atk")
            g.stackCap=stars>=3 ? b.num("max_buff_3star",b.num("max_buff")):b.num("max_buff")
        }
        if id==3021 {g.stackHP=g.maxHP*3/100;g.stackCap=20}
        let effects=enemy.obj("attack").rows("effect")
        for e in effects {
            let amount=e.num("v")
            switch e.num("id") {
            case 17:g.healCut=min(100,amount)
            case 49:g.venom=min(25,amount)
            case 55:g.burn=min(amount,g.maxHP/10)
            case 7,9,10,11,12:
                let keys=["m","e","w","f","g"]
                if let k=keys.firstIndex(of:e.str("ele")) {g.elemental=max(0,amount-v[4+k]/5)}
            default:break
            }
        }
        g.noReflect=enemy.obj("passive").rows("effect").contains{$0.num("id")==38}
        g.bossCrit=enemy.num("crit")
        g.bossMax=enemy.num("hp",30000);g.boss=g.bossMax
        g.armor=enemy.num("ar");g.attack=enemy.num("dmg",450)
        g.pierce=p.num("arp");g.piercePct=p.num("arp_p")
        g.bossReduction=min(85,enemy.obj("passive").rows("effect").first(where:{$0.num("id")==1})?.num("v") ?? 0)
        return g
    }
}
