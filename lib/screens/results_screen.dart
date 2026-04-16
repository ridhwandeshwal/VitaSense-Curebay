import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import '../widgets/status_badge.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.foreground),
          onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
        ),
        title: const Text('Assessment Results', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.foreground)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRiskBanner(),
            const SizedBox(height: 24),
            const Text('Possible Conditions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.foreground)),
            const SizedBox(height: 16),
            _buildConditionCard('Probable Acute Bronchitis', 'High', LucideIcons.wind, AppColors.emergency),
            _buildConditionCard('Possible Pneumonia', 'Medium', LucideIcons.thermometer, AppColors.urgent),
            _buildConditionCard('Skin Lesion: Possible BCC', 'High', LucideIcons.camera, AppColors.primary),
            _buildConditionCard('Possible Tuberculosis', 'Low', LucideIcons.alertCircle, AppColors.muted),
            const SizedBox(height: 24),
            _buildInfoBox('Recommended Next Step', 'Administer paracetamol for fever and refer patient to the nearest PHC for chest X-ray and sputum test. Monitor SpO2 levels.'),
            const SizedBox(height: 16),
            _buildInfoBox('Edge AI Summary', '34-year-old female presenting with 3-day history of fever (101°F), productive cough, and mild dyspnea. HR 92 bpm, SpO2 95%. Image analysis shows no viral skin abnormalities.', isSummary: true),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(child: _buildActionBtn('Save PDF', Colors.white, AppColors.foreground, isBordered: true)),
                const SizedBox(width: 12),
                Expanded(child: _buildActionBtn('Sync Record', AppColors.primary, Colors.white)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRiskBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.emergency.withOpacity(0.1),
        border: Border.all(color: AppColors.emergency.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        children: [
          StatusBadge(risk: 'urgent'),
          SizedBox(height: 12),
          Text('Urgent Attention Needed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.foreground)),
          Text('Patient should be referred to PHC within 24 hours', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.muted)),
        ],
      ),
    );
  }

  Widget _buildConditionCard(String name, String confidence, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4)],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.foreground)),
              Text('Confidence: $confidence', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBox(String title, String text, {bool isSummary = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isSummary ? AppColors.card : AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        boxShadow: isSummary ? [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4)] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.foreground)),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 13, color: Color(0xFF334155), lineHeight: 1.5)),
        ],
      ),
    );
  }

  Widget _buildActionBtn(String text, Color bg, Color textCol, {bool isBordered = false}) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: textCol,
        elevation: 0,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: isBordered ? const BorderSide(color: AppColors.border) : BorderSide.none,
        ),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
