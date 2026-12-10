import '../../../../core/error/app_failure.dart';
import '../../domain/entities/journey_entities.dart';
import '../../domain/entities/journey_realtime_event.dart';
import '../../domain/repositories/journey_repository.dart';
import '../datasources/journey_realtime_datasource.dart';
import '../datasources/journey_remote_datasource.dart';
import '../mappers/journey_mapper.dart';

/// Concrete [JourneyRepository] backed by REST [JourneyRemoteDataSource] and
/// Socket.IO [JourneyRealtimeDataSource].
class JourneyRepositoryImpl implements JourneyRepository {
  JourneyRepositoryImpl({
    required this.remoteDataSource,
    required this.realtimeDataSource,
  });

  final JourneyRemoteDataSource remoteDataSource;
  final JourneyRealtimeDataSource realtimeDataSource;

  @override
  Future<JourneyListPage> listJourneys({
    int page = 1,
    int limit = 20,
  }) async {
    final json =
        await remoteDataSource.listMyJourneysRaw(page: page, limit: limit);
    return JourneyMapper.journeyListPageFromJson(json);
  }

  @override
  Future<JourneyDetail> getJourneyByMatch(String matchId) async {
    final json = await remoteDataSource.getJourneyByMatchRaw(matchId);
    return JourneyMapper.journeyDetailFromJson(json);
  }

  @override
  Future<JourneyDetail> getJourneyDetail(String journeyId) async {
    final json = await remoteDataSource.getJourneyDetailRaw(journeyId);
    return JourneyMapper.journeyDetailFromJson(json);
  }

  @override
  Future<TierDetail> getTierDetail({
    required String journeyId,
    required int tierNumber,
  }) async {
    final json = await remoteDataSource.getTierDetailRaw(
      journeyId: journeyId,
      tierNumber: tierNumber,
    );
    return JourneyMapper.tierDetailFromJson(json);
  }

  @override
  Future<SubmitAnswerOutcome> submitAnswer(SubmitAnswerInput input) async {
    final json = await remoteDataSource.submitAnswerRaw(
      journeyId: input.journeyId,
      tierNumber: input.tierNumber,
      journeyQuestionId: input.journeyQuestionId,
      payload: JourneyMapper.submitAnswerPayloadFromInput(input),
    );
    return JourneyMapper.submitAnswerOutcomeFromJson(json);
  }

  @override
  Future<JourneyMyIdentity?> getMyIdentity() async {
    try {
      final dto = await remoteDataSource.getMyProfile();
      if (dto == null) {
        return null;
      }
      return JourneyMapper.toMyIdentity(dto);
    } on AppFailure {
      return null;
    }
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
  Stream<JourneyRealtimeEvent> watchJourneyEvents(String journeyId) {
    return realtimeDataSource.watchJourneyEvents(journeyId);
  }
}
