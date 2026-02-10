import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class HttpService {
  Future<List<User>> getUsers({
    required int limit,
    required int skip,
  }) async {
    final response = await http.get(
      Uri.parse("https://dummyjson.com/users?limit=$limit&skip=$skip"),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List usersData = decoded['users'];
      return usersData.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }
}
