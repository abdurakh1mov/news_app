import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'BASE_API_URL')
  static const String baseApiUrl = _Env.baseApiUrl;

  @EnviedField(varName: 'API_KEY')
  static const String apiKey = _Env.apiKey;
}
