import Foundation

/// Localizes presentation text that arrives as a String rather than a SwiftUI
/// localization key. Keep provider IDs, stored settings and user labels out of it.
enum AppLocalization {
    static func text(_ key: String, bundle: Bundle = .main) -> String {
        bundle.localizedString(forKey: key, value: key, table: nil)
    }

    static func format(_ key: String, _ arguments: CVarArg...) -> String {
        String(format: text(key), locale: .current, arguments: arguments)
    }
}
