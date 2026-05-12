import 'package:http/http.dart' as http;
import 'package:task_manager_application/util/application_constants.dart';

class TaskService {
  Future<http.Response> fetchAllTasks(
    int page,
    int size,
    String sortBy,
    String sortDirection,
    String token,
  ) async {
    try {
      final url = Uri.parse(ApplicationConstants.getAllTasksUrl).replace(
        queryParameters: {
          'page': page.toString(),
          'size': size.toString(),
          'sortBy': sortBy,
          'sortDirection': sortDirection,
        },
      );
      print("The all task url is : $url");

      Map<String, String> headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await http.get(url, headers: headers);
      print("status: ${response.statusCode}");
      print("body: ${response.body}");
      return response;
    } catch (e) {
      throw Exception('Fetch tasks failed: $e');
    }
  }
}
