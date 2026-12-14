struct Board {
    var cells = [Int](repeating: -1, count: 36)
    init() {
        repeat {
            for i in cells.indices {
                var choices = Array(0..<5)
                if i % 6 >= 2 && cells[i-1] == cells[i-2] { choices.removeAll { $0 == cells[i-1] } }
                if i >= 12 && cells[i-6] == cells[i-12] { choices.removeAll { $0 == cells[i-6] } }
                cells[i] = choices.randomElement()!
            }
        } while hint() == nil
    }
    func hits() -> Set<Int> {
        var found = Set<Int>()
        for i in cells.indices {
            for step in [1,6] where (step == 1 ? i % 6 < 4 : i < 24) {
                if cells[i] == cells[i+step] && cells[i] == cells[i+2*step] {
                    found.formUnion([i,i+step,i+2*step])
                }
            }
        }
        return found
    }
    func valid(_ a: Int, _ b: Int) -> Bool {
        guard cells.indices.contains(a), cells.indices.contains(b),
              abs(a/6-b/6) + abs(a%6-b%6) == 1 else { return false }
        var copy = self
        copy.cells.swapAt(a,b)
        return !copy.hits().isEmpty
    }
    func hint() -> [Int]? {
        for i in cells.indices {
            for j in [i+1,i+6] where valid(i,j) { return [i,j] }
        }
        return nil
    }
    mutating func move(_ a: Int, _ b: Int) -> Int {
        guard valid(a,b) else { return 0 }
        cells.swapAt(a,b)
        var score = 0
        var removed = hits()
        while !removed.isEmpty {
            score += removed.count
            for x in 0..<6 {
                let column = stride(from: x+30, through: x, by: -6)
                let kept = column.filter { !removed.contains($0) }.map { cells[$0] }
                for (k,i) in column.enumerated() {
                    cells[i] = k < kept.count ? kept[k] : Int.random(in: 0..<5)
                }
            }
            removed = hits()
        }
        if hint() == nil { self = Board() }
        return score
    }
}
