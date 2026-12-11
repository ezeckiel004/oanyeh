import '../../../../core/error/app_failure.dart';
import '../../domain/entities/daily_suggestion.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_policy.dart';
import '../../domain/entities/discovery_reference_labels.dart';
import '../../domain/entities/match_entities.dart';
import '../../domain/repositories/discovery_repository.dart';
import '../datasources/discovery_remote_datasource.dart';
import '../mappers/discovery_mapper.dart';

/// Concrete [DiscoveryRepository] backed by [DiscoveryRemoteDataSource].
class DiscoveryRepositoryImpl implements DiscoveryRepository {
  DiscoveryRepositoryImpl({required this.remoteDataSource});

  final DiscoveryRemoteDataSource remoteDataSource;

  @override
  Future<DailySuggestionsPage> getDailySuggestions({
    int page = 1,
    int limit = 20,
    DiscoveryLocationMode locationMode = DiscoveryLocationMode.country,
    int? radiusKm,
  }) async {
    final effectiveRadius = locationMode == DiscoveryLocationMode.radius
        ? DiscoveryPolicy.clampRadiusKm(
            radiusKm ?? DiscoveryPolicy.defaultRadiusKm,
          )
        : null;

    final dto = await remoteDataSource.getDailySuggestions(
      page: page,
      limit: limit,
      locationMode: DiscoveryMapper.toApiLocationMode(locationMode),
      radiusKm: effectiveRadius,
    );
    return DiscoveryMapper.toDailySuggestionsPage(dto);
  }

  @override
  Future<DecisionOutcome> submitDecision(SubmitDecisionInput input) async {
    final request = DiscoveryMapper.toSubmitDecisionRequest(input);
    final dto = await remoteDataSource.submitDecision(request);
    return DiscoveryMapper.toDecisionOutcome(dto);
  }

  @override
  Future<MatchListPage> listMatches({
    int page = 1,
    int limit = 20,
  }) async {
    final dto = await remoteDataSource.listMatches(page: page, limit: limit);
    return DiscoveryMapper.toMatchListPage(dto);
  }

  @override
  Future<List<IncomingInterestItem>> getIncomingInterests() async {
    final rawItems = await remoteDataSource.getIncomingInterests();
    return rawItems
        .map(DiscoveryMapper.mapIncomingInterestJson)
        .toList(growable: false);
  }

  @override
  Future<void> unmatch(String matchId) {
    return remoteDataSource.unmatch(matchId);
  }

  @override
  Future<DiscoveryRelationshipMode?> getMyRelationshipMode() async {
    try {
      final profile = await remoteDataSource.getMyProfile();
      if (profile == null) {
        return null;
      }
      return DiscoveryMapper.mapRelationshipMode(profile.relationshipMode);
    } on AppFailure {
      return null;
    }
  }

  @override
  Future<DiscoveryReferenceLabels> getReferenceLabels() async {
    try {
      final dto = await remoteDataSource.getReferenceData();
      return DiscoveryMapper.toReferenceLabels(dto);
    } on AppFailure {
      return const DiscoveryReferenceLabels();
    }
  }
}
