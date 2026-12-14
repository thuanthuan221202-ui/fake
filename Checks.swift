@main struct Checks {
 static func main() {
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
    precondition(Technique(id:3018).targets([9]).count==5)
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
