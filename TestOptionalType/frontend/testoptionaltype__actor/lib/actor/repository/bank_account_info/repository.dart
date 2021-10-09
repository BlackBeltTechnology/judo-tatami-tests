//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOptionalType::Actor
//
//   Class: TestOptionalType::BankAccountInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class BankAccountInfoRepository {
  /// TEMPLATE (Default)
  Future<BankAccountInfoStore> testOptionalTypeBankAccountInfoDefault() async {
    final response = await locator<JudoApiClient>().testOptionalTypeBankAccountInfoGetTemplateBankAccountInfo();
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<BankAccountInfoStore> testOptionalTypeBankAccountInfoGetByIdentifier(BankAccountInfoStore target, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccountInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final bankAccountInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeBankAccountInfoRefreshInstanceTestOptionalTypeBankAccountInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(bankAccountInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<BankAccountInfoStore> testOptionalTypeBankAccountInfoValidateForUpdate(BankAccountInfoStore target) async {
    final bankAccountInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountInfoForCreateAndUpdateFromBankAccountInfoStore(target);
    final bankAccountInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeBankAccountInfoValidateUpdateInstanceTestOptionalTypeBankAccountInfo(target.internal__signedIdentifier, bankAccountInfoRequest);
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(bankAccountInfoResponse);
  }

  /// DELETE
  Future<void> testOptionalTypeBankAccountInfoDelete(BankAccountInfoStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeBankAccountInfoDeleteInstanceTestOptionalTypeBankAccountInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<BankAccountInfoStore> testOptionalTypeBankAccountInfoUpdate(BankAccountInfoStore target) async {
    final bankAccountInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountInfoForCreateAndUpdateFromBankAccountInfoStore(target);
    final bankAccountInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeBankAccountInfoUpdateInstanceTestOptionalTypeBankAccountInfo(target.internal__signedIdentifier, bankAccountInfoRequest);
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(bankAccountInfoResponse);
  }

  /// GET CREATE RANGE FOR bank
  Future<List<BankInfoStore>> testOptionalTypeBankAccountInfoRangeOfBankToCreate(BankAccountInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankInfoStore lastItem, bool reverse}) async {
    var bankAccountInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankAccountInfoBankFromBankAccountInfoStore(target);
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankInfo();
    var seek = TestOptionalTypeExtensionSeekBankInfo();

    var orderBy = TestOptionalTypeExtensionOrderingTypeBankInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'address') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.address.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesBankInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    bankAccountInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankInfoListResponse = await locator<JudoApiClient>().testOptionalTypeBankAccountInfoGetRangeReferenceBank(input: bankAccountInfoRequest);

    return bankInfoListResponse.map<BankInfoStore>(ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo).toList();
  }

  /// GET UPDATE RANGE FOR bank
  Future<List<BankInfoStore>> testOptionalTypeBankAccountInfoRangeOfBankToUpdate(BankAccountInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankInfoStore lastItem, bool reverse}) async {
    var bankAccountInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankAccountInfoBankFromBankAccountInfoStore(target);
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankInfo();
    var seek = TestOptionalTypeExtensionSeekBankInfo();

    var orderBy = TestOptionalTypeExtensionOrderingTypeBankInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'address') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.address.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesBankInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    bankAccountInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankInfoListResponse = await locator<JudoApiClient>().testOptionalTypeBankAccountInfoGetRangeReferenceBank(input: bankAccountInfoRequest);

    return bankInfoListResponse.map<BankInfoStore>(ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo).toList();
  }

  /// SET bank (Single)
  Future<void> testOptionalTypeBankAccountInfoSetBank(BankAccountInfoStore target, BankInfoStore selected) async {
    return await locator<JudoApiClient>().testOptionalTypeBankAccountInfoSetReferenceBank(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET bank
  Future<void> testOptionalTypeBankAccountInfoUnsetBank(BankAccountInfoStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeBankAccountInfoUnsetReferenceBank(target.internal__signedIdentifier);
  }
}
