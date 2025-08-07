import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<dynamic>> fetchTasksFromApi() async {
    final url =
        Uri.parse('https://jsonplaceholder.typicode.com/todos?_limit=10');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load tasks');
    }
  }
}
