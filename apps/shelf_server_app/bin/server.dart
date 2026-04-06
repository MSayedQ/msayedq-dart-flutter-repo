import 'dart:io';

import 'package:core/core.dart';
import 'package:shelf_server_app/server.dart';
import 'package:shelf_server_app/services/in_memory_store.dart';

Future<void> main(List<String> args) async {
  final env = Platform.environment;
  final config = AppConfig.fromEnvironment(env);
  final log = AppLogger('shelf');
  final port = int.tryParse(env['PORT'] ?? AppConstants.defaultShelfPort) ?? 8083;

  final store = InMemoryStore();
  final server = await startServer(store, log, port: port);

  log.info(
    'Shelf listening',
    'http://${server.address.host}:${server.port} (${config.environment})',
  );
}
