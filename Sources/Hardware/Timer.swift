package protocol Timer: ~Copyable, ~Escapable {
    var counter: UInt64 { get }
    var freq: UInt64 { get }
    func enable()
    func disable()
}
