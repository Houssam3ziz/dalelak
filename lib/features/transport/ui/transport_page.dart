import 'package:flutter/material.dart';

import 'package:dalelak/core/widgets/app_header.dart';
import 'package:dalelak/core/widgets/primary_button.dart';
import 'package:dalelak/l10n/app_localizations.dart';
import 'package:dalelak/core/theme/app_theme.dart';
import 'package:dalelak/core/utils/rtl_utils.dart';

class TransportPage extends StatefulWidget {
  const TransportPage({super.key});

  @override
  State<TransportPage> createState() => _TransportPageState();
}

class _TransportPageState extends State<TransportPage> {
  int _selectedTypeIndex = 0; // 0 = Wheelchair Van, 1 = Standard with Ramp
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
    );
    if (picked != null && mounted) setState(() => _time = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const AppHeader(title: 'Transport'),
      body: SingleChildScrollView(
        padding: RtlUtils.paddingAll(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.wheelchairVan,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: [
                ButtonSegment(
                  value: 0,
                  label: Text(l10n.wheelchairVan),
                  icon: const Icon(Icons.accessible),
                ),
                ButtonSegment(
                  value: 1,
                  label: Text(l10n.standardWithRamp),
                  icon: const Icon(Icons.directions_car),
                ),
              ],
              selected: {_selectedTypeIndex},
              onSelectionChanged: (s) =>
                  setState(() => _selectedTypeIndex = s.first),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _fromController,
              decoration: InputDecoration(
                labelText: l10n.from,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _toController,
              decoration: InputDecoration(
                labelText: l10n.to,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.dateAndTime,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      '${_date.day}/${_date.month}/${_date.year}',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.access_time),
                    label: Text(_time.format(context)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: l10n.quickBookTransport,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
