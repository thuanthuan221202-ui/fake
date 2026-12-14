@main struct Checks {
 static func main() {
    precondition(World.pets.count==463 && World.lore.count==47)
    precondition(World.values(22003,12,0)==[1909,1145,159,6,105,108,175,210,70])
    precondition(World.values(193,13,0)==[2062,1294,311,0,597,89,53,89,89])
    precondition(World.campaign.count==199 && World.fairy.count==266)
    for id in World.pets.keys {let g=Combat.match(id,World.cap(id),World.rank(id),[:],0,0,1,"",false); precondition(g.hp>0)}
    precondition(World.values(3010,12,4)==[3818,1291,375,10,464,464,464,851,464])
    precondition(World.values(2002,12,2)==[3176,1253,255,8,350,736,350,350,350])
    precondition(World.values(383,13,0)==[2094,1319,260,0,178,178,250,500,89])
    precondition(World.chance(2,7,3)==100 && World.chance(11,6,1)<1)
    for enemy in World.campaign+World.fairy {
        var g=Combat.match(3027,12,4,enemy,193,1,3,"",false)
        let hp=g.maxHP
        g.gain(5)
        precondition(g.maxHP==hp+12500 && g.boss>0)
        g.gain(200)
        precondition(g.stacks==100)
        _=g.receive(g.attack)
    }
    for stars in 1...4 {
        var f = Combat(stars: stars)
        f.rage = 99
        precondition(f.cast(yuki:true)==0 && f.mana==100)
        f.rage=100
        precondition(f.cast(yuki:true)==9037)
        precondition(f.mana == (stars>=3 ? 50:0) && f.rage == f.mana)
        precondition(f.receive(1375).reflected == (stars==4 ? 500:200))
        precondition(f.receive(1375).reflected == (stars==4 ? 500:0))
        precondition(f.receive(1375).reflected==0)
        var bubble = Bubble(stars:stars)
        precondition(bubble.returnHit(999999) == (stars==4 ? 250000:100000))
    }
    for id in [3001,3008,3081,200024] {
        let t=Technique(id:id)
        let chosen=Set((0..<t.count).map{$0*8})
        precondition(t.targets(chosen).count==8*t.count)
    }
    precondition(Technique(id:3005).targets([0]) == Set([0,1,8]))
    precondition(Technique(id:3018).targets([9]).count==15)
    var f=Combat()
    precondition(f.skill(Technique(id:2001),3)==9*1291)
    precondition(!f.ready)
    var b = Board()
    for _ in 1...100 {
        precondition(b.hits().isEmpty && !b.valid(7,8))
        guard let p = b.best() else { b = Board();continue }
        b.cells.swapAt(p[0],p[1])
        precondition(b.hits().count>=3)
        while !b.hits().isEmpty { b.clear(b.hits()) }
    }
 }
}
