@main struct Test {
    static func main() {
        precondition(Set(catalog).count == 605)
        var b = Board()
        precondition(b.hits().isEmpty && b.valid(10,11))
        b.cells.swapAt(10,11)
        precondition(b.hits() == Set([10,18,26]))
        precondition(b.hits().reduce(0){ $0+b.cells[$1]/10 } == 11)
        for _ in 0..<100 {
            while !b.hits().isEmpty { b.clear(b.hits()) }
            if b.best() == nil { b = Board() }
            let pair = b.best()!
            precondition(!b.valid(7,8) && b.valid(pair[0],pair[1]))
            b.cells.swapAt(pair[0],pair[1])
            precondition(b.hits().count >= 3)
        }
        var f = Fighter(maxHP:3352404,hp:2175380,mana:275)
        let d = f.attack([0,0,11,0,0,0],bonus:0)
        precondition(d > 1900000 && f.hp > 2175380)
        f.armor = 400
        precondition(f.receive(500) == 100)
    }
}
