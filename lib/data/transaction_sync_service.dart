import 'dart:async';

import 'package:amplify_api/amplify_api.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/foundation.dart';

import '../models/cloud/CloudTransaction.dart';
import '../models/transaction.dart';
import '../models/transaction_kind.dart';
import 'transaction_database.dart';

class TransactionSyncService {
  TransactionSyncService._();

  static final TransactionSyncService instance = TransactionSyncService._();
  final ValueNotifier<String> statusMessage = ValueNotifier('Tap to sync');

  Timer? _syncDebounceTimer;
  Future<void>? _activeSync;
  bool _syncRequestedAgain = false;

  String _dateOnlyText(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  TemporalDate _toCloudDate(DateTime date) {
    return TemporalDate.fromString(_dateOnlyText(date));
  }

  /// Waits briefly so several quick changes can be sent in one sync.
  void scheduleSync() {
    _syncDebounceTimer?.cancel();

    _syncDebounceTimer = Timer(const Duration(seconds: 2), () {
      _syncDebounceTimer = null;

      unawaited(
        syncNow().catchError((Object error, StackTrace stackTrace) {
          debugPrint('Automatic transaction sync failed: $error');
          debugPrintStack(stackTrace: stackTrace);
        }),
      );
    });
  }

  /// Runs one sync at a time. A request made during a sync causes one more
  /// sync afterward, so a change saved during the first sync is not missed.
  Future<void> syncNow() {
    final activeSync = _activeSync;

    if (activeSync != null) {
      _syncRequestedAgain = true;
      return activeSync;
    }

    final newSync = _runQueuedSyncs();
    _activeSync = newSync;

    return newSync.whenComplete(() {
      if (identical(_activeSync, newSync)) {
        _activeSync = null;
      }
    });
  }

  Future<void> _runQueuedSyncs() async {
    statusMessage.value = 'Syncing…';

    try {
      do {
        _syncRequestedAgain = false;
        await _syncOnce();
      } while (_syncRequestedAgain);

      statusMessage.value = 'Synced';
    } catch (_) {
      statusMessage.value = 'Sync failed';
      rethrow;
    }
  }

  Future<void> _syncOnce() async {
    final session = await Amplify.Auth.fetchAuthSession();

    if (!session.isSignedIn) {
      throw StateError('Sign in before syncing transactions.');
    }

    // Download first so existing cloud records can be updated safely.
    final cloudRecords = await _fetchAllCloudTransactions();
    final cloudById = {
      for (final cloud in cloudRecords) cloud.syncId: cloud,
    };

    final pendingRecords = await TransactionDatabase.instance.getPendingSync();

    for (final local in pendingRecords) {
      final syncId = local.syncId;
      final updatedAt = local.updatedAt;

      if (syncId == null || updatedAt == null) {
        throw StateError(
          'A transaction is missing its sync ID or update time.',
        );
      }

      final existingCloudRecord = cloudById[syncId];

      // If this transaction was deleted before it was ever uploaded,
      // there is no cloud record to delete.
      if (existingCloudRecord == null && local.deletedAt != null) {
        await TransactionDatabase.instance.markSynced(
          syncId: syncId,
          sentUpdatedAt: updatedAt.toUtc().toIso8601String(),
        );
        continue;
      }

      if (existingCloudRecord == null) {
        final request = ModelMutations.create(_toCloud(local));
        final response = await Amplify.API.mutate(request: request).response;

        if (response.hasErrors || response.data == null) {
          throw StateError(
            'Could not upload a transaction: ${response.errors}',
          );
        }
      } else {
        // This first version lets a pending local change win.
        // A cloud deletion wins over an active local copy.
        if (existingCloudRecord.deletedAt != null && local.deletedAt == null) {
          await TransactionDatabase.instance.saveCloudTransaction(
            _fromCloud(existingCloudRecord),
          );

          await TransactionDatabase.instance.markSynced(
            syncId: syncId,
            sentUpdatedAt: updatedAt.toUtc().toIso8601String(),
          );
          continue;
        }

        final updatedCloudRecord = existingCloudRecord.copyWith(
          type: local.type.name,
          amountInCents: local.amountInCents.toString(),
          description: local.description,
          category: local.category,
          transactionDate: TemporalDateTime(
            DateTime.utc(local.date.year, local.date.month, local.date.day, 12),
          ),
          transactionDateOnly: _toCloudDate(local.date),
          notes: local.notes,
          deletedAt: local.deletedAt == null
              ? null
              : TemporalDateTime(local.deletedAt!.toUtc()),
        );

        final request = ModelMutations.update(updatedCloudRecord);
        final response = await Amplify.API.mutate(request: request).response;

        if (response.hasErrors || response.data == null) {
          throw StateError(
            'Could not update a transaction: ${response.errors}',
          );
        }
      }

      await TransactionDatabase.instance.markSynced(
        syncId: syncId,
        sentUpdatedAt: updatedAt.toUtc().toIso8601String(),
      );
    }

    // Download again so this includes any records uploaded above.
    final latestCloudRecords = await _fetchAllCloudTransactions();
    final remainingPending = await TransactionDatabase.instance
        .getPendingSync();
    final pendingIds = remainingPending.map((item) => item.syncId).toSet();

    for (final cloud in latestCloudRecords) {
      // Don't replace a local edit made while this sync was running.
      if (pendingIds.contains(cloud.syncId)) continue;

      await TransactionDatabase.instance.saveCloudTransaction(
        _fromCloud(cloud),
      );
    }
  }

  Future<List<CloudTransaction>> _fetchAllCloudTransactions() async {
    var request = ModelQueries.list<CloudTransaction>(
      CloudTransaction.classType,
      limit: 100,
    );

    final records = <CloudTransaction>[];

    while (true) {
      final response = await Amplify.API.query(request: request).response;

      if (response.hasErrors) {
        throw StateError(
          'Could not download transactions: ${response.errors}',
        );
      }

      final page = response.data;
      if (page == null) break;

      records.addAll(page.items.whereType<CloudTransaction>());

      if (!page.hasNextResult) break;

      request = page.requestForNextResult!;
    }

    return records;
  }

  CloudTransaction _toCloud(Transaction local) {
    final syncId = local.syncId;

    if (syncId == null) {
      throw StateError('A local transaction is missing its sync ID.');
    }

    return CloudTransaction(
      syncId: syncId,
      type: local.type.name,
      amountInCents: local.amountInCents.toString(),
      description: local.description,
      category: local.category,
      // Keep the old field at UTC noon during migration so older app builds
      // still read the correct calendar day.
      transactionDate: TemporalDateTime(
        DateTime.utc(local.date.year, local.date.month, local.date.day, 12),
      ),
      transactionDateOnly: _toCloudDate(local.date),
      notes: local.notes,
      deletedAt: local.deletedAt == null
          ? null
          : TemporalDateTime(local.deletedAt!.toUtc()),
    );
  }

  Transaction _fromCloud(CloudTransaction cloud) {
    final dateOnly = cloud.transactionDateOnly;

    // New records use the date-only value.
    // The fallback handles older cloud records during migration.
    final transactionDate = dateOnly == null
        ? _legacyCloudDate(cloud.transactionDate)
        : DateTime.parse(dateOnly.format());

    return Transaction(
      syncId: cloud.syncId,
      updatedAt: cloud.updatedAt?.getDateTimeInUtc(),
      deletedAt: cloud.deletedAt?.getDateTimeInUtc(),
      type: TransactionType.values.byName(cloud.type),
      amountInCents: int.parse(cloud.amountInCents),
      description: cloud.description,
      category: cloud.category,
      date: transactionDate,
      notes: cloud.notes,
    );
  }

  DateTime _legacyCloudDate(TemporalDateTime oldDate) {
    // This correction is valid only if the old date was entered in Malaysia
    // time (UTC+8), because the old code converted local midnight to UTC.
    final malaysiaTime = oldDate.getDateTimeInUtc().add(
      const Duration(hours: 8),
    );

    return DateTime(
      malaysiaTime.year,
      malaysiaTime.month,
      malaysiaTime.day,
    );
  }
}
