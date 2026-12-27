import 'dart:io';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/game_api_route.dart';

/// The starting point of the CrownQuest Serverpod 4.2 server.
void run(List<String> args) async {
  final pod = Serverpod(args);

  // 1. Mount CrownQuest REST + Live Server-Sent Events API backed by PostgreSQL ORM
  pod.webServer.addRoute(GameApiModule(), '/api/game');

  // 2. Serve default static assets under /web
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // 3. Setup companion Flutter web app config & /app route
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/app/assets/assets/config.json',
  );

  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        enableWasmHeaders: false,
      ),
      '/app',
    );
  } else {
    final defaultRoute = StaticRoute.file(
      File(Uri(path: 'web/pages/build_flutter_app.html').toFilePath()),
    );
    pod.webServer.addRoute(defaultRoute, '/app/**');
  }

  // 4. Serve the CrownQuest: Darbar & Siege Tactical RPG Web App at root '/'
  final gameDir = Directory(Uri(path: 'web/game').toFilePath());
  final gameFallback = File(Uri(path: 'web/game/index.html').toFilePath());
  pod.webServer.addRoute(
    SpaRoute(
      gameDir,
      fallback: gameFallback,
    ),
    '/',
  );

  // 5. Configure cloud storage (ready out-of-the-box for Serverpod Cloud)
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server
  await pod.start();

  // 6. Schedule recurring 1-Day / 7-Day Inactivity Siege Engine via Serverpod FutureCall
  try {
    await pod.futureCalls.cancel('crownquest-siege-sweep');
    await pod.futureCalls
        .callRecurring(identifier: 'crownquest-siege-sweep')
        .every(const Duration(minutes: 15))
        .siege
        .runInactivitySweep();
  } catch (_) {
    // Non-monolith / test modes where futureCall execution is disabled can safely skip
  }
}
