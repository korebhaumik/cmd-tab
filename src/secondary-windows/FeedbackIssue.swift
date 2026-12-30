import Foundation

/// Turns the feedback form into GitHub's prefilled "new issue" page, where the user reviews and submits it from
/// their own account.
enum FeedbackIssue {
    /// GitHub answers 414 a little above 8000 characters of URL. A percent-encoded emoji alone takes 12.
    static let urlMaxLength = 8000
    static let pasteNote = "<!-- This report is too long for a link, so it was copied to your clipboard. Please paste it here. -->"

    static func report(body: String, debugProfile: String) -> String {
        "\(body)\n\n<details>\n<summary>Debug profile</summary>\n\n\(debugProfile)\n\n</details>\n"
    }

    /// `needsPaste` means the report didn't fit: the caller has to put it on the clipboard.
    static func page(repository: String, title: String, report: String, label: String) -> (url: URL, needsPaste: Bool) {
        let full = url(repository, title, report, label)
        guard full.absoluteString.utf8.count > urlMaxLength else { return (full, false) }
        return (url(repository, title, pasteNote, label), true)
    }

    private static func url(_ repository: String, _ title: String, _ body: String, _ label: String) -> URL {
        var components = URLComponents(string: "\(repository)/issues/new")!
        components.queryItems = [
            URLQueryItem(name: "title", value: title),
            URLQueryItem(name: "body", value: body),
            URLQueryItem(name: "labels", value: label),
        ]
        // URLComponents leaves "+" as is, and GitHub reads it as a space
        components.percentEncodedQuery = components.percentEncodedQuery!.replacingOccurrences(of: "+", with: "%2B")
        return components.url!
    }
}
