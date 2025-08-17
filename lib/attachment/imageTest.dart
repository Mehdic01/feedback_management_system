import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'dart:html' as html;

Future<void> openImageViewer(String base64encodedimage) async {
  try {
    // Fetch the image data from your API
    // Decode the JSON response


    // Debug: Print base64 string
    print('Base64 String: $base64encodedimage');

    // URL-encode the base64 string
    final encodedData = Uri.encodeComponent(base64encodedimage!);

    // Create a URL with the base64 data as a parameter
    final imageUrl = 'image_viewer.html?image_data=$encodedData';

    // Open the image viewer in a new tab
    html.window.open(imageUrl, '_blank');

    // Optionally, you can also send the base64 string to the HTML page
    // html.window.postMessage(imageBase64, 'http://localhost'); // Adjust the target origin as needed

  } catch (e) {
    print('Error occurred: $e');
  }
}


ImageData imageDataFromJson(String str) => ImageData.fromJson(json.decode(str));

String imageDataToJson(ImageData data) => json.encode(data.toJson());

class ImageData {
  final String? imageData;

  ImageData({this.imageData});

  factory ImageData.fromJson(Map<String, dynamic> json) => ImageData(
    imageData: json["Dosya"],
  );

  Map<String, dynamic> toJson() => {
    "Dosya": imageData,
  };
}