import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../services/network_service.dart';
import '../constants/env.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<http.Client>(() => http.Client());

  getIt.registerLazySingleton<NetworkService>(
    () => NetworkService(client: getIt<http.Client>(), baseUrl: Env.apiBaseUrl),
  );
}
