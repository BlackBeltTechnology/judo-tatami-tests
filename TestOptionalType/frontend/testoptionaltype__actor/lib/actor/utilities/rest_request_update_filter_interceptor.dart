import 'package:test_optional_type/actor/utilities/interceptor_utils.dart';
import 'package:dio/dio.dart';

InterceptorsWrapper restRequestUpdateFilterInterceptor = InterceptorsWrapper(onRequest: (options) async {
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/Bank/~update', [
    'bankAccounts',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/Bank/~validate', [
    'bankAccounts',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankAccount/~update', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankAccount/~validate', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankAccountInfo/~update', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankAccountInfo/~validate', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankInfo/~update', [
    'bankAccounts',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankInfo/~update/bankAccounts/~create', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankInfo/~update/bankAccounts/~validate', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankInfo/~update/bankAccounts/~update', [
    'bank',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/BankInfo/~validate', [
    'bankAccounts',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/Company/~update', [
    'mainBankAccount',
  ]);
  removeFieldsFromPayload(options, 'TestOptionalType/Actor/Company/~validate', [
    'mainBankAccount',
  ]);
});
