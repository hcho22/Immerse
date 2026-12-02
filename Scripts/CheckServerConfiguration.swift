// Checks the server configuration values a build carries under the app's own rule.
//
// Scripts/setup-v2-services.sh compiles this file together with Packages/ImmersiaServer's ServerConfiguration.swift, so
// every check below is the app's own code (`ServerConfiguration` and `MiniAppConfiguration`), not a copy of it:
//
//   xcrun swiftc -swift-version 6 -parse-as-library -o check \
//     Packages/ImmersiaServer/Sources/ImmersiaServer/ServerConfiguration.swift Scripts/CheckServerConfiguration.swift
//   ./check --convex-url https://<name>.convex.cloud --clerk-key pk_test_... --join-host join.example.com \
//     --support-address support@example.com --app-group group.com.example.immersia
//
// Each option is optional; only the values given are checked, and with all five the whole configuration is checked as
// the app and the App Clip read it from their Info.plist. It prints one line per value, naming the value but never
// printing it, and exits 1 if any value is refused.
import Foundation

@main
struct CheckServerConfiguration {
    static func main() {
        var info: [String: Any] = [:]
        let options = [
            "--convex-url": ServerConfiguration.convexURLKey,
            "--clerk-key": ServerConfiguration.clerkPublishableKeyKey,
            "--join-host": ServerConfiguration.joinHostKey,
            "--support-address": ServerConfiguration.supportAddressKey,
            "--app-group": ServerConfiguration.appGroupKey,
        ]
        var arguments = CommandLine.arguments.dropFirst()
        while let option = arguments.popFirst() {
            guard let key = options[option], let value = arguments.popFirst() else {
                FileHandle.standardError.write(Data("usage: check [--convex-url URL] [--clerk-key KEY] [--join-host HOST] [--support-address ADDRESS] [--app-group GROUP]\n".utf8))
                exit(2)
            }
            info[key] = value
        }

        var refused = false
        func report(_ name: String, _ accepted: Bool, _ rule: String) {
            print(accepted ? "ok: \(name)" : "refused: \(name) (\(rule))")
            refused = refused || !accepted
        }
        if info[ServerConfiguration.convexURLKey] != nil {
            report("IMMERSIA_CONVEX_URL", ServerConfiguration.serverURL(in: info) != nil, "an https address")
        }
        if info[ServerConfiguration.clerkPublishableKeyKey] != nil {
            report("IMMERSIA_CLERK_PUBLISHABLE_KEY", ServerConfiguration.clerkPublishableKey(in: info) != nil,
                   "a pk_test_ or pk_live_ key that Clerk's iOS SDK can decode")
        }
        if info[ServerConfiguration.joinHostKey] != nil {
            report("IMMERSIA_JOIN_HOST", ServerConfiguration.joinHost(in: info) != nil, "a bare host name")
        }
        if info[ServerConfiguration.supportAddressKey] != nil {
            report("IMMERSIA_SUPPORT_ADDRESS", ServerConfiguration.supportAddress(in: info) != nil, "an email address")
        }
        if info[ServerConfiguration.appGroupKey] != nil {
            report("IMMERSIA_APP_GROUP", ServerConfiguration.appGroup(in: info) != nil, "group. followed by an identifier")
        }
        if info.count == options.count {
            report("the app's server configuration", ServerConfiguration(infoDictionary: info) != nil,
                   "the app would show nothing of Group Films")
            report("the App Clip's configuration", MiniAppConfiguration(infoDictionary: info) != nil,
                   "the App Clip could open no event")
        }
        exit(refused ? 1 : 0)
    }
}
