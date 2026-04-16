import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import 'results_screen.dart';

class AssessmentScreen extends StatefulWidget {
  final String? initialMode;
  const AssessmentScreen({super.key, this.initialMode});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  String? _mode;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.foreground),
          onPressed: () => _mode != null ? setState(() => _mode = null) : Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('New Assessment', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.foreground)),
            Text(_mode?.toUpperCase() ?? 'SELECT MODE', style: const TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      body: _mode == null ? _buildModeSelector() : _buildActivePanel(),
    );
  }

  Widget _buildModeSelector() {
    final modes = [
      {'id': 'voice', 'icon': LucideIcons.mic, 'title': "Voice Input", 'desc': "Speak symptoms naturally", 'color': AppColors.primary},
      {'id': 'text', 'icon': LucideIcons.fileText, 'title': "Vitals Form", 'desc': "Manual record entry", 'color': AppColors.safe},
      {'id': 'camera', 'icon': LucideIcons.camera, 'title': "Scan Report/Skin", 'desc': "Vision AI diagnosis", 'color': AppColors.urgent},
      {'id': 'rppg', 'icon': LucideIcons.heart, 'title': "Vitals Scan", 'desc': "Real-time camera HR", 'color': AppColors.emergency},
    ];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Select Intake Method', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.muted)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: modes.map((m) => _buildModeTile(m)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeTile(Map<String, dynamic> m) {
    return GestureDetector(
      onTap: () => setState(() => _mode = m['id']),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4)],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: (m['color'] as Color).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
              child: Icon(m['icon'], size: 24, color: m['color']),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m['title'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.foreground)),
                  Text(m['desc'], style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, size: 20, color: AppColors.muted),
          ],
        ),
      ),
    );
  }

  Widget _buildActivePanel() {
    switch (_mode) {
      case 'voice':
        return _buildVoicePanel();
      case 'text':
        return _buildTextPanel();
      case 'camera':
        return _buildCameraPanel();
      case 'rppg':
        return _buildRPPGPanel();
      default:
        return const SizedBox();
    }
  }

  Widget _buildVoicePanel() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text('Local STT Engine: Whisper Tiny INT8', style: TextStyle(fontSize: 12, color: AppColors.muted)),
          const Spacer(),
          GestureDetector(
            onTap: () => setState(() => _isRecording = !_isRecording),
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryLight]),
                boxShadow: [
                  BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, spreadRadius: 5),
                ],
              ),
              child: Icon(_isRecording ? LucideIcons.micOff : LucideIcons.mic, size: 40, color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          Text(_isRecording ? "Listening..." : "Tap to Speak", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.foreground)),
          const SizedBox(height: 30),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TRANSCRIPT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.muted)),
                const SizedBox(height: 8),
                Text(
                  _isRecording ? "Detecting Hindi/English mix..." : "Patient reporting high fever for 2 days, chest congestion...",
                  style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: AppColors.foreground),
                ),
              ],
            ),
          ),
          const Spacer(),
          _buildMainBtn('Run AI Analysis', LucideIcons.send),
        ],
      ),
    );
  }

  Widget _buildTextPanel() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          _buildInput('Patient Age', 'e.g. 45', TextInputType.number),
          _buildInput('Heart Rate (BPM)', '72', TextInputType.number),
          _buildInput('SpO2 (%)', '98', TextInputType.number),
          _buildInput('Chief Complaint', 'Describe symptoms...', TextInputType.multiline, lines: 4),
          const SizedBox(height: 20),
          _buildMainBtn('Submit Data', LucideIcons.send),
        ],
      ),
    );
  }

  Widget _buildInput(String label, String placeholder, TextInputType type, {int lines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.muted)),
          const SizedBox(height: 8),
          TextField(
            keyboardType: type,
            maxLines: lines,
            decoration: InputDecoration(
              hintText: placeholder,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraPanel() {
    return const Center(child: Text("Camera Preview\n(Integating YOLOv8 Overlay)", textAlign: TextAlign.center));
  }

  Widget _buildRPPGPanel() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 4)),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.heart, size: 40, color: AppColors.emergency),
                Text('--', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.emergency)),
                Text('Scanning Face', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              ],
            ),
          ),
          const SizedBox(height: 60),
          _buildMainBtn('Start 30s Scan', LucideIcons.play),
        ],
      ),
    );
  }

  Widget _buildMainBtn(String text, IconData icon) {
    return ElevatedButton(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ResultsScreen())),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.foreground,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
