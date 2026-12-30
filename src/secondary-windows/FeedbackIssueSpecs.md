# FeedbackIssue — Specs

## Summary

`FeedbackIssue` builds the GitHub "new issue" page that the feedback form opens in the browser. The app sends
nothing itself: the user reviews the issue on GitHub and submits it from their own account.

## Behavior & edge cases

- The page is prefilled with the title, the report and a label. The report is the user's text followed by the
  debug profile in a collapsed section.
- Issues must be enabled on the repository, or GitHub answers 404.
- GitHub refuses long URLs. A report that doesn't fit is left out, and a note asks the user to paste it. The
  window copies it to the clipboard before opening the page.
- The window keeps the draft, since the app can't know whether the issue was submitted.

## Test scenarios

Mirrors `FeedbackIssueTests.swift` 1:1.

- **testShortReportIsPrefilled** — title, report and label all reach the page.
- **testReservedCharactersSurvive** — `+`, `&`, `#`, `%` and line breaks read back unchanged; a raw `+` would become a space.
- **testLongReportIsPastedInstead** — a report over the limit is replaced by the paste note.
- **testLimitCountsEncodedLength** — the limit applies to the encoded URL, where an emoji takes 12 characters.
- **testLongestTitleStillFitsWhenPasting** — the longest title the form accepts fits next to the paste note.
