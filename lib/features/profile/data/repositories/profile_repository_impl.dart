import 'dart:typed_data';

import '../../domain/entities/reference_item.dart';
import '../../domain/entities/upsert_profile_input.dart';
import '../../domain/entities/user_consent.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../mappers/profile_mapper.dart';

/// Concrete [ProfileRepository] backed by [ProfileRemoteDataSource].
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({required this.remoteDataSource});

  final ProfileRemoteDataSource remoteDataSource;

  @override
  Future<ProfileReferenceData> getReferenceData() async {
    final dto = await remoteDataSource.getReferenceData();
    return ProfileMapper.toReferenceData(dto);
  }

  @override
  Future<UserProfile?> getMyProfile() async {
    final dto = await remoteDataSource.getMyProfile();
    if (dto == null) {
      return null;
    }
    return ProfileMapper.toUserProfile(dto);
  }

  @override
  Future<UserProfile> upsertMyProfile(UpsertProfileInput input) async {
    final request = ProfileMapper.toUpsertProfileRequest(input);
    final dto = await remoteDataSource.upsertMyProfile(request);
    return ProfileMapper.toUserProfile(dto);
  }

  @override
  Future<String> uploadAvatar(Uint8List bytes, String filename) {
    return remoteDataSource.uploadAvatar(bytes, filename);
  }

  @override
  Future<void> deleteAvatar() {
    return remoteDataSource.deleteAvatar();
  }

  @override
  Future<List<UserConsent>> listConsents() async {
    final dto = await remoteDataSource.listConsents();
    return dto.items.map(ProfileMapper.toUserConsent).toList(growable: false);
  }

  @override
  Future<UserConsent> recordConsent(RecordConsentInput input) async {
    final request = ProfileMapper.toRecordConsentRequest(input);
    final dto = await remoteDataSource.recordConsent(request);
    return ProfileMapper.toUserConsent(dto);
  }
}
