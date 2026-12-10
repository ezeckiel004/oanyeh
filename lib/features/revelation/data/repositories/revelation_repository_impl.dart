import 'package:oanyeh_api/oanyeh_api.dart' as api;

import '../../domain/entities/revelation_entities.dart';
import '../../domain/entities/revelation_enums.dart';
import '../../domain/entities/revelation_realtime_event.dart';
import '../../domain/repositories/revelation_repository.dart';
import '../datasources/revelation_realtime_datasource.dart';
import '../datasources/revelation_remote_datasource.dart';
import '../mappers/revelation_mapper.dart';

/// Concrete [RevelationRepository] backed by REST [RevelationRemoteDataSource]
/// and Socket.IO [RevelationRealtimeDataSource].
class RevelationRepositoryImpl implements RevelationRepository {
  RevelationRepositoryImpl({
    required this.remoteDataSource,
    required this.realtimeDataSource,
  });

  final RevelationRemoteDataSource remoteDataSource;
  final RevelationRealtimeDataSource realtimeDataSource;

  @override
  Future<TierRevelation> getTierRevelation({
    required String journeyId,
    required int tierNumber,
  }) async {
    final json = await remoteDataSource.getTierRevelationRaw(
      journeyId: journeyId,
      tierNumber: tierNumber,
    );
    return RevelationMapper.tierRevelationFromJson(json);
  }

  @override
  Future<TierSummary> getTierSummary({
    required String journeyId,
    required int tierNumber,
  }) async {
    final dto = await remoteDataSource.getTierSummary(
      journeyId: journeyId,
      tierNumber: tierNumber,
    );
    return RevelationMapper.toTierSummary(dto);
  }

  @override
  Future<RevelationParticipants?> getParticipants(String journeyId) async {
    final profileFuture = remoteDataSource.getMyProfileSafe();
    final journeyFuture = remoteDataSource.getJourneyDetailSafe(journeyId);

    final api.MyProfileResponse? profile = await profileFuture;
    final api.JourneyDetailResponse? journey = await journeyFuture;

    if (profile == null && journey == null) {
      return null;
    }

    return RevelationParticipants(
      myDisplayName: profile?.displayName,
      partnerDisplayName: journey?.partner.displayName,
      journeyStatus: journey == null
          ? RevelationJourneyStatus.active
          : RevelationMapper.mapJourneyStatus(journey.status),
    );
  }

  @override
  Future<void> subscribeToJourney(String journeyId) {
    return realtimeDataSource.subscribe(journeyId);
  }

  @override
  Future<void> unsubscribeFromJourney(String journeyId) {
    return realtimeDataSource.unsubscribe(journeyId);
  }

  @override
  Stream<RevelationRealtimeEvent> watchRevelationEvents(String journeyId) {
    return realtimeDataSource.watchRevelationEvents(journeyId);
  }
}
