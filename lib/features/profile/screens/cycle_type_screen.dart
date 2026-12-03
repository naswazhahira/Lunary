import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/cycle_provider.dart';
import '../../../core/routing/app_navigation.dart';
import '../../../core/services/cycle_settings.dart';
import '../../../core/localization/app_strings.dart';
import '../../reports/screens/cycle_report_screen.dart';
import '../../reports/widgets/report_widgets.dart';

const Color _okColor = Color(0xFF3AB795);
const Color _warnColor = Color(0xFFF0A868);
const Color _noDataColor = Color(0xFF9CA3AF);

/// Fungsi penerjemah yang dikirim ke pembuat info (fungsi di luar class tidak punya context).
typedef _Tr = String Function(String key, [Map<String, String>? args]);

/// Data untuk bar rentang (posisi nilai pengguna terhadap rentang umum).
class _RangeData {
  final double value;
  final double min;
  final double max;
  final double typicalStart;
  final double typicalEnd;

  const _RangeData({
    required this.value,
    required this.min,
    required this.max,
    required this.typicalStart,
    required this.typicalEnd,
  });
}

class _TypeInfo {
  final String title;
  final String label;
  final String desc;
  final Color color;
  final IconData icon;
  final _RangeData? range;

  /// Teks tombol di bawah deskripsi (mis. "Log your period in Calendar").
  final String? actionLabel;

  const _TypeInfo({
    required this.title,
    required this.label,
    required this.desc,
    required this.color,
    required this.icon,
    this.range,
    this.actionLabel,
  });

  bool get hasData => color != _noDataColor;
}

_TypeInfo _cycleLengthInfo(double? avg, _Tr t) {
  final title = t('rep_cycle_length');

  if (avg == null) {
    return _TypeInfo(
      title: title,
      label: t('no_data_yet'),
      desc: t('ct_cl_none_desc'),
      color: _noDataColor,
      icon: Icons.autorenew_rounded,
      actionLabel: t('ct_log_action'),
    );
  }

  final v = formatNumber(avg);
  final range = _RangeData(value: avg, min: 15, max: 45, typicalStart: 21, typicalEnd: 35);

  if (avg < 21) {
    return _TypeInfo(
      title: title,
      label: t('ct_label_short'),
      desc: t('ct_cl_short_desc', {'v': v}),
      color: _warnColor,
      icon: Icons.autorenew_rounded,
      range: range,
    );
  }
  if (avg > 35) {
    return _TypeInfo(
      title: title,
      label: t('ct_label_long'),
      desc: t('ct_cl_long_desc', {'v': v}),
      color: _warnColor,
      icon: Icons.autorenew_rounded,
      range: range,
    );
  }
  return _TypeInfo(
    title: title,
    label: t('ct_label_typical'),
    desc: t('ct_cl_typ_desc', {'v': v}),
    color: _okColor,
    icon: Icons.autorenew_rounded,
    range: range,
  );
}

_TypeInfo _regularityInfo(List<int> lengths, _Tr t) {
  final title = t('ct_regularity');

  if (lengths.length >= 3) {
    final variation = CycleStats.maxOf(lengths) - CycleStats.minOf(lengths);
    final range = _RangeData(
      value: variation.toDouble(),
      min: 0,
      max: 14,
      typicalStart: 0,
      typicalEnd: 7,
    );

    if (variation <= 7) {
      return _TypeInfo(
        title: title,
        label: t('ct_label_regular'),
        desc: t(variation == 1 ? 'ct_reg_ok_one' : 'ct_reg_ok_many', {'n': '$variation'}),
        color: _okColor,
        icon: Icons.timeline_rounded,
        range: range,
      );
    }
    return _TypeInfo(
      title: title,
      label: t('ct_label_irregular'),
      desc: t('ct_reg_irr_desc', {'n': '$variation'}),
      color: _warnColor,
      icon: Icons.timeline_rounded,
      range: range,
    );
  }

  if (CycleSettings.irregularCycle) {
    return _TypeInfo(
      title: title,
      label: t('ct_label_irregular'),
      desc: t('ct_reg_told_desc'),
      color: _warnColor,
      icon: Icons.timeline_rounded,
      actionLabel: t('ct_log_action'),
    );
  }

  return _TypeInfo(
    title: title,
    label: t('ct_label_not_enough'),
    desc: t('ct_reg_none_desc'),
    color: _noDataColor,
    icon: Icons.timeline_rounded,
    actionLabel: t('ct_log_action'),
  );
}

