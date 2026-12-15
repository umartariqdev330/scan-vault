enum RecordType {
  scan,
  generate;

  String get displayName {
    switch (this) {
      case RecordType.scan:
        return 'Scanned';
      case RecordType.generate:
        return 'Generated';
    }
  }
}

class ScanRecord {
  final int? id;
  final String content;
  final RecordType type;
  final DateTime createdAt;

  const ScanRecord({
    this.id,
    required this.content,
    required this.type,
    required this.createdAt,
  });

  ScanRecord copyWith({
    int? id,
    String? content,
    RecordType? type,
    DateTime? createdAt,
  }) {
    return ScanRecord(
      id: id ?? this.id,
      content: content ?? this.content,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'content': content,
      'type': type.name,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory ScanRecord.fromMap(Map<String, dynamic> map) {
    return ScanRecord(
      id: map['id'] as int?,
      content: map['content'] as String,
      type: RecordType.values.byName(map['type'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScanRecord &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          content == other.content &&
          type == other.type;

  @override
  int get hashCode => Object.hash(id, content, type);
}
