import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://your-backend-url.com";

  Future<Map<String, dynamic>> uploadImage(File image) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse("$baseUrl/predict/"),
    );
    request.files.add(await http.MultipartFile.fromPath('file', image.path));

    var response = await request.send();

    if (response.statusCode == 200) {
      final res = await http.Response.fromStream(response);
      return json.decode(res.body);
    } else {
      throw Exception("Prediction failed with status ${response.statusCode}");
    }
  }
}
