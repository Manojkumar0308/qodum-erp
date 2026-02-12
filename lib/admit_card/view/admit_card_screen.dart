import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import 'package:open_file/open_file.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_button.dart';

class AdmitCardScreen extends StatefulWidget {
  const AdmitCardScreen({super.key});

  @override
  State<AdmitCardScreen> createState() => _AdmitCardScreenState();
}

class _AdmitCardScreenState extends State<AdmitCardScreen> {
  bool _isDownloading = false;
  bool _isShare = false;

  Future<void> _downloadPDF() async {
    if (_isDownloading) return;

    setState(() => _isDownloading = true);

    try {
      final pdf = await _buildPDF();

      // Save in Downloads folder
      Directory? downloadsDirectory;

      if (Platform.isAndroid) {
        final dir = await getExternalStorageDirectory();
        if (dir != null) {
          final rootPath = dir.path.split("Android")[0];
          downloadsDirectory = Directory("$rootPath/Download");
          if (!downloadsDirectory.existsSync()) {
            downloadsDirectory.createSync(recursive: true);
          }
        }
      } else {
        downloadsDirectory = await getApplicationDocumentsDirectory();
      }

      final fileName = "AdmitCard_${DateTime.now().millisecondsSinceEpoch}.pdf";
      final file = File("${downloadsDirectory!.path}/$fileName");
      await file.writeAsBytes(await pdf.save());

      // Show dialog
      _showSuccessDialog(file.path, fileName, downloadsDirectory.path);
    } catch (e) {
      _showSnackBar("Error generating PDF: $e");
    } finally {
      setState(() => _isDownloading = false);
    }
  }

  Future<pw.Document> _buildPDF() async {
    final pdf = pw.Document();

    // Load images for pdf
    final logoBytes = await rootBundle.load('assets/images/school_logo.png');
    final studentImgBytes = await rootBundle.load(
      'assets/images/ward_profile.png',
    );

    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());
    final studentImage = pw.MemoryImage(studentImgBytes.buffer.asUint8List());

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a3,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // -------------------- SCHOOL HEADER ---------------------
              pw.Center(
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Image(logoImage, height: 100, width: 100),
                    pw.SizedBox(width: 10),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Text(
                          "THE PILLAR PUBLIC SCHOOL",
                          style: pw.TextStyle(
                            fontSize: 24,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColor.fromHex("#3C5EAB"),
                          ),
                        ),
                        pw.SizedBox(height: 5),
                        pw.Text(
                          "Rajendra Nagar, Sector 4\nGhaziabad, Uttar Pradesh 201001",
                          style: pw.TextStyle(
                            fontSize: 18,
                            color: PdfColors.black,
                            lineSpacing: 3,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 20),

              // -------------------- STUDENT INFO SECTION ---------------------
              pw.Padding(
                padding: const pw.EdgeInsets.all(10),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Left Column Data
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        _pdfField("Admission No", "11324453"),
                        _space(),
                        _pdfField("Student Name", "Anjali Kumar Gupta"),
                        _space(),
                        _pdfField("Father's Name", "Arjun Kumar Gupta"),
                        _space(),
                        _pdfInlineFields("Class", "11", "Session", "2025-2026"),
                        _space(),
                        _pdfInlineFields(
                          "DOB",
                          "22/10/2006",
                          "Gender",
                          "Female",
                        ),
                      ],
                    ),

                    pw.Spacer(),

                    // Student Photo
                    pw.Container(
                      height: 150,
                      width: 150,
                      decoration: pw.BoxDecoration(
                        borderRadius: pw.BorderRadius.circular(16),
                        border: pw.Border.all(color: PdfColors.black, width: 1),
                      ),
                      child: pw.ClipRRect(
                        horizontalRadius: 16,
                        verticalRadius: 16,
                        child: pw.Image(studentImage, fit: pw.BoxFit.cover),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  pw.Widget _pdfField(String title, String value) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(value, style: const pw.TextStyle(fontSize: 16)),
      ],
    );
  }

