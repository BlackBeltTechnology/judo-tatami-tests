//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: banks
//   Relation owner: TestOptionalType::Actor
//   Relation target: TestOptionalType::BankInfo
//   Access: true
//
//    Relation: TestOptionalType::Actor.banks (TestOptionalType::BankInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::BankInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForBanks {
  /// GET Collection (Access)
  Future<List<BankInfoStore>> testOptionalTypeActorBanksList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankInfoStore lastItem, bool reverse}) async {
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

    List<dynamic> bankInfoListResponse = await locator<JudoApiClient>().testOptionalTypeActorListBanks(null, input: queryCustomizer.toJson());
    return bankInfoListResponse.map<BankInfoStore>(ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo).toList();
  }

  /// CREATE (Access)
  Future<BankInfoStore> testOptionalTypeActorBanksCreate(BankInfoStore target) async {
    final bankInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankInfoForCreateAndUpdateFromBankInfoStore(target);
    final bankInfoResponse = await locator<JudoApiClient>().testOptionalTypeActorCreateInstanceBanks(null, bankInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(bankInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<BankInfoStore> testOptionalTypeActorBanksValidateForCreate(BankInfoStore target) async {
    final bankInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankInfoForCreateAndUpdateFromBankInfoStore(target);
    final bankInfoResponse = await locator<JudoApiClient>().testOptionalTypeActorValidateCreateInstanceBanks(null, bankInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(bankInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testOptionalTypeActorBanksDelete(BankInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<BankInfoStore> testOptionalTypeActorBanksUpdate(BankInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR bankAccounts
  Future<List<BankAccountInfoStore>> testOptionalTypeActorBanksRangeOfBankAccountsToCreate(BankInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoRangeOfBankAccountsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR bankAccounts
  Future<List<BankAccountInfoStore>> testOptionalTypeActorBanksRangeOfBankAccountsToUpdate(BankInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoRangeOfBankAccountsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET bankAccounts (Access) Collection
  Future<void> testOptionalTypeActorBanksSetBankAccounts(BankInfoStore target, List<BankAccountInfoStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoSetBankAccounts(target, selected);
  }

  /// ADD bankAccounts (Access)
  Future<void> testOptionalTypeActorBanksAddBankAccounts(BankInfoStore target, List<BankAccountInfoStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoAddBankAccounts(target, selected);
  }

  /// REMOVE bankAccounts (Access)
  Future<void> testOptionalTypeActorBanksRemoveBankAccounts(BankInfoStore target, List<BankAccountInfoStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoRemoveBankAccounts(target, selected);
  }
}
