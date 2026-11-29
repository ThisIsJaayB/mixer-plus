// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// Static identity of the app, shared by UI, notifications and tooling.
enum AppInfo {
    static let name = "JaysHub Mixer Plus"
    /// Shown under the name wherever the app introduces itself: this is a
    /// fork, and the project it comes from is credited by name.
    static let forkCredit = "A fork of Vorssaint"
    static let copyright = "© 2026 Vorssaint"
    static let websiteURL = URL(string: "https://vorssaint.com")!
    static let repositoryURL = URL(string: "https://github.com/ThisIsJaayB/mixer-plus")!
    /// The project this fork is built from.
    static let originalRepositoryURL = URL(string: "https://github.com/vorssaint/vorssaint-utils")!
    /// Where to support the original project, whose work most of this app is.
    static let coffeeURL = URL(string: "https://buymeacoffee.com/vorssaint")!
    /// Where to support this fork.
    static let forkCoffeeURL = URL(string: "https://buymeacoffee.com/jayshub")!
    static let discordURL = URL(string: "https://discord.gg/M6BwWH4BJp")!
    static let socialURL = URL(string: "https://x.com/vorssaint")!

    /// The bundle version. The fallback only applies to the bare binary
    /// (e.g. `--selftest`), never the shipped app, which reads its Info.plist.
    static var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "dev"
    }

    /// True for the local "Vorssaint (Developer)" build (bundle id ends in `.dev`).
    /// It is never published and never auto-updates; all work is tested here first.
    static var isDeveloperBuild: Bool {
        (Bundle.main.bundleIdentifier ?? "").hasSuffix(".dev")
    }

    /// The identity of the fork's own release, built with `./build.sh --dist`.
    static let forkBundleID = "net.jayshub.mixerplus"

    /// True for the fork's release. It has no update feed of its own yet, and
    /// the original's would replace it with the original app.
    static var isForkBuild: Bool { Bundle.main.bundleIdentifier == forkBundleID }

    /// True when the current version is a pre-release (e.g. 3.3.4-beta.1 or 3.3.4-rc.1).
    static var isBeta: Bool {
        if isDeveloperBuild && UserDefaults.standard.bool(forKey: DefaultsKey.simulateBetaUI) {
            return true
        }
        let v = version.lowercased()
        return v.contains("-beta") || v.contains("-rc") || v.contains("-alpha")
    }

    /// The git commit a Developer build was compiled from, e.g. "ed2ebba · 2026-06-15 21:30"
    /// (or with a "-dirty" suffix on the SHA for uncommitted changes). build.sh stamps
    /// this into the Developer bundle only, so you can confirm at a glance that the
    /// running dev app matches the source you are about to change. nil in the official app.
    static var buildCommit: String? {
        Bundle.main.object(forInfoDictionaryKey: "VorssaintBuildCommit") as? String
    }
}
