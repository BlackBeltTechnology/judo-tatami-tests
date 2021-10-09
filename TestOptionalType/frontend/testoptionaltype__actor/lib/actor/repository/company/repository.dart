//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOptionalType::Actor
//
//   Class: TestOptionalType::Company behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CompanyRepository {
  /// TEMPLATE (Default)
  Future<CompanyStore> testOptionalTypeCompanyDefault() async {
    final response = await locator<JudoApiClient>().testOptionalTypeDefaultTransferobjecttypesCompanyGetTemplateCompany();
    return ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<CompanyStore> testOptionalTypeCompanyGetByIdentifier(CompanyStore target, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerCompany();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final companyResponse = await locator<JudoApiClient>().testOptionalTypeDefaultTransferobjecttypesCompanyRefreshInstanceTestOptionalTypeCompany(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany(companyResponse);
  }

  /// VALIDATE UPDATE
  Future<CompanyStore> testOptionalTypeCompanyValidateForUpdate(CompanyStore target) async {
    final companyRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyForCreateAndUpdateFromCompanyStore(target);
    final companyResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesCompanyValidateUpdateInstanceTestOptionalTypeCompany(target.internal__signedIdentifier, companyRequest);
    return ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany(companyResponse);
  }

  /// DELETE
  Future<void> testOptionalTypeCompanyDelete(CompanyStore target) async {
    return await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesCompanyDeleteInstanceTestOptionalTypeCompany(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<CompanyStore> testOptionalTypeCompanyUpdate(CompanyStore target) async {
    final companyRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyForCreateAndUpdateFromCompanyStore(target);
    final companyResponse = await locator<JudoApiClient>()
        .testOptionalTypeDefaultTransferobjecttypesCompanyUpdateInstanceTestOptionalTypeCompany(target.internal__signedIdentifier, companyRequest);
    return ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany(companyResponse);
  }

  /// GET CREATE RANGE FOR mainBankAccount
  Future<List<BankAccountStore>> testOptionalTypeCompanyRangeOfMainBankAccountToCreate(CompanyStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    var companyRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputCompanyMainBankAccountFromCompanyStore(target);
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

    companyRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountListResponse = await locator<JudoApiClient>().testOptionalTypeCompanyGetRangeReferenceMainBankAccount(input: companyRequest);

    return bankAccountListResponse.map<BankAccountStore>(ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount).toList();
  }

  /// GET UPDATE RANGE FOR mainBankAccount
  Future<List<BankAccountStore>> testOptionalTypeCompanyRangeOfMainBankAccountToUpdate(CompanyStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    var companyRequest = ActorRepositoryStoreMapper.createTestOptionalTypeExtensionGetRangeInputCompanyMainBankAccountFromCompanyStore(target);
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

    companyRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> bankAccountListResponse = await locator<JudoApiClient>().testOptionalTypeCompanyGetRangeReferenceMainBankAccount(input: companyRequest);

    return bankAccountListResponse.map<BankAccountStore>(ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount).toList();
  }

  /// SET mainBankAccount (Single)
  Future<void> testOptionalTypeCompanySetMainBankAccount(CompanyStore target, BankAccountStore selected) async {
    return await locator<JudoApiClient>().testOptionalTypeCompanySetReferenceMainBankAccount(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET mainBankAccount
  Future<void> testOptionalTypeCompanyUnsetMainBankAccount(CompanyStore target) async {
    return await locator<JudoApiClient>().testOptionalTypeCompanyUnsetReferenceMainBankAccount(target.internal__signedIdentifier);
  }
}
