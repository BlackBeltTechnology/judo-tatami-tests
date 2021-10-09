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

  Future<JudoMetaData> testTemplateRefactorActorMetadata({Options options}) async {
    final path = '/Actor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> testTemplateRefactorDentistGetTemplateDentist({Options options}) async {
    final path = '/Dentist/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTemplateRefactorDentistRefreshInstanceTestTemplateRefactorDentist(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Dentist/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTemplateRefactorDentistDeleteInstanceTestTemplateRefactorDentist(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Dentist/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTemplateRefactorDentistValidateUpdateInstanceTestTemplateRefactorDentist(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Dentist/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorDentistUpdateInstanceTestTemplateRefactorDentist(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorDentistGetRangeReferenceShops({Options options, dynamic input}) async {
    final path = '/Dentist/shops/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testTemplateRefactorDentistSetReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update/shops/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorDentistAddReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update/shops/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorDentistRemoveReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update/shops/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<List<dynamic>> testTemplateRefactorDentistGetRangeReferenceShopsStrangeNameRelation({Options options, dynamic input}) async {
    final path = '/Dentist/shops_strange_NameRelation/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testTemplateRefactorDentistSetReferenceShopsStrangeNameRelation(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update/shops_strange_NameRelation/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorDentistAddReferenceShopsStrangeNameRelation(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update/shops_strange_NameRelation/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorDentistRemoveReferenceShopsStrangeNameRelation(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Dentist/~update/shops_strange_NameRelation/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testTemplateRefactorFarmerGetTemplateFarmer({Options options}) async {
    final path = '/Farmer/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTemplateRefactorFarmerRefreshInstanceTestTemplateRefactorFarmer(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Farmer/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTemplateRefactorFarmerDeleteInstanceTestTemplateRefactorFarmer(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Farmer/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTemplateRefactorFarmerValidateUpdateInstanceTestTemplateRefactorFarmer(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Farmer/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorFarmerUpdateInstanceTestTemplateRefactorFarmer(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Farmer/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorFarmerGetRangeReferenceShops({Options options, dynamic input}) async {
    final path = '/Farmer/shops/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testTemplateRefactorFarmerSetReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Farmer/~update/shops/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorFarmerAddReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Farmer/~update/shops/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorFarmerRemoveReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Farmer/~update/shops/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testTemplateRefactorHairDresserGetTemplateHairDresser({Options options}) async {
    final path = '/HairDresser/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTemplateRefactorHairDresserRefreshInstanceTestTemplateRefactorHairDresser(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/HairDresser/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTemplateRefactorHairDresserDeleteInstanceTestTemplateRefactorHairDresser(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/HairDresser/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTemplateRefactorHairDresserValidateUpdateInstanceTestTemplateRefactorHairDresser(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/HairDresser/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorHairDresserUpdateInstanceTestTemplateRefactorHairDresser(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/HairDresser/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorHairDresserGetRangeReferenceShops({Options options, dynamic input}) async {
    final path = '/HairDresser/shops/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testTemplateRefactorHairDresserSetReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/HairDresser/~update/shops/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorHairDresserAddReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/HairDresser/~update/shops/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorHairDresserRemoveReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/HairDresser/~update/shops/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testTemplateRefactorOwnerInfoGetTemplateOwnerInfo({Options options}) async {
    final path = '/OwnerInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testTemplateRefactorOwnerInfoRefreshInstanceTestTemplateRefactorOwnerInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/OwnerInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testTemplateRefactorOwnerInfoDeleteInstanceTestTemplateRefactorOwnerInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/OwnerInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testTemplateRefactorOwnerInfoValidateUpdateInstanceTestTemplateRefactorOwnerInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/OwnerInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorOwnerInfoUpdateInstanceTestTemplateRefactorOwnerInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/OwnerInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorOwnerInfoGetRangeReferenceShops({Options options, dynamic input}) async {
    final path = '/OwnerInfo/shops/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testTemplateRefactorOwnerInfoSetReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/OwnerInfo/~update/shops/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorOwnerInfoAddReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/OwnerInfo/~update/shops/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testTemplateRefactorOwnerInfoRemoveReferenceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/OwnerInfo/~update/shops/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testTemplateRefactorStrangePackageNameShopsGiftShopRefreshInstanceTestTemplateRefactorStrangePackageNameShopsGiftShop(
      String xJudoSignedIdentifier,
      {dynamic input,
      Options options}) async {
    final path = '/strange_packageName_shops/GiftShop/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketGetTemplateOrganicMarket({Options options}) async {
    final path = '/strange_packageName_shops/marketsOtherStrange_name_for_APackage/OrganicMarket/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketRefreshInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
          String xJudoSignedIdentifier,
          {dynamic input,
          Options options}) async {
    final path = '/strange_packageName_shops/marketsOtherStrange_name_for_APackage/OrganicMarket/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDeleteInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
          String xJudoSignedIdentifier,
          {Options options}) async {
    final path = '/strange_packageName_shops/marketsOtherStrange_name_for_APackage/OrganicMarket/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketValidateUpdateInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
          String xJudoSignedIdentifier, dynamic input,
          {Options options}) async {
    final path = '/strange_packageName_shops/marketsOtherStrange_name_for_APackage/OrganicMarket/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketUpdateInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
          String xJudoSignedIdentifier, dynamic input,
          {Options options}) async {
    final path = '/strange_packageName_shops/marketsOtherStrange_name_for_APackage/OrganicMarket/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorStrangePackageNameShopsServicesHairSalonRefreshInstanceTestTemplateRefactorStrangePackageNameShopsServicesHairSalon(
      String xJudoSignedIdentifier,
      {dynamic input,
      Options options}) async {
    final path = '/strange_packageName_shops/services/HairSalon/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic>
      testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicRefreshInstanceTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic(
          String xJudoSignedIdentifier,
          {dynamic input,
          Options options}) async {
    final path = '/strange_packageName_shops/services/medicalServices/DentalClinic/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic>
      testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketRefreshInstanceTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
          String xJudoSignedIdentifier,
          {dynamic input,
          Options options}) async {
    final path = '/strange_packageName_shops/services/medicalServices/OrganicMarket/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorActorListDentists(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/dentists/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorCreateInstanceDentists(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/dentists/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorValidateCreateInstanceDentists(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/dentists/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorActorListFarmers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/farmers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorCreateInstanceFarmers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/farmers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorValidateCreateInstanceFarmers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/farmers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorActorListHairDressers(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/hairDressers/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorCreateInstanceHairDressers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/hairDressers/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorValidateCreateInstanceHairDressers(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/hairDressers/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorActorListOwners(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/owners/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorCreateInstanceOwners(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/owners/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorActorValidateCreateInstanceOwners(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/owners/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorDentistListShops(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Dentist/shops/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorDentistListShopsStrangeNameRelation(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Dentist/shops_strange_NameRelation/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorFarmerListShops(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Farmer/shops/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorFarmerCreateInstanceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Farmer/~update/shops/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testTemplateRefactorFarmerValidateCreateInstanceShops(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Farmer/~update/shops/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorHairDresserListShops(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/HairDresser/shops/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testTemplateRefactorOwnerInfoListShops(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/OwnerInfo/shops/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }
}
