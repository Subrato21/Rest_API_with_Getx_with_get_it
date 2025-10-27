import 'package:get_it/get_it.dart';
import 'package:get_it_getx_rest_api/services/api_services.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<ApiServices>(() => ApiServices());
}
