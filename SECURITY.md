# Security

ScanVault stores whatever a QR code contains, on the device, and can hand a URL to the system browser. That is the whole threat surface. There is no account, no analytics SDK, and no HTTP client in the app's dependencies.

## Assets

| Asset | Where |
|---|---|
| Scanned and generated payloads | `scan_records.content` in `qr_history.db` |
| Camera frames | Used by `mobile_scanner` to decode. Not written to the history table |
| Preferences | `shared_preferences` |

A QR payload can be a Wi-Fi configuration, a payment link, a one-time login URL, or personal text. History keeps that string until the user deletes the row or clears the table. Treat the database file as sensitive if the phone is shared.

## Opening links

`url_launcher` does not fetch the URL inside the app. It asks the operating system to open it. The risk is the same as tapping a link in a message: the site the code points at, not a request ScanVault proxies. The history screen should keep showing the raw content before an open action so a look-alike host is visible.

## Camera

The scanner needs the camera permission. Denying it blocks scanning and leaves generate and history usable. The app should not request the camera until the scan tab needs it. Follow the platform prompts already required by `mobile_scanner`.

## Sharing

`share_plus` puts the payload on the system share sheet. The destination app is chosen by the user. ScanVault does not run a share server.

## What not to add quietly

- A crash reporter or a "sync my codes" account would end the local-only property. If that is added, say so in the listing text and stop describing the app as offline.
- Logging `content` in debug builds will leak secrets that were only inside a QR code. Log the record id and the type.

Backup behavior follows the platform default for application data. A device backup can include `qr_history.db`. That is worth remembering before scanning a code that contains a password or a session link.
