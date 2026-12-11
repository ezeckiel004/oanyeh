import 'package:dio/dio.dart';

/// No-op on IO/test platforms; Web overrides this to disable noisy CORS preflight warnings.
void configureDioPlatformAdapter(Dio dio) {}
