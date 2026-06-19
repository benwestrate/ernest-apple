# IMAP Mail Harness

Local GreenMail harness for testing Ask Ernest IMAP flows with quickly seeded mail.

## Prerequisites

- Docker must be running.
- Run commands from the repo root:

```sh
cd /Users/ben/Developer/repos/ernest-worktrees/imap-test-harness
```

## Start Fresh And Seed Mail

```sh
python3 Scripts/MailHarness/mail_harness.py doctor
python3 Scripts/MailHarness/mail_harness.py reset
python3 Scripts/MailHarness/mail_harness.py seed --scenario imap-smoke
```

`reset` recreates the local GreenMail container and prints the environment variables needed by tests and manual app entry.

Default connection details:

```text
Host: 127.0.0.1
IMAPS port: 3993
SMTP seed port: 3025
API port: 8080
Email: test1@localhost
Username: test1
Password: pwd1
```

## Seed Scenarios

Available scenarios live in `Scripts/MailHarness/scenarios/`:

- `imap-smoke`: one simple message for connectivity checks.
- `triage-basic`: client follow-up, newsletter, receipt, and FYI messages.
- `malformed-ish`: long subject and multipart-style messages for future parser/UI hardening.

Run any scenario with:

```sh
python3 Scripts/MailHarness/mail_harness.py seed --scenario triage-basic
```

## Create One Test Email

```sh
python3 Scripts/MailHarness/mail_harness.py email \
  --from client@example.com \
  --subject "Can you review this today?" \
  --body "Please review before 4 PM."
```

Use `--to` to target another mailbox. The default recipient is `test1@localhost`.

## Run The Gated IMAP Integration Test

Start/reset the harness first, then export its connection settings:

```sh
python3 Scripts/MailHarness/mail_harness.py reset
python3 Scripts/MailHarness/mail_harness.py seed --scenario imap-smoke
eval "$(python3 Scripts/MailHarness/mail_harness.py connection)"
```

Run only the GreenMail integration test:

```sh
xcodebuild test \
  -project AskErnest.xcodeproj \
  -scheme AskErnest \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -derivedDataPath /tmp/AskErnestIMAPHarnessGatedDD \
  -only-testing:AskErnestTests/IMAPMailHarnessIntegrationTests
```

Without `ASK_ERNEST_IMAP_HARNESS=1`, the integration test skips during normal unit-test runs.

## Manual App Entry

Use these values in the IMAP onboarding form:

```text
Email address: test1@localhost
Incoming mail server: 127.0.0.1
Port: 3993
Username: test1
Password: pwd1
```

The local IMAPS certificate is generated at `.mail-harness/greenmail-imaps.der` after `start` or `reset`; the gated XCTest pins that certificate explicitly.

## Stop The Harness

```sh
python3 Scripts/MailHarness/mail_harness.py stop
```

This removes the GreenMail container and deletes the generated certificate.
