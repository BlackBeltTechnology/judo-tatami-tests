//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOptionalType::Actor
//
//   Class: TestOptionalType::BankAccount behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class BankAccountRepository {
  /// TEMPLATE (Default)
  Future<BankAccountStore> testOptionalTypeBankAccountDefault() async {
    final response = await locator<JudoApiClient>().testOptionalTypeDefaultTransferobjecttypesBankAccountGetTemplateBankAccount();
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<BankAccountStore> testOptionalTypeBankAccountGetByIdentifier(BankAccountStore target, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccount();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final bankAccountResponse = await locator<JudoApiClient>().testOptionalTypeDefaultTransferobjecttypesBankAccountRefreshInstanceTestOptionalTypeBankAccount(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(bankAccountResponse);
  }

  /// VALIDATE UPDATE
  Future<BankAccountStore> testOptionalTypeBankAccountValidateForUpdate(BankAccountStore target) async {
    final bankAccountRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountForCreateAndUpdateFromBankAccountStore(target);
    final bankAccountResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesBankAccountValidateUpdateInstanceTestOptionalTypeBankAccount(
            target.internal__signedIdentifier, bankAccountRequest);
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(bankAccountResponse);
  }

  /// DELETE
  Future<void> testOptionalTypeBankAccountDelete(BankAccountStore target) async {
    return await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesBankAccountDeleteInstanceTestOptionalTypeBankAccount(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<BankAccountStore> testOptionalTypeBankAccountUpdate(BankAccountStore target) async {
    final bankAccountRequest = ActorRepositoryStoreMapper.createTestOptionalTypeBankAccountForCreateAndUpdateFromBankAccountStore(target);
    final bankAccountResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesBankAccountUpdateInstanceTestOptionalTypeBankAccount(target.internal__signedIdentifier, bankAccountRequest);
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(bankAccountResponse);
  }

  /// GET CREATE RANGE FOR bank
  Future<List<BankStore>> testOptionalTypeBankAccountRangeOfBankToCreate(BankAccountStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankStore lastItem, bool reverse}) async {
    var bankAccountRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankAccountBankFromBankAccountStore(target);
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

    bankAccountRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankListResponse = await locator<JudoApiClient>().testOptionalTypeBankAccountGetRangeReferenceBank(input: bankAccountRequest);

    return bankListResponse.map<BankStore>(ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank).toList();
  }

  /// GET UPDATE RANGE FOR bank
  Future<List<BankStore>> testOptionalTypeBankAccountRangeOfBankToUpdate(BankAccountStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankStore lastItem, bool reverse}) async {
    var bankAccountRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputBankAccountBankFromBankAccountStore(target);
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

    bankAccountRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankListResponse = await locator<JudoApiClient>().testOptionalTypeBankAccountGetRangeReferenceBank(input: bankAccountRequest);

    return bankListResponse.map<BankStore>(ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank).toList();
  }

  /// SET bank (Single)
  Future<void> testOptionalTypeBankAccountSetBank(BankAccountStore target, BankStore selected) async {
    return await locator<JudoApiClient>().testOptionalTypeBankAccountSetReferenceBank(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET bank
  Future<void> testOptionalTypeBankAccountUnsetBank(BankAccountStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeBankAccountUnsetReferenceBank(target.internal__signedIdentifier);
  }
}
