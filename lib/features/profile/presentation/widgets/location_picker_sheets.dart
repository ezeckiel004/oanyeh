import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/profile_data_providers.dart';
import '../../domain/entities/country_option.dart';

Future<CountryOption?> showCountryPickerSheet({
  required BuildContext context,
  required String selectedCode,
}) {
  return showModalBottomSheet<CountryOption>(
    context: context,
    isScrollControlled: true,
    backgroundColor: OanyehColors.creme,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (BuildContext ctx) {
      return _CountryPickerSheet(selectedCode: selectedCode);
    },
  );
}

Future<CitySuggestion?> showCityPickerSheet({
  required BuildContext context,
  required String countryCode,
  required String initialCity,
}) {
  return showModalBottomSheet<CitySuggestion>(
    context: context,
    isScrollControlled: true,
    backgroundColor: OanyehColors.creme,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (BuildContext ctx) {
      return _CityPickerSheet(
        countryCode: countryCode,
        initialCity: initialCity,
      );
    },
  );
}

class _CountryPickerSheet extends StatefulWidget {
  const _CountryPickerSheet({required this.selectedCode});

  final String selectedCode;

  @override
  State<_CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<_CountryPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CountryOption> get _filteredCountries {
    final normalized = _foldAccents(_query.trim().toLowerCase());
    if (normalized.isEmpty) {
      return kCountriesFr;
    }
    return kCountriesFr.where((CountryOption c) {
      final name = _foldAccents(c.nameFr.toLowerCase());
      final code = c.code.toLowerCase();
      return name.contains(normalized) || code.contains(normalized);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final selected = widget.selectedCode.trim().toUpperCase();
    final items = _filteredCountries;

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: OanyehColors.rose,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.profileCountryPickerTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: OanyehColors.nuit,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('profile_country_search_field'),
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.profileCountrySearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
                onChanged: (String value) {
                  setState(() => _query = value);
                },
              ),
              const SizedBox(height: 12),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Text(
                          l10n.profileCountryEmptyResult,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: OanyehColors.bordeaux,
                          ),
                        ),
                      )
                    : ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (BuildContext context, int index) {
                          final country = items[index];
                          final isSelected = country.code == selected;
                          return ListTile(
                            leading: Text(
                              country.flag,
                              style: const TextStyle(fontSize: 22),
                            ),
                            title: Text(
                              country.nameFr,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: OanyehColors.nuit,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  country.code,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: OanyehColors.bordeaux,
                                  ),
                                ),
                                if (isSelected) ...<Widget>[
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.check_circle,
                                    color: OanyehColors.rubis,
                                  ),
                                ],
                              ],
                            ),
                            onTap: () => Navigator.of(context).pop(country),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CityPickerSheet extends ConsumerStatefulWidget {
  const _CityPickerSheet({
    required this.countryCode,
    required this.initialCity,
  });

  final String countryCode;
  final String initialCity;

  @override
  ConsumerState<_CityPickerSheet> createState() => _CityPickerSheetState();
}

class _CityPickerSheetState extends ConsumerState<_CityPickerSheet> {
  late final TextEditingController _searchController;
  Timer? _debounce;
  bool _isLoading = false;
  List<CitySuggestion> _suggestions = const <CitySuggestion>[];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialCity);
    if (widget.initialCity.trim().length >= 2) {
      Future<void>.microtask(() => _runSearch(widget.initialCity));
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    setState(() {});
    final trimmed = value.trim();
    if (trimmed.length < 2) {
      setState(() {
        _isLoading = false;
        _suggestions = const <CitySuggestion>[];
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _runSearch(trimmed);
    });
  }

  Future<void> _runSearch(String query) async {
    setState(() => _isLoading = true);
    try {
      final service = ref.read(locationLookupServiceProvider);
      final results = await service.searchCities(
        query: query,
        countryCode: widget.countryCode,
      );
      if (!mounted) return;
      setState(() {
        _suggestions = results;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _suggestions = const <CitySuggestion>[];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final rawText = _searchController.text.trim();
    final country = CountryOption.findByCode(widget.countryCode);

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: OanyehColors.rose,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      country != null
                          ? '${l10n.profileCityPickerTitle} (${country.flag} ${country.nameFr})'
                          : l10n.profileCityPickerTitle,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: OanyehColors.nuit,
                      ),
                    ),
                  ),
                  if (widget.initialCity.trim().isNotEmpty)
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(
                          CitySuggestion(
                            name: '',
                            countryCode: widget.countryCode,
                          ),
                        );
                      },
                      child: Text(l10n.profileCityClearAction),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                l10n.profileCitySearchHelper,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: OanyehColors.bordeaux,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('profile_city_search_field'),
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.profileCitySearchHint,
                  prefixIcon: const Icon(Icons.location_city),
                  suffixIcon: _isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : (rawText.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                _onQueryChanged('');
                              },
                            )
                          : null),
                ),
                onChanged: _onQueryChanged,
              ),
              const SizedBox(height: 10),
              if (rawText.isNotEmpty)
                ListTile(
                  key: const Key('profile_city_use_custom_tile'),
                  leading: const Icon(Icons.check, color: OanyehColors.rubis),
                  title: Text(
                    l10n.profileCityUseCustom(rawText),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: OanyehColors.rubis,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop(
                      CitySuggestion(
                        name: rawText,
                        countryCode: widget.countryCode,
                      ),
                    );
                  },
                ),
              Expanded(
                child: _suggestions.isEmpty && !_isLoading && rawText.length >= 2
                    ? Center(
                        child: Text(
                          l10n.profileCityEmptyResult,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: OanyehColors.bordeaux,
                          ),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _suggestions.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (BuildContext context, int index) {
                          final item = _suggestions[index];
                          return ListTile(
                            leading: const Icon(
                              Icons.place_outlined,
                              color: OanyehColors.bordeaux,
                            ),
                            title: Text(
                              item.name,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: OanyehColors.nuit,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: item.region != null
                                ? Text(
                                    item.region!,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: OanyehColors.bordeaux,
                                    ),
                                  )
                                : null,
                            onTap: () => Navigator.of(context).pop(item),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _foldAccents(String input) {
  const Map<String, String> map = <String, String>{
    'à': 'a',
    'â': 'a',
    'ä': 'a',
    'é': 'e',
    'è': 'e',
    'ê': 'e',
    'ë': 'e',
    'î': 'i',
    'ï': 'i',
    'ô': 'o',
    'ö': 'o',
    'ù': 'u',
    'û': 'u',
    'ü': 'u',
    'ç': 'c',
    'ÿ': 'y',
  };
  final buffer = StringBuffer();
  for (final rune in input.runes) {
    final ch = String.fromCharCode(rune);
    buffer.write(map[ch] ?? ch);
  }
  return buffer.toString();
}
