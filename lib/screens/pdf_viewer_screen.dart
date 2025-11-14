import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:screen_secure/screen_secure.dart';

class PDFViewerScreen extends StatefulWidget {
  final String title;
  final String pdfUrl;

  const PDFViewerScreen({
    super.key,
    required this.title,
    required this.pdfUrl,
  });

  @override
  State<PDFViewerScreen> createState() => _PDFViewerScreenState();
}

class _PDFViewerScreenState extends State<PDFViewerScreen> {
  late final String finalUrl;

  @override
  void initState() {
    super.initState();

    // 🔗 Convert Google Drive "view" link to direct-download link automatically
    if (widget.pdfUrl.contains("drive.google.com/file/d/")) {
      final fileId = widget.pdfUrl.split("/d/")[1].split("/")[0];
      finalUrl = "https://drive.google.com/uc?export=download&id=$fileId";
    } else {
      finalUrl = widget.pdfUrl;
    }

    // 🛡 Enable secure mode (disable screenshot/screen record)
    Future.delayed(const Duration(milliseconds: 500), () {
      ScreenSecure.enableScreenshotBlock();
    });
  }

  @override
  void dispose() {
    ScreenSecure.disableScreenshotBlock();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SfPdfViewer.network(
        finalUrl,
        enableDoubleTapZooming: true,
        canShowScrollStatus: true,
        canShowPaginationDialog: true,
      ),
    );
  }
}
