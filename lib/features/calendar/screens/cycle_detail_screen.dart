import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/routing/route_paths.dart';
import '../../../core/providers/cycle_provider.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/painters/cycle_phase_ring_painter.dart';
import '../../../core/painters/mini_line_chart_painter.dart';


class CycleDetailScreen extends StatelessWidget {
  const CycleDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cycle = context.watch<CycleProvider>();
    // Supaya layar digambar ulang saat tema berganti
    context.watchTheme();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPhaseSummaryCard(context, cycle),
                      const SizedBox(height: 20),
                      _buildSymptomPredictionCard(context),
                      const SizedBox(height: 20),
                      _buildFertilityCard(context, cycle),
                      const SizedBox(height: 20),
                      _buildHormonalCard(context, cycle),
                      const SizedBox(height: 20),
                      _buildLifestyleCard(context, cycle),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(RoutePaths.calendar);
              }
            },
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.darkText),
          ),
          Expanded(
            child: Text(
              context.tr('cycle_insights'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildPhaseSummaryCard(BuildContext context, CycleProvider cycle) {
    final dayText = context.tr('day_n', {'n': '${cycle.currentCycleDay}'});
    final phaseText = context.phaseLabel(cycle.currentPhase);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppColors.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$dayText - $phaseText',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            cycle.daysUntilNextPeriod != null
                ? context.tr('days_before_next_period', {'n': '${cycle.daysUntilNextPeriod}'})
                : context.tr('log_first_period'),
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.darkerSubText,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: SizedBox(
              width: 220,
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(220, 220),
                    painter: CyclePhaseRingPainter(
                      periodFraction: cycle.periodFraction,
                      follicularFraction: cycle.follicularFraction,
                      fertileFraction: cycle.fertileFraction,
                      lutealFraction: cycle.lutealFraction,
                      todayProgress: cycle.todayCycleProgress,
                      ovulationProgress: cycle.ovulationCycleProgress,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        dayText,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        phaseText,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.darkerSubText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Warna legenda sama dengan warna cincin (CyclePhaseRingPainter)
          Wrap(
            spacing: 14,
            runSpacing: 8,
            children: [
              _RingLegendDot(color: AppColors.period, label: context.tr('legend_period')),
              _RingLegendDot(color: AppColors.primaryPurple, label: context.tr('ring_follicular')),
              _RingLegendDot(color: AppColors.ringFertile, label: context.tr('ring_fertile_window')),
              _RingLegendDot(color: AppColors.ringLuteal, label: context.tr('ring_luteal')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomPredictionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppColors.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 8, color: AppColors.primaryPink),
              const SizedBox(width: 8),
              Text(
                context.tr('symptom_prediction'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            context.tr('symptom_prediction_body'),
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.darkerSubText,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          _buildSymptomRow(Icons.spa_outlined, context.tr('symptom_dry_hair')),
          const SizedBox(height: 12),
          _buildSymptomRow(Icons.battery_2_bar_rounded, context.tr('symptom_tired')),
        ],
      ),
    );
  }

  Widget _buildSymptomRow(IconData icon, String label) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primaryPink.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: AppColors.primaryPink),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
      ],
    );
  }

  Widget _buildFertilityCard(BuildContext context, CycleProvider cycle) {
    final totalPoints = cycle.cycleDays.clamp(20, 60);
    final ovIndex = cycle.ovulationCycleProgress * (totalPoints - 1);
    final phaseBoost = cycle.currentPhase == CyclePhase.fertile ? 1.0 : 0.85;
    final values = List.generate(totalPoints, (i) {
      final distance = (i - ovIndex).abs();
      final raw = (62 - distance * distance * 1.1) * phaseBoost;
      return raw.clamp(2, 65).toDouble();
    });

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppColors.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 8, color: AppColors.primaryPurple),
              const SizedBox(width: 8),
              Text(
                context.tr('fertility_level'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            cycle.daysUntilOvulation != null
                ? context.tr('ovulation_in_days', {'n': '${cycle.daysUntilOvulation}'})
                : context.tr('ovulation_no_data'),
            style: const TextStyle(fontSize: 12, color: AppColors.darkerSubText),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            width: double.infinity,
            child: CustomPaint(
              painter: MiniLineChartPainter(
                series: [
                  ChartSeries(
                    values: values,
                    color: AppColors.primaryPurple,
                    label: context.tr('fertility'),
                  )
                ],
                maxY: 70,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHormonalCard(BuildContext context, CycleProvider cycle) {
    final totalPoints = cycle.cycleDays.clamp(20, 60);
    final estrogenPeak = cycle.ovulationCycleProgress * (totalPoints - 1);
    final progesteronePeak = ((cycle.ovulationCycleProgress + 0.22).clamp(0.0, 0.95)) * (totalPoints - 1);

    final estrogen = List.generate(totalPoints, (i) {
      final distance = (i - estrogenPeak).abs();
      return (82 - distance * distance * 1.3).clamp(5, 85).toDouble();
    });
    final progesterone = List.generate(totalPoints, (i) {
      final distance = (i - progesteronePeak).abs();
      return (72 - distance * distance * 1.1).clamp(5, 75).toDouble();
    });

    final estrogenLabel = context.tr('estrogen');
    final progesteroneLabel = context.tr('progesterone');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppColors.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('hormonal_changes'),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr('hormonal_body'),
            style: const TextStyle(fontSize: 12, color: AppColors.darkerSubText),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            width: double.infinity,
            child: CustomPaint(
              painter: MiniLineChartPainter(
                series: [
                  ChartSeries(
                    values: estrogen,
                    color: const Color(0xFF3AB795),
                    label: estrogenLabel,
                  ),
                  ChartSeries(
                    values: progesterone,
                    color: const Color(0xFFF0A868),
                    label: progesteroneLabel,
                  ),
                ],
                maxY: 90,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _RingLegendDot(color: const Color(0xFF3AB795), label: estrogenLabel),
              const SizedBox(width: 16),
              _RingLegendDot(color: const Color(0xFFF0A868), label: progesteroneLabel),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLifestyleCard(BuildContext context, CycleProvider cycle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppColors.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('lifestyle_guide', {'phase': context.phaseLabel(cycle.currentPhase)}),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 16),
          _buildTipSection(
            context.tr('sex_tips'),
            context.tr('sex_tips_body'),
          ),
          const SizedBox(height: 14),
          _buildTipSection(
            context.tr('diet_tips'),
            context.tr('diet_tips_body'),
          ),
          const SizedBox(height: 14),
          _buildTipSection(
            context.tr('exercise_tips'),
            context.tr('exercise_tips_body'),
          ),
        ],
      ),
    );
  }

  Widget _buildTipSection(String title, String desc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(width: 3, height: 34, color: AppColors.primaryPink),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.darkerSubText,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RingLegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _RingLegendDot({
    Key? key,
    required this.color,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.darkerSubText),
        ),
      ],
    );
  }
}