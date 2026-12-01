import 'transaction_kind.dart';

class Transaction {
  final int? id;
  final String? syncId;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  final TransactionType type;
  final int amountInCents;
  final String description;
  final String category;
  final DateTime date;
  final String? notes;
  final String? receiptPath;

  const Transaction({
    this.id,
    this.syncId,
    this.updatedAt,
    this.deletedAt,
    required this.type,
    required this.amountInCents,
    required this.description,
    required this.category,
    required this.date,
    this.notes,
    this.receiptPath,
  });

  Map<String, Object?> toMap() => {
    'id': id,
    'sync_id': syncId,
    'updated_at': updatedAt?.toUtc().toIso8601String(),
    'deleted_at': deletedAt?.toUtc().toIso8601String(),
    'type': type.name,
    'amount_in_cents': amountInCents,
    'description': description,
    'category': category,
    'date': date.toIso8601String(),
    'notes': notes ?? '',
    'receipt_path': receiptPath,
  };

  factory Transaction.fromMap(Map<String, Object?> map) => Transaction(
    id: map['id'] as int?,
    syncId: map['sync_id'] as String?,
    updatedAt: map['updated_at'] == null
        ? null
        : DateTime.parse(map['updated_at'] as String),
    deletedAt: map['deleted_at'] == null
        ? null
        : DateTime.parse(map['deleted_at'] as String),
    type: TransactionType.values.byName(map['type'] as String),
    amountInCents: map['amount_in_cents'] as int,
    description: map['description'] as String,
    category: map['category'] as String,
    date: DateTime.parse(map['date'] as String),
    notes: map['notes'] as String?,
    receiptPath: map['receipt_path'] as String?,
  );
}
