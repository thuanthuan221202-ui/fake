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

struct Fighter {
    var maxHP:Int
    var hp:Int
    var mana:Int
    var armor = 0
    var charge = 110
    mutating func receive(_ damage:Int) -> Int {
        let loss = min(hp,max(0,damage-armor))
        armor = max(0,armor-damage)
        hp -= loss
        return loss
    }
    mutating func attack(_ sums:[Int], bonus:Int) -> Int {
        let total = sums.reduce(0,+)
        let damage = total*110000 + sums[1]*175000 + sums[4]*160000 + sums[2]*65863 + bonus
        hp = min(maxHP,hp + damage/50 + sums[5]*200000 + sums[0]*90000)
        mana = min(9893,mana + sums[2]*180 + total*30)
        armor = min(maxHP,sums[3]*150000 + armor)
        charge = min(250,charge + total*5)
        return damage
    }
}
