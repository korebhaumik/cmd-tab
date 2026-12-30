import XCTest

/// Pins the prefilled GitHub issue page built from the feedback form. See `FeedbackIssueSpecs.md`.
final class FeedbackIssueTests: XCTestCase {
    private let repository = "https://github.com/owner/repo"

    func testShortReportIsPrefilled() {
        let report = FeedbackIssue.report(body: "It broke", debugProfile: "* App: CmdTab v1")
        let page = FeedbackIssue.page(repository: repository, title: "Bug", report: report, label: "bug")
        XCTAssertFalse(page.needsPaste)
        XCTAssertTrue(page.url.absoluteString.hasPrefix("https://github.com/owner/repo/issues/new?"))
        XCTAssertEqual(query(page.url), ["title": "Bug", "body": report, "labels": "bug"])
        XCTAssertTrue(report.contains("It broke") && report.contains("* App: CmdTab v1"))
    }

    func testReservedCharactersSurvive() {
        let text = "⌘ + ⇥ & a=b #1 100% ?\nnext"
        let page = FeedbackIssue.page(repository: repository, title: text, report: text, label: "bug")
        XCTAssertFalse(page.url.absoluteString.contains("+"))
        XCTAssertNil(page.url.fragment)
        XCTAssertEqual(query(page.url)["title"], text)
        XCTAssertEqual(query(page.url)["body"], text)
    }

    func testLongReportIsPastedInstead() {
        let report = String(repeating: "a", count: FeedbackIssue.urlMaxLength)
        let page = FeedbackIssue.page(repository: repository, title: "Bug", report: report, label: "bug")
        XCTAssertTrue(page.needsPaste)
        XCTAssertEqual(query(page.url), ["title": "Bug", "body": FeedbackIssue.pasteNote, "labels": "bug"])
    }

    func testLimitCountsEncodedLength() {
        let report = String(repeating: "🐞", count: FeedbackIssue.urlMaxLength / 12)
        XCTAssertTrue(FeedbackIssue.page(repository: repository, title: "Bug", report: report, label: "bug").needsPaste)
    }

    func testLongestTitleStillFitsWhenPasting() {
        let title = String(repeating: "窓", count: 256)
        let report = String(repeating: "a", count: 64 * 1024)
        let page = FeedbackIssue.page(repository: repository, title: title, report: report, label: "enhancement")
        XCTAssertLessThanOrEqual(page.url.absoluteString.utf8.count, FeedbackIssue.urlMaxLength)
        XCTAssertEqual(query(page.url)["title"], title)
    }

    private func query(_ url: URL) -> [String: String] {
        let items = URLComponents(url: url, resolvingAgainstBaseURL: false)!.queryItems!
        return Dictionary(uniqueKeysWithValues: items.map { ($0.name, $0.value!) })
    }
}
