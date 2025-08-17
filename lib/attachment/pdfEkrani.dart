import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'dart:html' as html;



Future<void> openPDFViewer(String base64pdfstring) async {
  try {
    // Fetch the PDF data from your API


    // Decode the JSON response


    // Debug: Print base64 string
    print('Base64 String: $base64pdfstring');

    // Convert base64 string to bytes
    final pdfData = base64Decode(base64pdfstring!);

    // Encode bytes to base64 again to create a URL-safe base64 string
    final pdfBase64 = base64Encode(pdfData);

    // URL-encode the base64 string
    final encodedData = Uri.encodeComponent(pdfBase64);

    // Create a URL with the base64 data as a parameter
    final pdfUrl = 'pdf_viewer.html?pdf_data=$encodedData';

    // Open the PDF viewer in a new tab
    html.window.open(pdfUrl, '_blank');
    html.window.postMessage(pdfBase64,
        'http://localhost:51229'); // Sends the base64 string to the HTML page

  } catch (e) {
    print('Error occurred: $e');
  }
}

PdfTest pdfTestFromJson(String str) => PdfTest.fromJson(json.decode(str));

String pdfTestToJson(PdfTest data) => json.encode(data.toJson());

class PdfTest {
  final String? dosya;

  PdfTest({
    this.dosya,
  });

  factory PdfTest.fromJson(Map<String, dynamic> json) => PdfTest(
    dosya: json["Dosya"],
  );

  Map<String, dynamic> toJson() => {
    "Dosya": dosya,
  };
}