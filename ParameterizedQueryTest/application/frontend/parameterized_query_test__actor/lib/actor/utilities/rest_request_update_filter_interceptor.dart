import 'package:parameterized_query_test/actor/utilities/interceptor_utils.dart';
import 'package:dio/dio.dart';

InterceptorsWrapper restRequestUpdateFilterInterceptor = InterceptorsWrapper(onRequest: (options) async {});
