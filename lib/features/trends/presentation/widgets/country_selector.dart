import 'package:flutter/material.dart';

import '../../data/models/country_model.dart';

class CountrySelector extends StatelessWidget {
  final List<Country> countries;
  final String? selectedCode;
  final ValueChanged<String> onSelected;

  const CountrySelector({
    super.key,
    required this.countries,
    required this.selectedCode,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: countries.map((country) {
        final isSelected = country.code == selectedCode;
        return ChoiceChip(
          label: Text('${country.flag} ${country.name}'),
          selected: isSelected,
          onSelected: (_) => onSelected(country.code),
        );
      }).toList(),
    );
  }
}
