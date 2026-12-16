# Database

Local SQLite file `qr_history.db`, opened by `lib/core/database/database_helper.dart` through sqflite. Schema version is 1. The file lives in the application database directory from `getDatabasesPath()`.

## `scan_records`

```sql
CREATE TABLE scan_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  content TEXT NOT NULL,
  type TEXT NOT NULL,
  created_at TEXT NOT NULL
);

CREATE INDEX idx_created_at ON scan_records (created_at DESC);
```

| Column | Values |
|---|---|
| `id` | Assigned by SQLite. Null on a record that has not been inserted |
| `content` | The QR payload: a URL, text, or whatever the code contained |
| `type` | `scan` or `generate`, stored as the Dart enum name (`RecordType.name`) |
| `created_at` | ISO-8601 string from `DateTime.toIso8601String()` |

The index matches the list query, which orders by `created_at DESC`. Search is `content LIKE '%query%'` with the same order. There is no full-text index.

## Access

| Method | Behavior |
|---|---|
| `insert` | One row from `ScanRecord.toMap()` |
| `getAll` | Every row, newest first |
| `search` | Substring match on `content` |
| `delete` | One id |
| `deleteAll` | Clears the table |

`DatabaseHelper` keeps a single open `Database` and closes it in `close()`.

## What is not in this database

Preferences that use `shared_preferences` stay out of `scan_records`. Generated PNG bytes are not stored. The table stores the string that was encoded or decoded, and the UI renders a code from that string again.

There is no migration past version 1. A future column needs `onUpgrade` and a version bump. Opening with `onCreate` only will not alter an existing install.
