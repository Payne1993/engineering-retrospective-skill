# Release Notes

## v0.1.0

First public packaging of Engineering Retrospective.

Included in this release:

- workspace skill for engineering retrospectives
- prompt shortcut for fast document generation
- dedicated custom agent for retrospective writing
- workspace instruction for consistent defaults
- hook-based reminder that does not consume an extra chat request
- publish-ready README and MIT license

Recommended use:

- copy the `.github/` directory into a target repository
- enable the reminder script with `chmod +x`
- start with `/write-engineering-retrospective` for the fastest path