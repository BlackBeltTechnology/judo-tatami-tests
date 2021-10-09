//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: eBanks
//   Relation owner: TestOptionalType::Actor
//   Relation target: TestOptionalType::Bank
//   Access: true
//
//    Relation: TestOptionalType::Actor.eBanks (TestOptionalType::Bank) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::Bank behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForEBanks {
  /// GET Collection (Access)
  Future<List<BankStore>> testOptionalTypeActorEBanksList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBank();
    var seek = TestOptionalTypeExtensionSeekBank();

    var orderBy = TestOptionalTypeExtensionOrderingTypeBank();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeBankAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesBank(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> bankListResponse = await locator<JudoApiClient>().testOptionalTypeActorListEBanks(null, input: queryCustomizer.toJson());
    return bankListResponse.map<BankStore>(ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank).toList();
  }

  /// CREATE (Access)
  Future<BankStore> testOptionalTypeActorEBanksCreate(BankStore target) async {
    final bankForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankForCreateAndUpdateFromBankStore(target);
    final bankResponse = await locator<JudoApiClient>().testOptionalTypeActorCreateInstanceEBanks(null, bankForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(bankResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<BankStore> testOptionalTypeActorEBanksValidateForCreate(BankStore target) async {
    final bankForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankForCreateAndUpdateFromBankStore(target);
    final bankResponse = await locator<JudoApiClient>().testOptionalTypeActorValidateCreateInstanceEBanks(null, bankForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(bankResponse);
  }

  /// DELETE (Access)
  Future<void> testOptionalTypeActorEBanksDelete(BankStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankDelete(target);
  }

  /// UPDATE  (Access)
  Future<BankStore> testOptionalTypeActorEBanksUpdate(BankStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR bankAccounts
  Future<List<BankAccountStore>> testOptionalTypeActorEBanksRangeOfBankAccountsToCreate(BankStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankRangeOfBankAccountsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR bankAccounts
  Future<List<BankAccountStore>> testOptionalTypeActorEBanksRangeOfBankAccountsToUpdate(BankStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankRangeOfBankAccountsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET bankAccounts (Access) Collection
  Future<void> testOptionalTypeActorEBanksSetBankAccounts(BankStore target, List<BankAccountStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankSetBankAccounts(target, selected);
  }

  /// ADD bankAccounts (Access)
  Future<void> testOptionalTypeActorEBanksAddBankAccounts(BankStore target, List<BankAccountStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAddBankAccounts(target, selected);
  }

  /// REMOVE bankAccounts (Access)
  Future<void> testOptionalTypeActorEBanksRemoveBankAccounts(BankStore target, List<BankAccountStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankRemoveBankAccounts(target, selected);
  }
}
