import 'package:dio/browser.dart';
import 'package:dio/dio.dart';

/// Configures Dio's web adapter without noisy per-request CORS preflight warning logs.
void configureDioPlatformAdapter(Dio dio) {
  dio.httpClientAdapter = BrowserHttpClientAdapter(
    enableCORSWarning: false,
  );
}
