import Foundation

enum Endpoints {
    static let domain = Bundle.main.object(forInfoDictionaryKey: "Domain") as! String
    static let apiDomain = Bundle.main.object(forInfoDictionaryKey: "ApiDomain") as! String
    static let website = "https://\(domain)"
    /// `false` unlocks every Pro feature, never contacts the license server, and hides the Pro, account, support and
    /// website links. All of those lead to the original project, which would take payments from this fork's users.
    static let sellsPro = false
    /// `nil` turns updates off: the updater is never created, and its menu item and settings are hidden.
    /// `website` belongs to the original project, whose feed could replace this fork with the original app.
    /// Before setting a feed of our own, replace `SUPublicEDKey` in Info.plist, which is also theirs.
    static let appcastUrl: String? = nil
    static let supportUrl = "\(website)/support"
    static let accountUrl = "\(website)/my-account"
    static let licenseApiBaseUrl = "https://\(apiDomain)/v1/license"

    /// `?via=` is the trial day, a dash, then the origin's code (day 35 from the Day 35 window → `35-a6`), so the day
    /// reads as-is in raw logs. Without a trial day it's the origin code alone. The website splits the two apart.
    static func checkoutUrl(from origin: CheckoutOrigin, trialDay: Int?,
                            arm: LateReminderExperiment.Arm? = nil, website: String = website) -> URL {
        var components = URLComponents(string: "\(website)/pricing")!
        let day = trialDay.map { "\($0)-" } ?? ""
        components.queryItems = [URLQueryItem(name: "via", value: day + origin.rawValue)]
        if let arm { components.queryItems?.append(URLQueryItem(name: "arm", value: arm.rawValue)) }
        return components.url!
    }
}

/// Which "Get Pro" entry point opened the pricing page. The website copies `?via=` into the Paddle checkout, so a
/// sale can be traced back to the prompt that led to it. Codes are deliberately opaque: the URL the user sees says
/// nothing about the prompt schedule. Keep the website's allowlist in sync before a new origin activates, and never
/// reuse a retired code. Retired: "a1", the Day 12 heads-up; "a3", the timed Day 15 window; "a5", the Day 21 reminder.
enum CheckoutOrigin: String, CaseIterable {
    case fullUpgrade = "a2"
    case hardGate = "a4"
    case day35Final = "a6"
    case settingsUpgradeTab = "a7"
    case menubar = "a8"
    case lateReminder = "a9"
}
