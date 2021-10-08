part of testActor.rest;

class JudoApiClient {
  BaseOptions _baseOptions;
  Dio _dio;

  JudoApiClient({BaseOptions baseOptions}) {
    _baseOptions = baseOptions;
    _dio = Dio(_baseOptions);
  }

  Dio getDio() {
    return _dio;
  }

  Options _createOptions(String method, Options options, String xJudoSignedIdentifier) {
    final headerParams = <String, String>{}..addAll(options?.headers?.cast<String, String>() ?? {});
    headerParams['Accept'] = 'application/json';

    if (xJudoSignedIdentifier != null) {
      headerParams['X-Judo-SignedIdentifier'] = xJudoSignedIdentifier;
    }

    final opt = options ?? Options();
    opt.headers = headerParams;
    opt.method = method;
    opt.responseType = ResponseType.plain;
    opt.receiveDataWhenStatusError = true;

    return opt;
  }

  Future<Response<dynamic>> _runRequest(String path, dynamic input, Options opt) async {
    var response;

    try {
      response = await getDio().request<String>(path, data: input, options: opt);
    } catch (error) {
      DioError errorTyped = error;
      if (errorTyped.response != null) {
        throw ApiException(errorTyped.response.statusCode, errorTyped.response.data);
      }
      throw ApiException(418, errorTyped.error.cause);
    }

    return response;
  }

  Future<Response<dynamic>> dioCommand(String path, String xJudoSignedIdentifier, dynamic input, Options options) async {
    final opt = _createOptions('POST', options, xJudoSignedIdentifier);
    return _runRequest(path, input, opt);
  }

  Future<Response<dynamic>> dioQuery(String path, Options options) async {
    final opt = _createOptions('GET', options, null);
    return _runRequest(path, null, opt);
  }

  Future<JudoMetaData> formsTestTestTestActorMetadata({Options options}) async {
    final path = '/test/TestActor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> formsTestTestActionInputGetTemplateActionInput({Options options}) async {
    final path = '/test/ActionInput/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> formsTestTestOtherAssocTOGetTemplateOtherAssocTO({Options options}) async {
    final path = '/test/OtherAssocTO/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> formsTestTestOtherAssocTORefreshInstanceFormsTestTestOtherAssocTO(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/OtherAssocTO/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> formsTestTestOtherAssocTODeleteInstanceFormsTestTestOtherAssocTO(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/test/OtherAssocTO/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> formsTestTestOtherAssocTOValidateUpdateInstanceFormsTestTestOtherAssocTO(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/test/OtherAssocTO/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestOtherAssocTOUpdateInstanceFormsTestTestOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/OtherAssocTO/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestOtherTOGetTemplateOtherTO({Options options}) async {
    final path = '/test/OtherTO/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> formsTestTestOtherTORefreshInstanceFormsTestTestOtherTO(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/OtherTO/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> formsTestTestOtherTODeleteInstanceFormsTestTestOtherTO(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/test/OtherTO/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> formsTestTestOtherTOValidateUpdateInstanceFormsTestTestOtherTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/OtherTO/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestOtherTOUpdateInstanceFormsTestTestOtherTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/OtherTO/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOGetTemplateTestFormTO({Options options}) async {
    final path = '/test/TestFormTO/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> formsTestTestTestFormTORefreshInstanceFormsTestTestTestFormTO(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestFormTO/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> formsTestTestTestFormTODeleteInstanceFormsTestTestTestFormTO(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/test/TestFormTO/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> formsTestTestTestFormTOValidateUpdateInstanceFormsTestTestTestFormTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOUpdateInstanceFormsTestTestTestFormTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> formsTestTestTestFormTOAction(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/action';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> formsTestTestTestFormTOGetRangeReferenceMultipleOtherAssocTO({Options options, dynamic input}) async {
    final path = '/test/TestFormTO/multipleOtherAssocTO/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> formsTestTestTestFormTOSetReferenceMultipleOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOtherAssocTO/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> formsTestTestTestFormTOAddReferenceMultipleOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOtherAssocTO/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> formsTestTestTestFormTORemoveReferenceMultipleOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOtherAssocTO/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<List<dynamic>> formsTestTestTestFormTOGetRangeReferenceOneOtherAssocTO({Options options, dynamic input}) async {
    final path = '/test/TestFormTO/oneOtherAssocTO/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> formsTestTestTestFormTOSetReferenceOneOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/oneOtherAssocTO/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> formsTestTestTestFormTOUnsetReferenceOneOtherAssocTO(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/test/TestFormTO/~update/oneOtherAssocTO/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<List<dynamic>> formsTestTestTestActorListOtherAssocTOs(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestActor/otherAssocTOs/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestActorCreateInstanceOtherAssocTOs(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestActor/otherAssocTOs/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestActorValidateCreateInstanceOtherAssocTOs(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestActor/otherAssocTOs/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> formsTestTestTestActorListOtherTOs(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestActor/otherTOs/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestActorCreateInstanceOtherTOs(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestActor/otherTOs/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestActorValidateCreateInstanceOtherTOs(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestActor/otherTOs/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> formsTestTestTestActorListTests(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestActor/tests/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestActorCreateInstanceTests(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestActor/tests/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestActorValidateCreateInstanceTests(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestActor/tests/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> formsTestTestTestFormTOListMultipleOtherAssocTO(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestFormTO/multipleOtherAssocTO/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOCreateInstanceMultipleOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOtherAssocTO/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOValidateCreateInstanceMultipleOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOtherAssocTO/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> formsTestTestTestFormTOListMultipleOthers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestFormTO/multipleOthers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOCreateInstanceMultipleOthers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOthers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOValidateCreateInstanceMultipleOthers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/multipleOthers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOListOneOther(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestFormTO/oneOther/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOCreateInstanceOneOther(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/oneOther/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOValidateCreateInstanceOneOther(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/oneOther/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOListOneOtherAssocTO(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/test/TestFormTO/oneOtherAssocTO/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOCreateInstanceOneOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/oneOtherAssocTO/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> formsTestTestTestFormTOValidateCreateInstanceOneOtherAssocTO(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/test/TestFormTO/~update/oneOtherAssocTO/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }
}
