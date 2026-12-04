#if !SKIP_BRIDGE
import GreeterLib

/// Doesn't implement `greet`, so it uses the default implementation from `extension Greeter`.
final class InheritingGreeter: Greeter {
}

/// Implements `greet`.
final class OverridingGreeter: Greeter {
    func greet(times: Int) -> String {
        return "override \(times)"
    }
}

public func overridingGreeting() -> String {
    return OverridingGreeter().greet(times: 2)
}

public func inheritingGreeting() -> String {
    return InheritingGreeter().greet(times: 2)
}
#endif
