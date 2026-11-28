import 'dart:async';

import 'package:socket_io_client/socket_io_client.dart' as io;

import '../../app/config/env.dart';
import '../storage/secure_token_storage.dart';

enum SocketConnectionStatus { disconnected, connecting, connected }

/// Authenticated Socket.IO wrapper for `/realtime` (R7: token sent via `auth`,
/// never via URL query parameters).
class SocketClient {
  SocketClient({
    required this.tokenStorage,
    String? baseUrl,
  }) : _baseUrl = baseUrl ?? EnvConfig.wsBaseUrl;

  final TokenStorage tokenStorage;
  final String _baseUrl;

  final StreamController<SocketConnectionStatus> _statusController =
      StreamController<SocketConnectionStatus>.broadcast();

  io.Socket? _socket;
  SocketConnectionStatus _status = SocketConnectionStatus.disconnected;

  SocketConnectionStatus get status => _status;

  Stream<SocketConnectionStatus> get statusStream => _statusController.stream;

  Future<void> connect() async {
    final token = await tokenStorage.readAccessToken();
    if (token == null || token.isEmpty) {
      return;
    }

    disconnect();
    _setStatus(SocketConnectionStatus.connecting);

    final normalizedBase = _baseUrl.endsWith('/')
        ? _baseUrl.substring(0, _baseUrl.length - 1)
        : _baseUrl;

    final socket = io.io(
      '$normalizedBase/realtime',
      io.OptionBuilder()
          .setTransports(<String>['websocket'])
          .disableAutoConnect()
          .enableReconnection()
          .setAuth(<String, dynamic>{'token': token})
          .build(),
    );

    socket.onConnect((_) => _setStatus(SocketConnectionStatus.connected));
    socket.onDisconnect((_) => _setStatus(SocketConnectionStatus.disconnected));
    socket.onConnectError((_) => _setStatus(SocketConnectionStatus.disconnected));

    _socket = socket;
    socket.connect();
  }

  void on(String event, void Function(dynamic data) handler) {
    _socket?.on(event, handler);
  }

  void off(String event, [void Function(dynamic data)? handler]) {
    if (handler == null) {
      _socket?.off(event);
    } else {
      _socket?.off(event, handler);
    }
  }

  void emit(String event, [dynamic data]) {
    _socket?.emit(event, data);
  }

  Future<dynamic> emitWithAck(String event, dynamic data) {
    final socket = _socket;
    if (socket == null) {
      return Future<dynamic>.value(
        const <String, Object?>{'ok': false, 'errorCode': 'DISCONNECTED'},
      );
    }

    final completer = Completer<dynamic>();
    socket.emitWithAck(
      event,
      data,
      ack: (dynamic response) {
        if (!completer.isCompleted) {
          completer.complete(response);
        }
      },
    );
    return completer.future;
  }

  void disconnect() {
    _socket?.dispose();
    _socket = null;
    _setStatus(SocketConnectionStatus.disconnected);
  }

  Future<void> dispose() async {
    disconnect();
    await _statusController.close();
  }

  void _setStatus(SocketConnectionStatus next) {
    if (_status == next) {
      return;
    }
    _status = next;
    if (!_statusController.isClosed) {
      _statusController.add(next);
    }
  }
}