_TypeInfo _periodLengthInfo(double? avg, _Tr t) {
  final title = t('ct_period_duration');

  if (avg == null) {
    return _TypeInfo(
      title: title,
      label: t('no_data_yet'),
      desc: t('ct_pd_none_desc'),
      color: _noDataColor,
      icon: Icons.water_drop_outlined,
      actionLabel: t('ct_log_action'),
    );
  }

  final v = formatNumber(avg);
  final range = _RangeData(value: avg, min: 1, max: 10, typicalStart: 3, typicalEnd: 7);

  if (avg < 3) {
    return _TypeInfo(
      title: title,
      label: t('ct_label_short'),
      desc: t('ct_pd_short_desc', {'v': v}),
      color: _warnColor,
      icon: Icons.water_drop_outlined,
      range: range,
    );
  }
  if (avg > 7) {
    return _TypeInfo(
      title: title,
      label: t('ct_label_long'),
      desc: t('ct_pd_long_desc', {'v': v}),
      color: _warnColor,
      icon: Icons.water_drop_outlined,
      range: range,
    );
  }
  return _TypeInfo(
    title: title,
    label: t('ct_label_typical'),
    desc: t('ct_pd_typ_desc', {'v': v}),
    color: _okColor,
    icon: Icons.water_drop_outlined,
    range: range,
  );
}

class CycleTypeScreen extends StatelessWidget {
  const CycleTypeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cycle = context.watch<CycleProvider>();
    // Supaya layar digambar ulang saat tema berganti
    context.watchTheme();

    String t(String key, [Map<String, String>? args]) => context.tr(key, args);

    final stats = CycleStats.from(cycle.loggedPeriodDates);

    final hasCycles = stats.cycleLengths.isNotEmpty;
    final hasPeriods = stats.periodLengths.isNotEmpty;

    final double? avgCycle = hasCycles
        ? CycleStats.average(stats.cycleLengths)
        : CycleSettings.cycleLength?.toDouble();
    final double? avgPeriod = hasPeriods
        ? CycleStats.average(stats.periodLengths)
        : CycleSettings.periodLength?.toDouble();

    final infos = [
      _cycleLengthInfo(avgCycle, t),
      _regularityInfo(stats.cycleLengths, t),
      _periodLengthInfo(avgPeriod, t),
    ];

    // Hanya item yang punya data yang dihitung, supaya item "belum ada data"
    // tidak dianggap sebagai variasi.
    final withData = infos.where((i) => i.hasData).toList();
    final hasAny = withData.isNotEmpty;
    final allGood = hasAny && withData.every((i) => i.color == _okColor);
    final missingSome = withData.length < infos.length;

    String source;
    if (hasCycles) {
      final n = stats.cycleLengths.length;
      source = t(n == 1 ? 'ct_src_cycles_one' : 'ct_src_cycles_many', {'n': '$n'});
    } else if (hasAny) {
      source = t('ct_src_survey');
    } else {
      source = t('no_data_yet');
    }

