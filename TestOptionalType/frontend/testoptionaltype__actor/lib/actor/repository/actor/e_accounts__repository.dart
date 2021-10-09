//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: eAccounts
//   Relation owner: TestOptionalType::Actor
//   Relation target: TestOptionalType::BankAccount
//   Access: true
//
//    Relation: TestOptionalType::Actor.eAccounts (TestOptionalType::BankAccount) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::BankAccount behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForEAccounts {
  /// GET Collection (Access)
  Future<List<BankAccountStore>> testOptionalTypeActorEAccountsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccount();
    var seek = TestOptionalTypeExtensionSeekBankAccount();

    var orderBy = TestOptionalTypeExtensionOrderingTypeBankAccount();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesBankAccount(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> bankAccountListResponse = await locator<JudoApiClient>().testOptionalTypeActorListEAccounts(null, input: queryCustomizer.toJson());
    return bankAccountListResponse.map<BankAccountStore>(ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount).toList();
  }

  /// CREATE (Access)
  Future<BankAccountStore> testOptionalTypeActorEAccountsCreate(BankAccountStore target) async {
    final bankAccountForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountForCreateAndUpdateFromBankAccountStore(target);
    final bankAccountResponse = await locator<JudoApiClient>().testOptionalTypeActorCreateInstanceEAccounts(null, bankAccountForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(bankAccountResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<BankAccountStore> testOptionalTypeActorEAccountsValidateForCreate(BankAccountStore target) async {
    final bankAccountForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountForCreateAndUpdateFromBankAccountStore(target);
    final bankAccountResponse = await locator<JudoApiClient>().testOptionalTypeActorValidateCreateInstanceEAccounts(null, bankAccountForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(bankAccountResponse);
  }

  /// DELETE (Access)
  Future<void> testOptionalTypeActorEAccountsDelete(BankAccountStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountDelete(target);
  }

  /// UPDATE  (Access)
  Future<BankAccountStore> testOptionalTypeActorEAccountsUpdate(BankAccountStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR bank
  Future<List<BankStore>> testOptionalTypeActorEAccountsRangeOfBankToCreate(BankAccountStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountRangeOfBankToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR bank
  Future<List<BankStore>> testOptionalTypeActorEAccountsRangeOfBankToUpdate(BankAccountStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountRangeOfBankToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET bank (Access) Single
  Future<void> testOptionalTypeActorEAccountsSetBank(BankAccountStore target, BankStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountSetBank(target, selected);
  }

  /// UNSET bank (Access)
  Future<void> testOptionalTypeActorEAccountsUnsetBank(BankAccountStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountUnsetBank(target);
  }
}
