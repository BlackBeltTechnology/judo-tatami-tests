//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOptionalType::Actor
//
//   Class: TestOptionalType::CompanyInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CompanyInfoRepository {
  /// TEMPLATE (Default)
  Future<CompanyInfoStore> testOptionalTypeCompanyInfoDefault() async {
    final response = await locator<JudoApiClient>().testOptionalTypeCompanyInfoGetTemplateCompanyInfo();
    return ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<CompanyInfoStore> testOptionalTypeCompanyInfoGetByIdentifier(CompanyInfoStore target, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerCompanyInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final companyInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeCompanyInfoRefreshInstanceTestOptionalTypeCompanyInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(companyInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<CompanyInfoStore> testOptionalTypeCompanyInfoValidateForUpdate(CompanyInfoStore target) async {
    final companyInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyInfoForCreateAndUpdateFromCompanyInfoStore(target);
    final companyInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeCompanyInfoValidateUpdateInstanceTestOptionalTypeCompanyInfo(target.internal__signedIdentifier, companyInfoRequest);
    return ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(companyInfoResponse);
  }

  /// DELETE
  Future<void> testOptionalTypeCompanyInfoDelete(CompanyInfoStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeCompanyInfoDeleteInstanceTestOptionalTypeCompanyInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<CompanyInfoStore> testOptionalTypeCompanyInfoUpdate(CompanyInfoStore target) async {
    final companyInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyInfoForCreateAndUpdateFromCompanyInfoStore(target);
    final companyInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeCompanyInfoUpdateInstanceTestOptionalTypeCompanyInfo(target.internal__signedIdentifier, companyInfoRequest);
    return ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(companyInfoResponse);
  }

  /// GET CREATE RANGE FOR mainAccount
  Future<List<BankAccountInfoStore>> testOptionalTypeCompanyInfoRangeOfMainAccountToCreate(CompanyInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    var companyInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputCompanyInfoMainAccountFromCompanyInfoStore(target);
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccountInfo();
    var seek = TestOptionalTypeExtensionSeekBankAccountInfo();

    var orderBy = TestOptionalTypeExtensionOrderingTypeBankAccountInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'balance') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.balance.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'bankName') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.bankName.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'credit') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.credit.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'deposit') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.deposit.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'number') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.number.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'withdrawal') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.withdrawal.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    companyInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountInfoListResponse =
        await locator<JudoApiClient>().testOptionalTypeCompanyInfoGetRangeReferenceMainAccount(input: companyInfoRequest);

    return bankAccountInfoListResponse
        .map<BankAccountInfoStore>(ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo)
        .toList();
  }

  /// GET UPDATE RANGE FOR mainAccount
  Future<List<BankAccountInfoStore>> testOptionalTypeCompanyInfoRangeOfMainAccountToUpdate(CompanyInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    var companyInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputCompanyInfoMainAccountFromCompanyInfoStore(target);
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccountInfo();
    var seek = TestOptionalTypeExtensionSeekBankAccountInfo();

    var orderBy = TestOptionalTypeExtensionOrderingTypeBankAccountInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'balance') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.balance.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'bankName') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.bankName.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'credit') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.credit.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'deposit') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.deposit.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'number') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.number.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'withdrawal') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.withdrawal.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    companyInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountInfoListResponse =
        await locator<JudoApiClient>().testOptionalTypeCompanyInfoGetRangeReferenceMainAccount(input: companyInfoRequest);

    return bankAccountInfoListResponse
        .map<BankAccountInfoStore>(ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo)
        .toList();
  }

  /// SET mainAccount (Single)
  Future<void> testOptionalTypeCompanyInfoSetMainAccount(CompanyInfoStore target, BankAccountInfoStore selected) async {
    return await locator<JudoApiClient>().testOptionalTypeCompanyInfoSetReferenceMainAccount(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET mainAccount
  Future<void> testOptionalTypeCompanyInfoUnsetMainAccount(CompanyInfoStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeCompanyInfoUnsetReferenceMainAccount(target.internal__signedIdentifier);
  }

  /// OPERATION init
  Future<void> testOptionalTypeCompanyInfoInit() async {
    return await locator<JudoApiClient>().testOptionalTypeCompanyInfoInit(null, null);
  }
}
