//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: companies
//   Relation owner: TestOptionalType::Actor
//   Relation target: TestOptionalType::CompanyInfo
//   Access: true
//
//    Relation: TestOptionalType::Actor.companies (TestOptionalType::CompanyInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::CompanyInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForCompanies {
  /// GET Collection (Access)
  Future<List<CompanyInfoStore>> testOptionalTypeActorCompaniesList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, CompanyInfoStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerCompanyInfo();
    var seek = TestOptionalTypeExtensionSeekCompanyInfo();

    var orderBy = TestOptionalTypeExtensionOrderingTypeCompanyInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.values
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
        if (element.attributeName.uncapitalize() == 'nameAndRegNumber') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.nameAndRegNumber.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOptionalTypeOptionalTransferobjecttypesCompanyInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> companyInfoListResponse = await locator<JudoApiClient>().testOptionalTypeActorListCompanies(null, input: queryCustomizer.toJson());
    return companyInfoListResponse.map<CompanyInfoStore>(ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo).toList();
  }

  /// CREATE (Access)
  Future<CompanyInfoStore> testOptionalTypeActorCompaniesCreate(CompanyInfoStore target) async {
    final companyInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyInfoForCreateAndUpdateFromCompanyInfoStore(target);
    final companyInfoResponse = await locator<JudoApiClient>().testOptionalTypeActorCreateInstanceCompanies(null, companyInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(companyInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<CompanyInfoStore> testOptionalTypeActorCompaniesValidateForCreate(CompanyInfoStore target) async {
    final companyInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOptionalTypeCompanyInfoForCreateAndUpdateFromCompanyInfoStore(target);
    final companyInfoResponse = await locator<JudoApiClient>().testOptionalTypeActorValidateCreateInstanceCompanies(null, companyInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(companyInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testOptionalTypeActorCompaniesDelete(CompanyInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<CompanyInfoStore> testOptionalTypeActorCompaniesUpdate(CompanyInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyInfoUpdate(target);
  }

  // Target relations

  /// GET CREATE RANGE FOR mainAccount
  Future<List<BankAccountInfoStore>> testOptionalTypeActorCompaniesRangeOfMainAccountToCreate(CompanyInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyInfoRangeOfMainAccountToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR mainAccount
  Future<List<BankAccountInfoStore>> testOptionalTypeActorCompaniesRangeOfMainAccountToUpdate(CompanyInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyInfoRangeOfMainAccountToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET mainAccount (Access) Single
  Future<void> testOptionalTypeActorCompaniesSetMainAccount(CompanyInfoStore target, BankAccountInfoStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyInfoSetMainAccount(target, selected);
  }

  /// UNSET mainAccount (Access)
  Future<void> testOptionalTypeActorCompaniesUnsetMainAccount(CompanyInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeCompanyInfoUnsetMainAccount(target);
  }
}
