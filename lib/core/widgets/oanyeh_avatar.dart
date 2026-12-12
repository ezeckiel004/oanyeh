import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core_providers.dart';
import '../theme/oanyeh_colors.dart';

/// Displays an authenticated OANYEH avatar image (resolved with Bearer JWT)
/// when [avatarUrl] is present, with a graceful gradient + initials fallback.
class OanyehAvatar extends ConsumerStatefulWidget {
  const OanyehAvatar({
    required this.initials,
    this.avatarUrl,
    this.radius = 26,
    this.muted = false,
    this.borderColor = OanyehColors.orDoux,
    this.borderWidth = 1.5,
    super.key,
  });

  final String initials;
  final String? avatarUrl;
  final double radius;
  final bool muted;
  final Color borderColor;
  final double borderWidth;

  static const int _maxCacheEntries = 80;
  static final Map<String, Uint8List> _bytesCache = <String, Uint8List>{};

  /// Clears cached bytes when the current user uploads or deletes their photo.
  static void clearCacheForUser(String userId) {
    final lower = userId.trim().toLowerCase();
    _bytesCache.removeWhere((String key, _) => key.toLowerCase().contains(lower));
  }

  @override
  ConsumerState<OanyehAvatar> createState() => _OanyehAvatarState();
}

class _OanyehAvatarState extends ConsumerState<OanyehAvatar> {
  Uint8List? _bytes;
  int _fetchVersion = 0;

  @override
  void initState() {
    super.initState();
    _syncAvatar();
  }

  @override
  void didUpdateWidget(covariant OanyehAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.avatarUrl != widget.avatarUrl) {
      _syncAvatar();
    }
  }

  void _syncAvatar() {
    final url = widget.avatarUrl?.trim() ?? '';
    if (url.isEmpty) {
      _fetchVersion++;
      if (_bytes != null) {
        setState(() => _bytes = null);
      }
      return;
    }

    final cached = OanyehAvatar._bytesCache[url];
    if (cached != null) {
      _bytes = cached;
      return;
    }

    _bytes = null;
    final version = ++_fetchVersion;
    unawaited(_loadRemoteBytes(url, version));
  }

  Future<void> _loadRemoteBytes(String rawUrl, int version) async {
    try {
      final dioClient = ref.read(dioClientProvider);
      final resolvedUrl = _resolveUrl(rawUrl, dioClient.dio.options.baseUrl);
      final response = await dioClient.dio.get<List<int>>(
        resolvedUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      final rawData = response.data;
      if (rawData == null || rawData.isEmpty) {
        return;
      }
      final bytes = Uint8List.fromList(rawData);
      if (OanyehAvatar._bytesCache.length >= OanyehAvatar._maxCacheEntries) {
        OanyehAvatar._bytesCache.remove(OanyehAvatar._bytesCache.keys.first);
      }
      OanyehAvatar._bytesCache[rawUrl] = bytes;
      if (mounted && version == _fetchVersion) {
        setState(() => _bytes = bytes);
      }
    } catch (_) {
      // Fallback silently to initials circle when network or auth is unavailable.
    }
  }

  static String _resolveUrl(String rawUrl, String baseUrl) {
    if (rawUrl.startsWith('http://') || rawUrl.startsWith('https://')) {
      return rawUrl;
    }
    if (baseUrl.isEmpty) {
      return rawUrl;
    }
    return Uri.parse(baseUrl).resolve(rawUrl).toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = widget.radius * 2;
    final fontSize = widget.radius >= 34
        ? 24.0
        : widget.radius >= 24
            ? 18.0
            : 15.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: widget.muted ? null : OanyehColors.immersiveGradient,
        color: widget.muted ? OanyehColors.rose.withValues(alpha: 0.45) : null,
        border: Border.all(
          color: widget.borderColor,
          width: widget.borderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: _bytes != null
          ? Image.memory(
              _bytes!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _buildInitials(theme, fontSize),
            )
          : _buildInitials(theme, fontSize),
    );
  }

  Widget _buildInitials(ThemeData theme, double fontSize) {
    return Text(
      widget.initials,
      style: theme.textTheme.titleLarge?.copyWith(
        fontSize: fontSize,
        color: widget.muted ? OanyehColors.nuit : OanyehColors.creme,
      ),
    );
  }
}
