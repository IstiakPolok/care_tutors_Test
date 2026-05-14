import 'dart:convert';
import 'package:http/http.dart' as http;
import 'apod_model.dart';

class ApodProvider {
  static const String baseUrl = 'https://api.nasa.gov/planetary/apod';
  static const String apiKey = '18QBwoiRpbFgeYBSl3PxFHi2aoJjrt7lIindJfng';

  Future<ApodModel?> fetchApod(String date) async {
    final url = '$baseUrl?api_key=$apiKey&date=$date';
    print('Fetching APOD from: $url');
    final response = await http.get(
      Uri.parse(url),
    );

    print('Response Status Code: ${response.statusCode}');
    if (response.statusCode == 200) {
      print('Response Body: ${response.body}');
      return ApodModel.fromJson(json.decode(response.body));
    } else {
      print('Error Response: ${response.body}');
      throw Exception('Failed to load image');
    }
  }
}