    return ReportScaffold(
      title: t('ct_screen_title'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummary(context, infos, allGood, hasAny, missingSome, source),
          ...infos.map((i) => _buildTile(context, i)),
          _buildGuide(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              t('ct_disclaimer'),
              style: const TextStyle(fontSize: 11.5, color: Colors.grey, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary(
      BuildContext context,
      List<_TypeInfo> infos,
      bool allGood,
      bool hasAny,
      bool missingSome,
      String source,
      ) {
    final String headline;
    final String sub;

    if (!hasAny) {
      headline = context.tr('ct_head_none');
      sub = context.tr('ct_sub_none');
    } else if (allGood) {
      headline = context.tr('ct_head_good');
      sub = missingSome ? context.tr('ct_sub_good_more') : context.tr('ct_sub_good');
    } else {
      headline = context.tr('ct_head_var');
      sub = context.tr('ct_sub_var');
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.category_outlined, color: AppColors.primaryPurple, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  headline,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.darkText),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            sub,
            style: const TextStyle(fontSize: 13, color: AppColors.darkerSubText, height: 1.4),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: infos.map((i) => _badge(i.label, i.color)).toList(),
          ),
          const SizedBox(height: 12),
          Text(source, style: const TextStyle(fontSize: 11.5, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color, height: 1.0),
      ),
    );
  }

  Widget _buildTile(BuildContext context, _TypeInfo info) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: info.color.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(info.icon, color: info.color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        info.title,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.darkText),
                      ),
                    ),
                    _badge(info.label, info.color),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  info.desc,
                  style: const TextStyle(
                      fontSize: 12.5, color: AppColors.darkerSubText, height: 1.45),
                ),
                if (info.range != null) ...[
                  const SizedBox(height: 14),
                  _RangeBar(data: info.range!, color: info.color),
                ],
                if (info.actionLabel != null) ...[
                  const SizedBox(height: 10),
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => handleAppNavTap(context, AppNavTab.calendar),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            info.actionLabel!,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(Icons.chevron_right_rounded,
                              size: 18, color: AppColors.primaryPurple),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuide(BuildContext context) {
    final items = [
      [context.tr('ct_g1_t'), context.tr('ct_g1_d')],
      [context.tr('ct_g2_t'), context.tr('ct_g2_d')],
      [context.tr('ct_g3_t'), context.tr('ct_g3_d')],
      [context.tr('ct_g4_t'), context.tr('ct_g4_d')],
      [context.tr('ct_g5_t'), context.tr('ct_g5_d')],
      [context.tr('ct_g6_t'), context.tr('ct_g6_d')],
    ];

    return ReportCard(
      title: context.tr('ct_guide_title'),
      subtitle: context.tr('ct_guide_sub'),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 3,
                    margin: const EdgeInsets.only(right: 10),
                    color: AppColors.primaryPink,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          items[i][0],
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.darkText),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          items[i][1],
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.darkerSubText, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (i != items.length - 1) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

/// Bar kecil: rentang skala, zona umum (hijau), dan penanda posisi nilai pengguna.
class _RangeBar extends StatelessWidget {
  final _RangeData data;
  final Color color;

  const _RangeBar({Key? key, required this.data, required this.color}) : super(key: key);

  String _n(double v) => formatNumber(v);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            double pos(double v) =>
                ((v - data.min) / (data.max - data.min)).clamp(0.0, 1.0) * width;

            final zoneLeft = pos(data.typicalStart);
            final zoneWidth = pos(data.typicalEnd) - zoneLeft;
            const markerSize = 16.0;
            final markerLeft = (pos(data.value) - markerSize / 2)
                .clamp(0.0, width - markerSize)
                .toDouble();

            return SizedBox(
              height: markerSize,
              width: width,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 5,
                    height: 6,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDEAF5),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  Positioned(
                    left: zoneLeft,
                    width: zoneWidth,
                    top: 5,
                    height: 6,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _okColor.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  Positioned(
                    left: markerLeft,
                    top: 0,
                    child: Container(
                      width: markerSize,
                      height: markerSize,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_n(data.min), style: const TextStyle(fontSize: 10.5, color: Colors.grey)),
            Text(
              context.tr('ct_typical_range', {
                'a': _n(data.typicalStart),
                'b': _n(data.typicalEnd),
              }),
              style: const TextStyle(fontSize: 10.5, color: _okColor, fontWeight: FontWeight.w600),
            ),
            Text('${_n(data.max)}+', style: const TextStyle(fontSize: 10.5, color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}