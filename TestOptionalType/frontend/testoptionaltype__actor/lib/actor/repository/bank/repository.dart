//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOptionalType::Actor
//
//   Class: TestOptionalType::Bank behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class BankRepository {
  /// TEMPLATE (Default)
  Future<BankStore> testOptionalTypeBankDefault() async {
    final response = await locator<JudoApiClient>().testOptionalTypeDefaultTransferobjecttypesBankGetTemplateBank();
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<BankStore> testOptionalTypeBankGetByIdentifier(BankStore target, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBank();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final bankResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesBankRefreshInstanceTestOptionalTypeBank(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(bankResponse);
  }

  /// VALIDATE UPDATE
  Future<BankStore> testOptionalTypeBankValidateForUpdate(BankStore target) async {
    final bankRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankForCreateAndUpdateFromBankStore(target);
    final bankResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesBankValidateUpdateInstanceTestOptionalTypeBank(target.internal__signedIdentifier, bankRequest);
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(bankResponse);
  }

  /// DELETE
  Future<void> testOptionalTypeBankDelete(BankStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeDefaultTransferobjecttypesBankDeleteInstanceTestOptionalTypeBank(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<BankStore> testOptionalTypeBankUpdate(BankStore target) async {
    final bankRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankForCreateAndUpdateFromBankStore(target);
    final bankResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesBankUpdateInstanceTestOptionalTypeBank(target.internal__signedIdentifier, bankRequest);
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(bankResponse);
  }

  /// GET CREATE RANGE FOR bankAccounts
  Future<List<BankAccountStore>> testOptionalTypeBankRangeOfBankAccountsToCreate(BankStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    var bankRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankBankAccountsFromBankStore(target);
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

    bankRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountListResponse = await locator<JudoApiClient>().testOptionalTypeBankGetRangeReferenceBankAccounts(input: bankRequest);

    return bankAccountListResponse.map<BankAccountStore>(ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount).toList();
  }

  /// GET UPDATE RANGE FOR bankAccounts
  Future<List<BankAccountStore>> testOptionalTypeBankRangeOfBankAccountsToUpdate(BankStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    var bankRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankBankAccountsFromBankStore(target);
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

    bankRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountListResponse = await locator<JudoApiClient>().testOptionalTypeBankGetRangeReferenceBankAccounts(input: bankRequest);

    return bankAccountListResponse.map<BankAccountStore>(ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount).toList();
  }

  /// SET bankAccounts (Collection)
  Future<void> testOptionalTypeBankSetBankAccounts(BankStore target, List<BankAccountStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOptionalTypeBankSetReferenceBankAccounts(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD bankAccounts
  Future<void> testOptionalTypeBankAddBankAccounts(BankStore target, List<BankAccountStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOptionalTypeBankAddReferenceBankAccounts(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE bankAccounts
  Future<void> testOptionalTypeBankRemoveBankAccounts(BankStore target, List<BankAccountStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOptionalTypeBankRemoveReferenceBankAccounts(target.internal__signedIdentifier, itemsToRemove);
  }
}
