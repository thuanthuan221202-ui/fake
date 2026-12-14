@main struct Test {
    static func main() {
        precondition(Set(catalog).count == 605)
        var board = Board()
        for _ in 0..<100 {
            precondition(board.hits().isEmpty)
            precondition(board.move(5,6) == 0)
            let pair = board.hint()!
            precondition(board.move(pair[0],pair[1]) >= 3)
        }
        precondition(board.hits().isEmpty)
    }
}