  pw.Widget _pdfInlineFields(
    String title1,
    String value1,
    String title2,
    String value2,
  ) {
    return pw.Row(
      children: [
        pw.Text(
          "$title1: ",
          style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(value1, style: const pw.TextStyle(fontSize: 12)),
        pw.SizedBox(width: 12),
        pw.Text(
          "$title2: ",
          style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(value2, style: const pw.TextStyle(fontSize: 12)),
      ],
    );
  }

  pw.Widget _space() => pw.SizedBox(height: 8);

  void _showSuccessDialog(
    String filePath,
    String fileName,
    String saveLocation,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 18),
            SizedBox(width: 5),
            CustomText(
              text: "Download Successful",
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: "Saved in: $saveLocation", fontSize: 14),
            const SizedBox(height: 8),
            SelectableText(
              fileName,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            // const SizedBox(height: 16),
            // CustomText(text: "What would you like to do?"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: CustomText(
              text: "Ok",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryColor,
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              OpenFile.open(filePath);
            },
            child: CustomText(
              text: "Open",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryColor,
            ),
          ),
          // TextButton(
          //   onPressed: () {
          //     Navigator.pop(context);
          //     _sharePDF(filePath);
          //   },
          //   child: CustomText(
          //     text: "Share",
          //     fontSize: 16,
          //     fontWeight: FontWeight.w500,
          //     color: AppColors.primaryColor,
          //   ),
          // ),
        ],
      ),
    );
  }

  Future<void> _sharePDF(String path) async {
    await Share.shareXFiles([XFile(path)], text: "Admit Card");
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Admit Card'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/school_logo.png',
                                  height: 60,
                                  width: 60,
                                ),
                                SizedBox(width: 5),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: "THE PILLAR PUBLIC SCHOOL",
                                          fontSize: 18,
                                          color: AppColors.primaryColor,
                                          fontWeight: FontWeight.w700,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 4),
                                        CustomText(
                                          text:
                                              "Rajendra Nagar, Sector 4 Ghaziabad, Uttar Pradesh – 201001",
                                          fontSize: 12,
                                          color: Colors.black,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          lineHeight: 1.3,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min, // Important
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              CustomText(
                                text: "Admission No",
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),

                              CustomText(
                                text: '11324453',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                lineHeight: 1.5,
                              ),
                              SizedBox(height: 8),
                              CustomText(
                                text: "Student Name",
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),

                              CustomText(
                                text: 'Anjali Kumar Gupta',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                lineHeight: 1.5,
                              ),
                              SizedBox(height: 8),
                              CustomText(
                                text: "Father's Name",
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),

                              CustomText(
                                text: 'Arjun Kumar Gupta',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                lineHeight: 1.5,
                              ),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  CustomText(
                                    text: "Class: ",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                  CustomText(
                                    text: '11',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(width: 8),
                                  CustomText(
                                    text: "Session: ",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),

                                  CustomText(
                                    text: '2025-2026',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),

                              SizedBox(height: 8),
                              Row(
                                children: [
                                  CustomText(
                                    text: "DOB: ",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                  CustomText(
                                    text: '22/10/2006',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(width: 12),
                                  CustomText(
                                    text: "Gender: ",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),

                                  CustomText(
                                    text: 'Female',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          // Photo Container
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.profilText),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Image.asset(
                              'assets/images/ward_profile.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Divider(),

              SizedBox(height: 20),
              Row(
                children: [
                  CustomText(
                    text: "Exam Date: ",
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  CustomText(
                    text: "25/03/2026",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  Spacer(),
                  CustomText(
                    text: "Duration: ",
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  CustomText(
                    text: "3 Hours",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              SizedBox(height: 15),
              CustomText(
                text: "Important Instructions:",
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),

              SizedBox(height: 6),

              _notePoint(
                "Candidates must report to the examination center at least 15 minutes before the exam time.",
              ),
              _notePoint(
                "Entry will not be allowed without a valid admit card.",
              ),
              _notePoint(
                "Mobile phones, smart watches, calculators, and electronic devices are strictly prohibited.",
              ),
              _notePoint(
                "Late entry after the reporting time will not be permitted.",
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    if (_isShare) return;

                    setState(() => _isShare = true);

                    try {
                      final pdf = await _buildPDF();

                      // Save in Downloads folder
                      Directory? downloadsDirectory;

                      if (Platform.isAndroid) {
                        final dir = await getExternalStorageDirectory();
                        if (dir != null) {
                          final rootPath = dir.path.split("Android")[0];
                          downloadsDirectory = Directory("$rootPath/Download");
                          if (!downloadsDirectory.existsSync()) {
                            downloadsDirectory.createSync(recursive: true);
                          }
                        }
                      } else {
                        downloadsDirectory =
                            await getApplicationDocumentsDirectory();
                      }

                      final fileName =
                          "AdmitCard_${DateTime.now().millisecondsSinceEpoch}.pdf";
                      final file = File(
                        "${downloadsDirectory!.path}/$fileName",
                      );
                      await file.writeAsBytes(await pdf.save());

                      // Show dialog
                      // _showSuccessDialog(
                      //   file.path,
                      //   fileName,
                      //   downloadsDirectory.path,
                      // );
                      _sharePDF(file.path);
                    } catch (e) {
                      _showSnackBar("Error generating PDF: $e");
                    } finally {
                      setState(() => _isShare = false);
                    }

                    // Could also share latest file from Downloads
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: CustomText(
                      text: _isShare ? "Please Wait...." : "Share",
                      fontSize: _isShare ? 12 : 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  gradient: AppColors.themeGradient,
                  onTap: _downloadPDF,
                  child: _isDownloading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(Colors.white),
                          ),
                        )
                      : CustomText(
                          text: "Download",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.backgroundColor,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _notePoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ", style: TextStyle(fontSize: 14)),
          Expanded(
            child: CustomText(text: text, fontSize: 14, lineHeight: 1.4),
          ),
        ],
      ),
    );
  }
}
