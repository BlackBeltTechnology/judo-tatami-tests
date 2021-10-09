import 'package:test_operation_parameters/actor/utilities/interceptor_utils.dart';
import 'package:dio/dio.dart';

InterceptorsWrapper restRequestUpdateFilterInterceptor = InterceptorsWrapper(onRequest: (options) async {
  removeFieldsFromPayload(options, 'TestOperationParameters/Actor/GardenInfo/~update', [
    'equipment',
    'extraGnome',
    'firstWorkingEquipment',
    'oneDaisy',
  ]);
  removeFieldsFromPayload(options, 'TestOperationParameters/Actor/GardenInfo/~validate', [
    'equipment',
    'extraGnome',
    'firstWorkingEquipment',
    'oneDaisy',
  ]);
});
