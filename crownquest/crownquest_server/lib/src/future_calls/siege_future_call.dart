import 'package:serverpod/serverpod.dart';

import '../services/game_engine_service.dart';

/// Recurring Serverpod FutureCall that sweeps active Villages in PostgreSQL
/// to enforce 1-Day Siege Warnings and 7-Day Inactivity Detachment / Village Wipeout.
class SiegeFutureCall extends FutureCall {
  Future<void> runInactivitySweep(Session session) async {
    try {
      await GameEngineService.evaluateAllVillagesInactivity(session);
    } catch (e, stack) {
      session.log(
        'SiegeFutureCall sweep failed: $e',
        level: LogLevel.error,
        stackTrace: stack,
      );
    }
  }
}
