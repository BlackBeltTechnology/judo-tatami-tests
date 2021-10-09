//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: eCompanies
//   Relation owner: TestOptionalType::Actor
//   Relation target: TestOptionalType::Company
//   Access: true
//
//    Relation: TestOptionalType::Actor.eCompanies (TestOptionalType::Company) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::Company behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForECompanies {
  /// GET Collection (Access)
  Future<List<CompanyStore>> testOptionalTypeActorECompaniesList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, CompanyStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerCompany();
    var seek = TestOptionalTypeExtensionSeekCompany();

    var orderBy = TestOptionalTypeExtensionOrderingTypeCompany();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.values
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
        if (element.attributeName.uncapitalize() == 'nameAndAddress') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.nameAndAddress.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'regNumber') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.regNumber.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesCompany(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> companyListResponse = await locator<JudoApiClient>().testOptionalTypeActorListECompanies(null, input: queryCustomizer.toJson());
    return companyListResponse.map<CompanyStore>(ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany).toList();
  }

  /// CREATE (Access)
  Future<CompanyStore> testOptionalTypeActorECompaniesCreate(CompanyStore target) async {
    final companyForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyForCreateAndUpdateFromCompanyStore(target);
    final companyResponse = await locator<JudoApiClient>().testOptionalTypeActorCreateInstanceECompanies(null, companyForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany(companyResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<CompanyStore> testOptionalTypeActorECompaniesValidateForCreate(CompanyStore target) async {
    final companyForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyForCreateAndUpdateFromCompanyStore(target);
    final companyResponse = await locator<JudoApiClient>().testOptionalTypeActorValidateCreateInstanceECompanies(null, companyForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createCompanyStoreFromTestOptionalTypeCompany(companyResponse);
  }

  /// DELETE (Access)
  Future<void> testOptionalTypeActorECompaniesDelete(CompanyStore target) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyDelete(target);
  }

  /// UPDATE  (Access)
  Future<CompanyStore> testOptionalTypeActorECompaniesUpdate(CompanyStore target) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyUpdate(target);
  }

  // Target relations

  /// GET CREATE RANGE FOR mainBankAccount
  Future<List<BankAccountStore>> testOptionalTypeActorECompaniesRangeOfMainBankAccountToCreate(CompanyStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyRangeOfMainBankAccountToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR mainBankAccount
  Future<List<BankAccountStore>> testOptionalTypeActorECompaniesRangeOfMainBankAccountToUpdate(CompanyStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, BankAccountStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyRangeOfMainBankAccountToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET mainBankAccount (Access) Single
  Future<void> testOptionalTypeActorECompaniesSetMainBankAccount(CompanyStore target, BankAccountStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeCompanySetMainBankAccount(target, selected);
  }

  /// UNSET mainBankAccount (Access)
  Future<void> testOptionalTypeActorECompaniesUnsetMainBankAccount(CompanyStore target) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyUnsetMainBankAccount(target);
  }
}
