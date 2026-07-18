import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import 'pdf_service.dart';
import 'pdf_viewer_screen.dart';

class PdfScreen extends StatefulWidget {
  const PdfScreen({super.key});

  @override
  State<PdfScreen> createState() => _PdfScreenState();
}

class _PdfScreenState extends State<PdfScreen> {
  bool _loading = false;

  Future<void> _pickPdf() async {
    setState(() => _loading = true);

    final pdf = await PdfService.pickPdf();

    setState(() => _loading = false);

    if (!mounted || pdf == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (_) => PdfViewerScreen(path: pdf.path, title: p.basename(pdf.path)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F172A),
      appBar: AppBar(
        title: const Text("PDF Assistant"),
        backgroundColor: const Color(0xff0F172A),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ElevatedButton.icon(
            onPressed: _loading ? null : _pickPdf,
            icon: const Icon(Icons.picture_as_pdf),
            label: Text(_loading ? "Loading..." : "Choose PDF"),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 60),
            ),
          ),
        ),
      ),
    );
  }
}
