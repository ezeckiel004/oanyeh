import 'dart:async';

import '../../../../core/realtime/socket_client.dart';
import '../../domain/entities/revelation_realtime_event.dart';
import '../mappers/revelation_mapper.dart';

/// Real-time Socket.IO datasource listening to `journey.summary_ready` and
/// `journey.status_changed` on `/realtime` (R1: zero answer content).
class RevelationRealtimeDataSource {
  RevelationRealtimeDataSource({required this.socketClient}) {
    _statusSubscription = socketClient.statusStream.listen(_handleStatusChange);
  }

  static const String subscribeEvent = 'journey.subscribe';
  static const String unsubscribeEvent = 'journey.unsubscribe';
  static const String summaryReadyEvent = 'journey.summary_ready';
  static const String statusChangedEvent = 'journey.status_changed';

  final SocketClient socketClient;
  final StreamController<RevelationRealtimeEvent> _eventsController =
      StreamController<RevelationRealtimeEvent>.broadcast();

  StreamSubscription<SocketConnectionStatus>? _statusSubscription;
  String? _subscribedJourneyId;
  bool _handlersAttached = false;
  bool _disposed = false;

  Stream<RevelationRealtimeEvent> watchRevelationEvents(String journeyId) {
    return _eventsController.stream.where(
      (RevelationRealtimeEvent event) => event.journeyId == journeyId,
    );
  }

  Future<void> subscribe(String journeyId) async {
    if (_disposed || journeyId.isEmpty) {
      return;
    }
    if (_subscribedJourneyId != null && _subscribedJourneyId != journeyId) {
      await unsubscribe(_subscribedJourneyId!);
    }
    _subscribedJourneyId = journeyId;

    final wasAlreadyConnected =
        socketClient.status == SocketConnectionStatus.connected;

    if (socketClient.status == SocketConnectionStatus.disconnected) {
      await socketClient.connect();
    }

    _attachHandlers();

    if (wasAlreadyConnected) {
      await socketClient.emitWithAck(
        subscribeEvent,
        <String, Object?>{'journeyId': journeyId},
      );
    }
  }

  Future<void> unsubscribe(String journeyId) async {
    if (_disposed) {
      return;
    }
    if (_subscribedJourneyId == journeyId) {
      _subscribedJourneyId = null;
    }
    if (socketClient.status == SocketConnectionStatus.connected) {
      await socketClient.emitWithAck(
        unsubscribeEvent,
        <String, Object?>{'journeyId': journeyId},
      );
    }
  }

  void _handleStatusChange(SocketConnectionStatus status) {
    if (_disposed) {
      return;
    }
    if (status == SocketConnectionStatus.connected) {
      _attachHandlers();
      final journeyId = _subscribedJourneyId;
      if (journeyId != null && journeyId.isNotEmpty) {
        unawaited(
          socketClient.emitWithAck(
            subscribeEvent,
            <String, Object?>{'journeyId': journeyId},
          ),
        );
      }
    } else if (status == SocketConnectionStatus.disconnected) {
      _handlersAttached = false;
    }
  }

  void _attachHandlers() {
    if (_handlersAttached ||
        socketClient.status == SocketConnectionStatus.disconnected) {
      return;
    }
    socketClient.off(summaryReadyEvent, _onSummaryReady);
    socketClient.off(statusChangedEvent, _onStatusChanged);

    socketClient.on(summaryReadyEvent, _onSummaryReady);
    socketClient.on(statusChangedEvent, _onStatusChanged);
    _handlersAttached = true;
  }

  void _onSummaryReady(dynamic raw) {
    final event = RevelationMapper.parseSummaryReadyEvent(raw);
    if (event != null && !_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  void _onStatusChanged(dynamic raw) {
    final event = RevelationMapper.parseStatusChangedEvent(raw);
    if (event != null && !_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  Future<void> dispose() async {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _subscribedJourneyId = null;
    socketClient.off(summaryReadyEvent, _onSummaryReady);
    socketClient.off(statusChangedEvent, _onStatusChanged);
    await _statusSubscription?.cancel();
    await _eventsController.close();
  }
}
