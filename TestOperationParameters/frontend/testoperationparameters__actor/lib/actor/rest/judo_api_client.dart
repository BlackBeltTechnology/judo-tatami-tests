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

  Future<JudoMetaData> testOperationParametersActorMetadata({Options options}) async {
    final path = '/Actor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesBouquetRefreshInstanceTestOperationParametersBouquet(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Bouquet/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesDecorationRefreshInstanceTestOperationParametersDecoration(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Decoration/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesEquipmentRefreshInstanceTestOperationParametersEquipment(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Equipment/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFloristInfoGetTemplateFloristInfo({Options options}) async {
    final path = '/FloristInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOperationParametersFloristInfoRefreshInstanceTestOperationParametersFloristInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/FloristInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersFloristInfoDeleteInstanceTestOperationParametersFloristInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/FloristInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOperationParametersFloristInfoValidateUpdateInstanceTestOperationParametersFloristInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/FloristInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFloristInfoUpdateInstanceTestOperationParametersFloristInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/FloristInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFloristInfoCreateBouquet(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/FloristInfo/createBouquet';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFloristInfoCreateBouquetPlan(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/FloristInfo/createBouquetPlan';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFloristInfoDecorateGarden(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/FloristInfo/decorateGarden';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesFlowerGetTemplateFlower({Options options}) async {
    final path = '/Flower/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesFlowerRefreshInstanceTestOperationParametersFlower(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Flower/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersDefaultTransferobjecttypesFlowerDeleteInstanceTestOperationParametersFlower(String xJudoSignedIdentifier,
      {Options options}) async {
    final path = '/Flower/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesFlowerValidateUpdateInstanceTestOperationParametersFlower(
      String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Flower/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesFlowerUpdateInstanceTestOperationParametersFlower(
      String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Flower/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFlowerGardenRefreshInstanceTestOperationParametersFlowerGarden(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/FlowerGarden/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFlowerInfoRefreshInstanceTestOperationParametersFlowerInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/FlowerInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesGardenRefreshInstanceTestOperationParametersGarden(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Garden/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoGetTemplateGardenInfo({Options options}) async {
    final path = '/GardenInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOperationParametersGardenInfoRefreshInstanceTestOperationParametersGardenInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/GardenInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersGardenInfoDeleteInstanceTestOperationParametersGardenInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/GardenInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOperationParametersGardenInfoValidateUpdateInstanceTestOperationParametersGardenInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/GardenInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoUpdateInstanceTestOperationParametersGardenInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/GardenInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenInfoGetRangeReferenceDelicateFlowers({Options options, dynamic input}) async {
    final path = '/GardenInfo/delicateFlowers/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testOperationParametersGardenInfoGetRangeReferenceEquipment({Options options, dynamic input}) async {
    final path = '/GardenInfo/equipment/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOperationParametersGardenInfoSetReferenceEquipment(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/equipment/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOperationParametersGardenInfoAddReferenceEquipment(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/equipment/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOperationParametersGardenInfoRemoveReferenceEquipment(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/equipment/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<List<dynamic>> testOperationParametersGardenInfoGetRangeReferenceExtraGnome({Options options, dynamic input}) async {
    final path = '/GardenInfo/extraGnome/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOperationParametersGardenInfoSetReferenceExtraGnome(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/extraGnome/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOperationParametersGardenInfoUnsetReferenceExtraGnome(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/GardenInfo/~update/extraGnome/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<List<dynamic>> testOperationParametersGardenInfoGetRangeReferenceLawn({Options options, dynamic input}) async {
    final path = '/GardenInfo/lawn/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOperationParametersGardenInfoSetReferenceLawn(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/lawn/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOperationParametersGardenInfoUnsetReferenceLawn(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/GardenInfo/~update/lawn/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<List<dynamic>> testOperationParametersGardenInfoGetRangeReferenceWelcomeFlower({Options options, dynamic input}) async {
    final path = '/GardenInfo/welcomeFlower/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testOperationParametersGardenInfoGetRangeReferenceWorkingEquipment({Options options, dynamic input}) async {
    final path = '/GardenInfo/workingEquipment/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOperationParametersGardenInfoSetReferenceWorkingEquipment(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/workingEquipment/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOperationParametersGardenInfoAddReferenceWorkingEquipment(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/workingEquipment/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOperationParametersGardenInfoRemoveReferenceWorkingEquipment(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenInfo/~update/workingEquipment/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testOperationParametersGardenPlanGetTemplateGardenPlan({Options options}) async {
    final path = '/GardenPlan/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testOperationParametersGardenPlanGetRangeReferenceFlowers({Options options, dynamic input}) async {
    final path = '/GardenPlan/flowers/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testOperationParametersGardenPlanGetRangeReferenceGnome({Options options, dynamic input}) async {
    final path = '/GardenPlan/gnome/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOperationParametersGardenerInfoGetTemplateGardenerInfo({Options options}) async {
    final path = '/GardenerInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOperationParametersGardenerInfoRefreshInstanceTestOperationParametersGardenerInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/GardenerInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersGardenerInfoDeleteInstanceTestOperationParametersGardenerInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/GardenerInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOperationParametersGardenerInfoValidateUpdateInstanceTestOperationParametersGardenerInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/GardenerInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenerInfoUpdateInstanceTestOperationParametersGardenerInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/GardenerInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersGardenerInfoCreateGarden(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenerInfo/createGarden';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersGardenerInfoGrowFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenerInfo/growFlowers';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOperationParametersGardenerInfoMownTheLawn(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenerInfo/mownTheLawn';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenerInfoPickFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/GardenerInfo/pickFlowers';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesGnomeRefreshInstanceTestOperationParametersGnome(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Gnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGnomeInfoRefreshInstanceTestOperationParametersGnomeInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/GnomeInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesLawnGetTemplateLawn({Options options}) async {
    final path = '/Lawn/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOperationParametersDefaultTransferobjecttypesLawnRefreshInstanceTestOperationParametersLawn(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Lawn/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersLawnGetRangeReferenceExtraGnome({Options options, dynamic input}) async {
    final path = '/Lawn/extraGnome/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testOperationParametersLawnGetRangeReferenceNeighbours({Options options, dynamic input}) async {
    final path = '/Lawn/neighbours/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<List<dynamic>> testOperationParametersActorListFlorists(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/florists/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersActorCreateInstanceFlorists(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/florists/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersActorValidateCreateInstanceFlorists(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/florists/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersActorListGardeners(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/gardeners/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersActorCreateInstanceGardeners(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/gardeners/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersActorValidateCreateInstanceGardeners(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/gardeners/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersActorListGardens(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/gardens/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersActorCreateInstanceGardens(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/gardens/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersActorValidateCreateInstanceGardens(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/gardens/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersBouquetListDecoration(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Bouquet/decoration/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersBouquetListFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Bouquet/flowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersBouquetCreateInstanceFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Bouquet/~update/flowers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersBouquetValidateCreateInstanceFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Bouquet/~update/flowers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersBouquetListOrigin(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Bouquet/origin/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersBouquetListRedFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Bouquet/redFlowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersFlowerGardenListEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FlowerGarden/equipment/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFlowerGardenListExtraGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FlowerGarden/extraGnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersFlowerGardenListFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FlowerGarden/flowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFlowerGardenListGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FlowerGarden/gnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersFlowerGardenListLawn(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FlowerGarden/lawn/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersFlowerGardenListRedFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FlowerGarden/redFlowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenListEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/equipment/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenListExtraGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/extraGnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenListFirstWorkingEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/firstWorkingEquipment/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenListFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/flowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenCreateInstanceFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Garden/~update/flowers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenValidateCreateInstanceFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Garden/~update/flowers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenListGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/gnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenListLawn(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/lawn/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenListRedFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/redFlowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenListWorkingEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Garden/workingEquipment/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenInfoListDaisies(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/daisies/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenInfoListEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/equipment/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoListExtraGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/extraGnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoListFirstWorkingEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/firstWorkingEquipment/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenInfoListFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/flowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoListGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/gnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoListLawn(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/lawn/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersGardenInfoListOneDaisy(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/oneDaisy/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenInfoListRedFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/redFlowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersGardenInfoListWorkingEquipment(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/GardenInfo/workingEquipment/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersLawnListExtraGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Lawn/extraGnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersLawnListFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Lawn/flowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersLawnCreateInstanceFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Lawn/~update/flowers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersLawnValidateCreateInstanceFlowers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Lawn/~update/flowers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOperationParametersLawnListGnome(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Lawn/gnome/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersLawnListNeighbours(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Lawn/neighbours/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOperationParametersLawnListRedFlowers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Lawn/redFlowers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }
}
