//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOptionalType::Actor
//
//   Class: TestOptionalType::BankInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class BankInfoRepository {
  /// TEMPLATE (Default)
  Future<BankInfoStore> testOptionalTypeBankInfoDefault() async {
    final response = await locator<JudoApiClient>().testOptionalTypeBankInfoGetTemplateBankInfo();
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<BankInfoStore> testOptionalTypeBankInfoGetByIdentifier(BankInfoStore target, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final bankInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeBankInfoRefreshInstanceTestOptionalTypeBankInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(bankInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<BankInfoStore> testOptionalTypeBankInfoValidateForUpdate(BankInfoStore target) async {
    final bankInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankInfoForCreateAndUpdateFromBankInfoStore(target);
    final bankInfoResponse = await locator<JudoApiClient>()
        .testOptionalTypeBankInfoValidateUpdateInstanceTestOptionalTypeBankInfo(target.internal__signedIdentifier, bankInfoRequest);
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(bankInfoResponse);
  }

  /// DELETE
  Future<void> testOptionalTypeBankInfoDelete(BankInfoStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeBankInfoDeleteInstanceTestOptionalTypeBankInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<BankInfoStore> testOptionalTypeBankInfoUpdate(BankInfoStore target) async {
    final bankInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankInfoForCreateAndUpdateFromBankInfoStore(target);
    final bankInfoResponse =
        await locator<JudoApiClient>().testOptionalTypeBankInfoUpdateInstanceTestOptionalTypeBankInfo(target.internal__signedIdentifier, bankInfoRequest);
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(bankInfoResponse);
  }

  /// GET CREATE RANGE FOR bankAccounts
  Future<List<BankAccountInfoStore>> testOptionalTypeBankInfoRangeOfBankAccountsToCreate(BankInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    var bankInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankInfoBankAccountsFromBankInfoStore(target);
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

    bankInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountInfoListResponse = await locator<JudoApiClient>().testOptionalTypeBankInfoGetRangeReferenceBankAccounts(input: bankInfoRequest);

    return bankAccountInfoListResponse
        .map<BankAccountInfoStore>(ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo)
        .toList();
  }

  /// GET UPDATE RANGE FOR bankAccounts
  Future<List<BankAccountInfoStore>> testOptionalTypeBankInfoRangeOfBankAccountsToUpdate(BankInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    var bankInfoRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankInfoBankAccountsFromBankInfoStore(target);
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

    bankInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountInfoListResponse = await locator<JudoApiClient>().testOptionalTypeBankInfoGetRangeReferenceBankAccounts(input: bankInfoRequest);

    return bankAccountInfoListResponse
        .map<BankAccountInfoStore>(ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo)
        .toList();
  }

  /// SET bankAccounts (Collection)
  Future<void> testOptionalTypeBankInfoSetBankAccounts(BankInfoStore target, List<BankAccountInfoStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOptionalTypeBankInfoSetReferenceBankAccounts(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD bankAccounts
  Future<void> testOptionalTypeBankInfoAddBankAccounts(BankInfoStore target, List<BankAccountInfoStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOptionalTypeBankInfoAddReferenceBankAccounts(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE bankAccounts
  Future<void> testOptionalTypeBankInfoRemoveBankAccounts(BankInfoStore target, List<BankAccountInfoStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOptionalTypeBankInfoRemoveReferenceBankAccounts(target.internal__signedIdentifier, itemsToRemove);
  }
}
