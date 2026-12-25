import 'dart:io';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';
import 'src/web/routes/app_config_route.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Serve all files in the web/static relative directory under /web.
  // These are used by the default web page.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  // Fast web client: one small HTML file (~31 KB) served as the default
  // page so the arena opens instantly on phones. It talks to the same
  // quiz endpoints as the Flutter app, which stays available at
  // /index.html (and on mobile). Flutter web is ~10 MB uncompressed
  // (CanvasKit + app JS), which reads as "not opening" on slow networks.
  final liteIndex = File(Uri(path: 'web/lite/index.html').toFilePath());
  if (appDir.existsSync() && liteIndex.existsSync()) {
    // Fast client at the root; Flutter build files under their own paths
    // (/index.html opens the Flutter app). Plain static serving instead
    // of FlutterRoute, whose SPA fallback would shadow the root page.
    // Same private/no-cache headers FlutterRoute uses by default.
    // Fast client at exactly '/'. The mount path is empty because the
    // route's own path is '/' (mounting at '/' would double the slash
    // and never match, leaving the Flutter index in charge of root).
    pod.webServer.addRoute(StaticRoute.file(liteIndex), '');
    pod.webServer.addRoute(StaticRoute.file(liteIndex), '/lite');
    pod.webServer.addRoute(
      StaticRoute.directory(
        appDir,
        cacheControlFactory: StaticRoute.privateNoCache(),
      ),
      '/',
    );
  } else if (appDir.existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        // If building the Flutter app with WASM, set the below parameter to
        // true and add the --wasm flag to the flutter build command.
        enableWasmHeaders: false,
      ),
      '/',
    );
  } else if (liteIndex.existsSync()) {
    // No Flutter build present: the fast client alone is the whole site.
    pod.webServer.addRoute(StaticRoute.file(liteIndex), '/');
    pod.webServer.addRoute(StaticRoute.file(liteIndex), '/**');
  } else {
    // If the flutter web app has not been built, serve the build app page.
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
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

  // Start the server.
  await pod.start();
}
