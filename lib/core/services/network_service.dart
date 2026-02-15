import 'package:http/http.dart' as http;
import '../errors/failures.dart';

class NetworkService {
  final http.Client client;
  final String baseUrl;

  NetworkService({http.Client? client, this.baseUrl = ''}) : client = client ?? http.Client();

  Future<String> get(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final response = await client.get(uri);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
    throw ServerFailure('GET ${uri.toString()} failed: ${response.statusCode}');
  }

  Future<String> post(String path, {Map<String, dynamic>? body}) async {
    final uri = Uri.parse('$baseUrl$path');
    final response = await client.post(uri, body: body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
    throw ServerFailure('POST ${uri.toString()} failed: ${response.statusCode}');
  }
}
