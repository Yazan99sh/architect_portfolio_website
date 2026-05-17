import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://shahersalousi.000webhostapp.com/Shaher';

  Future<dynamic> getProjects() async {
    final response = await http.post(Uri.parse('$baseUrl/Projects.php'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    return null;
  }

  Future<dynamic> getImages(String title) async {
    final response = await http.post(Uri.parse('$baseUrl/Images.php'), body: {
      'projectTitle': title,
    });
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    return null;
  }

  Future<bool> sendEmail(String message, String email, String name, String subject) async {
    final response = await http.post(Uri.parse('$baseUrl/mail.php'), body: {
      'message': message,
      'email': email,
      'name': name,
      'subject': subject,
    });
    return response.statusCode == 200 && response.body == 'true';
  }
}
