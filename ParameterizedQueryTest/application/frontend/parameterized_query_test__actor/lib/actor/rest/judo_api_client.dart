part of actor.rest;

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

  Future<JudoMetaData> parameterizedQueryTestActorMetadata({Options options}) async {
    final path = '/Actor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> parameterizedQueryTestMappedQueryContainerRefreshInstanceParameterizedQueryTestMappedQueryContainer(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/MappedQueryContainer/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> parameterizedQueryTestDefaultTransferobjecttypesQueryContainerRefreshInstanceParameterizedQueryTestQueryContainer(
      String xJudoSignedIdentifier,
      {dynamic input,
      Options options}) async {
    final path = '/QueryContainer/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> parameterizedQueryTestDefaultTransferobjecttypesTesterGetTemplateTester({Options options}) async {
    final path = '/Tester/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> parameterizedQueryTestDefaultTransferobjecttypesTesterRefreshInstanceParameterizedQueryTestTester(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Tester/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> parameterizedQueryTestDefaultTransferobjecttypesTesterDeleteInstanceParameterizedQueryTestTester(String xJudoSignedIdentifier,
      {Options options}) async {
    final path = '/Tester/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> parameterizedQueryTestDefaultTransferobjecttypesTesterValidateUpdateInstanceParameterizedQueryTestTester(
      String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Tester/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> parameterizedQueryTestDefaultTransferobjecttypesTesterUpdateInstanceParameterizedQueryTestTester(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Tester/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> parameterizedQueryTestDefaultTransferobjecttypesTesterTestOp(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Tester/testOp';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> parameterizedQueryTestActorListTesters(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/testers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> parameterizedQueryTestActorCreateInstanceTesters(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/testers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> parameterizedQueryTestActorValidateCreateInstanceTesters(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/testers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> uploadFile(String attributePath, PlatformFile file) async {
    final responseToken = await dioCommand(attributePath + '/~upload-token', null, null, null);
    JudoToken token = JudoToken.fromJson(json.decode(responseToken.data));
    if (token == null) {
      return null;
    }

    final String url = await UrlUtil.getUrlForBinary();
    http.MultipartRequest request;
    http.StreamedResponse stream;
    String response;

    try {
      request = new http.MultipartRequest('POST', Uri.parse(url + '/upload'));

      final String contentType = mimeFromExtension(file.extension?.toLowerCase());
      request.files.add(http.MultipartFile.fromBytes('file', file.bytes, contentType: MediaType.parse(contentType), filename: file.name));
      request.headers['X-Token'] = token.token;

      stream = await request.send();
      response = await stream.stream.bytesToString();
    } catch (error) {
      print(error);
      throw ApiException(418, error);
    }

    if (stream.statusCode == 200) {
      return json.decode(response);
    } else {
      throw ApiException(stream.statusCode, response);
    }
  }

  Future<http.Response> downloadFile(String downloadToken) async {
    String url = await UrlUtil.getUrlForBinary();
    final headers = <String, String>{};
    headers['X-Token'] = downloadToken;
    http.Response response;

    try {
      response = await http.get(url + '/download', headers: headers);
    } catch (error) {
      print(error);
      throw ApiException(418, error);
    }
    if (response.statusCode == 200) {
      return response;
    } else {
      print(response);
      throw ApiException(response.statusCode, response.body);
    }
  }
}
