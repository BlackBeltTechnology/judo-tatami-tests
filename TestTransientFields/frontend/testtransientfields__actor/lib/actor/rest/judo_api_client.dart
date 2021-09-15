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

  Future<JudoMetaData> testTransientFieldsActorMetadata({Options options}) async {
    final path = '/Actor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> testTransientFieldsCampaignGetTemplateCampaign({Options options}) async {
    final path = '/Campaign/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTransientFieldsCampaignRefreshInstanceTestTransientFieldsCampaign(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Campaign/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTransientFieldsCampaignDeleteInstanceTestTransientFieldsCampaign(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Campaign/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTransientFieldsCampaignValidateUpdateInstanceTestTransientFieldsCampaign(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Campaign/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsCampaignUpdateInstanceTestTransientFieldsCampaign(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Campaign/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsCampaignCalculateMessage(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Campaign/calculateMessage';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsCampaignSubmitRequest(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Campaign/submitRequest';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTransientFieldsCampaignGetRangeReferenceConfirmationRequests({Options options, dynamic input}) async {
    final path = '/Campaign/confirmationRequests/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTransientFieldsConfirmationRequestGetTemplateConfirmationRequest({Options options}) async {
    final path = '/ConfirmationRequest/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTransientFieldsConfirmationRequestRefreshInstanceTestTransientFieldsConfirmationRequest(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/ConfirmationRequest/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTransientFieldsConfirmationRequestDeleteInstanceTestTransientFieldsConfirmationRequest(String xJudoSignedIdentifier,
      {Options options}) async {
    final path = '/ConfirmationRequest/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTransientFieldsConfirmationRequestValidateUpdateInstanceTestTransientFieldsConfirmationRequest(
      String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/ConfirmationRequest/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsConfirmationRequestUpdateInstanceTestTransientFieldsConfirmationRequest(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/ConfirmationRequest/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTransientFieldsConfirmationRequestGetRangeReferenceManager({Options options, dynamic input}) async {
    final path = '/ConfirmationRequest/manager/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testTransientFieldsConfirmationRequestSetReferenceManager(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/ConfirmationRequest/~update/manager/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTransientFieldsConfirmationRequestUnsetReferenceManager(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/ConfirmationRequest/~update/manager/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTransientFieldsManagerGetTemplateManager({Options options}) async {
    final path = '/Manager/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTransientFieldsManagerRefreshInstanceTestTransientFieldsManager(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Manager/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTransientFieldsManagerDeleteInstanceTestTransientFieldsManager(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Manager/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTransientFieldsManagerValidateUpdateInstanceTestTransientFieldsManager(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Manager/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsManagerUpdateInstanceTestTransientFieldsManager(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Manager/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsMessageGetTemplateMessage({Options options}) async {
    final path = '/Message/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testTransientFieldsMessageGetRangeReferenceAssistants({Options options, dynamic input}) async {
    final path = '/Message/assistants/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testTransientFieldsMessageGetRangeReferenceManager({Options options, dynamic input}) async {
    final path = '/Message/manager/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testTransientFieldsActorListCampaigns(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/campaigns/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsActorCreateInstanceCampaigns(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/campaigns/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsActorValidateCreateInstanceCampaigns(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/campaigns/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTransientFieldsActorListManagers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/managers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTransientFieldsCampaignListFutureRequests(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Campaign/futureRequests/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsConfirmationRequestListManager(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/ConfirmationRequest/manager/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsConfirmationRequestCreateInstanceManager(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/ConfirmationRequest/~update/manager/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTransientFieldsConfirmationRequestValidateCreateInstanceManager(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/ConfirmationRequest/~update/manager/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }
}
