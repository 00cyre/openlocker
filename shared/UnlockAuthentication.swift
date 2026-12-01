import LocalAuthentication

/// Every OpenLocker unlock goes through macOS owner authentication: Touch ID
/// when it is available, with the Mac's login password as the system-provided
/// alternative. macOS owns the prompt and returns only a yes or no, so
/// OpenLocker never sees, stores, or compares the password.
enum UnlockAuthentication {
    static let policy: LAPolicy = .deviceOwnerAuthentication

    static func context() -> LAContext {
        let context = LAContext()
        context.localizedFallbackTitle = "Use Password…"
        context.localizedCancelTitle = "Keep locked"
        context.touchIDAuthenticationAllowableReuseDuration = 0
        return context
    }

}
