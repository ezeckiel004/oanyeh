import 'dart:async';

import '../../../../core/realtime/socket_client.dart';
import '../../domain/entities/journey_realtime_event.dart';
import '../mappers/journey_mapper.dart';

/// Real-time Socket.IO datasource listening to `journey.*` events on `/realtime`
/// (R1: parses only progression counters, reveal triggers, and status changes).
class JourneyRealtimeDataSource {
  JourneyRealtimeDataSource({required this.socketClient}) {
    _statusSubscription = socketClient.statusStream.listen(_handleStatusChange);
  }

  static const String subscribeEvent = 'journey.subscribe';
  static const String unsubscribeEvent = 'journey.unsubscribe';
  static const String partnerAnsweredEvent = 'journey.partner_answered';
  static const String tierRevealedEvent = 'journey.tier_revealed';
  static const String statusChangedEvent = 'journey.status_changed';

  final SocketClient socketClient;
  final StreamController<JourneyRealtimeEvent> _eventsController =
      StreamController<JourneyRealtimeEvent>.broadcast();

  StreamSubscription<SocketConnectionStatus>? _statusSubscription;
  String? _subscribedJourneyId;
  bool _handlersAttached = false;
  bool _disposed = false;

  Stream<JourneyRealtimeEvent> watchJourneyEvents(String journeyId) {
    return _eventsController.stream.where(
      (JourneyRealtimeEvent event) => event.journeyId == journeyId,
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
    socketClient.off(partnerAnsweredEvent, _onPartnerAnswered);
    socketClient.off(tierRevealedEvent, _onTierRevealed);
    socketClient.off(statusChangedEvent, _onStatusChanged);

    socketClient.on(partnerAnsweredEvent, _onPartnerAnswered);
    socketClient.on(tierRevealedEvent, _onTierRevealed);
    socketClient.on(statusChangedEvent, _onStatusChanged);
    _handlersAttached = true;
  }

  void _onPartnerAnswered(dynamic raw) {
    final event = JourneyMapper.parsePartnerAnsweredEvent(raw);
    if (event != null && !_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  void _onTierRevealed(dynamic raw) {
    final event = JourneyMapper.parseTierRevealedEvent(raw);
    if (event != null && !_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  void _onStatusChanged(dynamic raw) {
    final event = JourneyMapper.parseStatusChangedEvent(raw);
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
    socketClient.off(partnerAnsweredEvent, _onPartnerAnswered);
    socketClient.off(tierRevealedEvent, _onTierRevealed);
    socketClient.off(statusChangedEvent, _onStatusChanged);
    await _statusSubscription?.cancel();
    await _eventsController.close();
  }
}
