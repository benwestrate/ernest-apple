# Local OAuth configuration

The app targets load `Base.xcconfig`, which optionally includes the ignored
`LocalSecrets.xcconfig` file mounted by the `ask-ernest-ios-local` 1Password
Environment.

Use the 1Password MCP to manage the environment and mount. Set
`GMAIL_OAUTH_CLIENT_ID` in that environment from the approved OAuth item. Never
paste the value into this repository, terminal commands, documentation, or the
tracked example file.

After the 1Password mount is enabled, run `xcodegen generate`. A normal build
from either generated app scheme will inherit the local client ID.
