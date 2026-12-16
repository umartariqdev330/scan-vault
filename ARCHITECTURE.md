# Architecture

**ScanVault** scans QR codes, draws new ones, and keeps a local history. It is a Flutter app (`scanvault`, version `1.0.0+1`) with no backend.

| Feature | Path | Behavior |
|---|---|---|
| Scan | `lib/features/scanner/` | `mobile_scanner` camera preview, decode, save a `scan` row |
| Generate | `lib/features/generator/` | `pretty_qr_code` rendering, save a `generate` row |
| History | `lib/features/history/` | List, search, delete. Newest first |
| Settings | `lib/features/settings/` | Local preferences |
| Shell | `lib/app/` | Tabs over those four areas |

State uses Riverpod (`flutter_riverpod`). Persistence is sqflite. Sharing uses `share_plus`. Opening a scanned URL uses `url_launcher`, which hands the URL to the operating system. The app has no HTTP client in `pubspec.yaml`.

```text
Camera or composer
        │
        ▼
ScanRecord { content, type, created_at }
        │
        ▼
qr_history.db  →  scan_records
        │
        ▼
History list, system share sheet, or external browser
```

## Design choices

- **sqflite rather than a code-generated ORM.** The schema is one table. `database_helper.dart` records that choice and names Drift as the point where a larger schema would start paying for codegen.
- **One table for both directions.** `type` is `scan` or `generate`. The history screen does not need a second store to show "things I made" next to "things I read".
- **The phone is the source of truth.** Uninstalling the app removes `qr_history.db` with the application data. There is no account to restore it from.

See [DATABASE.md](DATABASE.md) for the columns and [SECURITY.md](SECURITY.md) for what a scanned payload can do.
