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

  Future<JudoMetaData> testOptionalTypeActorMetadata({Options options}) async {
    final path = '/Actor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankGetTemplateBank({Options options}) async {
    final path = '/Bank/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankRefreshInstanceTestOptionalTypeBank(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Bank/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeDefaultTransferobjecttypesBankDeleteInstanceTestOptionalTypeBank(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Bank/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankValidateUpdateInstanceTestOptionalTypeBank(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Bank/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankUpdateInstanceTestOptionalTypeBank(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Bank/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeBankGetRangeReferenceBankAccounts({Options options, dynamic input}) async {
    final path = '/Bank/bankAccounts/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOptionalTypeBankSetReferenceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Bank/~update/bankAccounts/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeBankAddReferenceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Bank/~update/bankAccounts/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeBankRemoveReferenceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Bank/~update/bankAccounts/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankAccountGetTemplateBankAccount({Options options}) async {
    final path = '/BankAccount/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankAccountRefreshInstanceTestOptionalTypeBankAccount(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/BankAccount/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeDefaultTransferobjecttypesBankAccountDeleteInstanceTestOptionalTypeBankAccount(String xJudoSignedIdentifier,
      {Options options}) async {
    final path = '/BankAccount/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankAccountValidateUpdateInstanceTestOptionalTypeBankAccount(
      String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/BankAccount/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesBankAccountUpdateInstanceTestOptionalTypeBankAccount(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/BankAccount/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeBankAccountGetRangeReferenceBank({Options options, dynamic input}) async {
    final path = '/BankAccount/bank/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOptionalTypeBankAccountSetReferenceBank(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankAccount/~update/bank/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeBankAccountUnsetReferenceBank(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/BankAccount/~update/bank/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeBankAccountInfoGetTemplateBankAccountInfo({Options options}) async {
    final path = '/BankAccountInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOptionalTypeBankAccountInfoRefreshInstanceTestOptionalTypeBankAccountInfo(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/BankAccountInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeBankAccountInfoDeleteInstanceTestOptionalTypeBankAccountInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/BankAccountInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeBankAccountInfoValidateUpdateInstanceTestOptionalTypeBankAccountInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/BankAccountInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeBankAccountInfoUpdateInstanceTestOptionalTypeBankAccountInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/BankAccountInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeBankAccountInfoGetRangeReferenceBank({Options options, dynamic input}) async {
    final path = '/BankAccountInfo/bank/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOptionalTypeBankAccountInfoSetReferenceBank(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankAccountInfo/~update/bank/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeBankAccountInfoUnsetReferenceBank(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/BankAccountInfo/~update/bank/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeBankInfoGetTemplateBankInfo({Options options}) async {
    final path = '/BankInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOptionalTypeBankInfoRefreshInstanceTestOptionalTypeBankInfo(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/BankInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeBankInfoDeleteInstanceTestOptionalTypeBankInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/BankInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeBankInfoValidateUpdateInstanceTestOptionalTypeBankInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeBankInfoUpdateInstanceTestOptionalTypeBankInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeBankInfoGetRangeReferenceBankAccounts({Options options, dynamic input}) async {
    final path = '/BankInfo/bankAccounts/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOptionalTypeBankInfoSetReferenceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~update/bankAccounts/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeBankInfoAddReferenceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~update/bankAccounts/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeBankInfoRemoveReferenceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~update/bankAccounts/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesCompanyGetTemplateCompany({Options options}) async {
    final path = '/Company/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesCompanyRefreshInstanceTestOptionalTypeCompany(String xJudoSignedIdentifier,
      {dynamic input, Options options}) async {
    final path = '/Company/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeDefaultTransferobjecttypesCompanyDeleteInstanceTestOptionalTypeCompany(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Company/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesCompanyValidateUpdateInstanceTestOptionalTypeCompany(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Company/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeDefaultTransferobjecttypesCompanyUpdateInstanceTestOptionalTypeCompany(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/Company/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeCompanyGetRangeReferenceMainBankAccount({Options options, dynamic input}) async {
    final path = '/Company/mainBankAccount/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOptionalTypeCompanySetReferenceMainBankAccount(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Company/~update/mainBankAccount/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeCompanyUnsetReferenceMainBankAccount(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/Company/~update/mainBankAccount/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeCompanyInfoGetTemplateCompanyInfo({Options options}) async {
    final path = '/CompanyInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testOptionalTypeCompanyInfoRefreshInstanceTestOptionalTypeCompanyInfo(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/CompanyInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeCompanyInfoDeleteInstanceTestOptionalTypeCompanyInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/CompanyInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testOptionalTypeCompanyInfoValidateUpdateInstanceTestOptionalTypeCompanyInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/CompanyInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeCompanyInfoUpdateInstanceTestOptionalTypeCompanyInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/CompanyInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testOptionalTypeCompanyInfoInit(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/CompanyInfo/init';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeCompanyInfoGetRangeReferenceMainAccount({Options options, dynamic input}) async {
    final path = '/CompanyInfo/mainAccount/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testOptionalTypeCompanyInfoSetReferenceMainAccount(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/CompanyInfo/~update/mainAccount/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testOptionalTypeCompanyInfoUnsetReferenceMainAccount(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/CompanyInfo/~update/mainAccount/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<List<dynamic>> testOptionalTypeActorListBankAccounts(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/bankAccounts/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorCreateInstanceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/bankAccounts/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorValidateCreateInstanceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/bankAccounts/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeActorListBanks(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/banks/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorCreateInstanceBanks(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/banks/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorValidateCreateInstanceBanks(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/banks/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeActorListCompanies(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/companies/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorCreateInstanceCompanies(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/companies/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorValidateCreateInstanceCompanies(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/companies/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeActorListEAccounts(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/eAccounts/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorCreateInstanceEAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/eAccounts/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorValidateCreateInstanceEAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/eAccounts/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeActorListEBanks(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/eBanks/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorCreateInstanceEBanks(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/eBanks/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorValidateCreateInstanceEBanks(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/eBanks/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeActorListECompanies(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/eCompanies/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorCreateInstanceECompanies(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/eCompanies/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeActorValidateCreateInstanceECompanies(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/eCompanies/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeBankListBankAccounts(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Bank/bankAccounts/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeBankAccountListBank(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/BankAccount/bank/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeBankAccountInfoListBank(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/BankAccountInfo/bank/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeBankInfoListBankAccounts(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/BankInfo/bankAccounts/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeBankInfoCreateInstanceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~update/bankAccounts/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeBankInfoValidateCreateInstanceBankAccounts(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/BankInfo/~update/bankAccounts/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeCompanyListBankAccounts(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Company/bankAccounts/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeCompanyListMainBankAccount(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Company/mainBankAccount/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testOptionalTypeCompanyInfoListBankAccounts(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/CompanyInfo/bankAccounts/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testOptionalTypeCompanyInfoListMainAccount(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/CompanyInfo/mainAccount/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }
}
