import SkipFuse

public protocol Greeter {
    func greet(times: Int) -> String
}

extension Greeter {
    public func greet(times: Int) -> String {
        return String(repeating: "hi ", count: times)
    }
}
