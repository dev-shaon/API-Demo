import 'dart:convert';
import 'package:http/http.dart' as http;
import 'modle.dart';

class ApiService {
  Future<List<UserModel>> getUsers() async {
    const url = "https://jsonplaceholder.typicode.com/users";
    final uri = Uri.parse(url);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonList = jsonDecode(response.body) as List;
      return jsonList.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }
}
