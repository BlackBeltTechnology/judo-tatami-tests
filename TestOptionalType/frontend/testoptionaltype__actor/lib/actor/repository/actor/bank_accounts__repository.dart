//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: bankAccounts
//   Relation owner: TestOptionalType::Actor
//   Relation target: TestOptionalType::BankAccountInfo
//   Access: true
//
//    Relation: TestOptionalType::Actor.bankAccounts (TestOptionalType::BankAccountInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::BankAccountInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForBankAccounts {
  /// GET Collection (Access)
  Future<List<BankAccountInfoStore>> testOptionalTypeActorBankAccountsList(
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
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

    List<dynamic> bankAccountInfoListResponse = await locator<JudoApiClient>().testOptionalTypeActorListBankAccounts(null, input: queryCustomizer.toJson());
    return bankAccountInfoListResponse
        .map<BankAccountInfoStore>(ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo)
        .toList();
  }

  /// CREATE (Access)
  Future<BankAccountInfoStore> testOptionalTypeActorBankAccountsCreate(BankAccountInfoStore target) async {
    final bankAccountInfoForCreateAndUpdateRequest =
        ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountInfoForCreateAndUpdateFromBankAccountInfoStore(target);
    final bankAccountInfoResponse =
        await locator<JudoApiClient>().testOptionalTypeActorCreateInstanceBankAccounts(null, bankAccountInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(bankAccountInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<BankAccountInfoStore> testOptionalTypeActorBankAccountsValidateForCreate(BankAccountInfoStore target) async {
    final bankAccountInfoForCreateAndUpdateRequest =
        ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountInfoForCreateAndUpdateFromBankAccountInfoStore(target);
    final bankAccountInfoResponse =
        await locator<JudoApiClient>().testOptionalTypeActorValidateCreateInstanceBankAccounts(null, bankAccountInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(bankAccountInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testOptionalTypeActorBankAccountsDelete(BankAccountInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<BankAccountInfoStore> testOptionalTypeActorBankAccountsUpdate(BankAccountInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR bank
  Future<List<BankInfoStore>> testOptionalTypeActorBankAccountsRangeOfBankToCreate(BankAccountInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoRangeOfBankToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR bank
  Future<List<BankInfoStore>> testOptionalTypeActorBankAccountsRangeOfBankToUpdate(BankAccountInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoRangeOfBankToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET bank (Access) Single
  Future<void> testOptionalTypeActorBankAccountsSetBank(BankAccountInfoStore target, BankInfoStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoSetBank(target, selected);
  }

  /// UNSET bank (Access)
  Future<void> testOptionalTypeActorBankAccountsUnsetBank(BankAccountInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoUnsetBank(target);
  }
}
