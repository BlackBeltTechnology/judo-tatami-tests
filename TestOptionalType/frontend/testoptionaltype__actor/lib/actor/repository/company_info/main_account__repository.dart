//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: mainAccount
//   Relation owner: TestOptionalType::CompanyInfo
//   Relation target: TestOptionalType::BankAccountInfo
//   Access: false
//
//    Relation: TestOptionalType::CompanyInfo.mainAccount (TestOptionalType::BankAccountInfo) behaviours:  LIST  SET  UNSET  RANGE  REFRESH
//    TransferObject: TestOptionalType::BankAccountInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CompanyInfoRepositoryForMainAccount {
  /// GET SINGLE
  Future<BankAccountInfoStore> testOptionalTypeCompanyInfoMainAccountGet(CompanyInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccountInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final bankAccountInfoResponse =
        await locator<JudoApiClient>().testOptionalTypeCompanyInfoListMainAccount(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(bankAccountInfoResponse);
  }

  // Target relations
  /// GET CREATE RANGE FOR bank
  Future<List<BankInfoStore>> testOptionalTypeCompanyInfoMainAccountRangeOfBankToCreate(BankAccountInfoStore target,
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
  Future<List<BankInfoStore>> testOptionalTypeCompanyInfoMainAccountRangeOfBankToUpdate(BankAccountInfoStore target,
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

  /// SET bank Single
  Future<void> testOptionalTypeCompanyInfoMainAccountSetBank(CompanyInfoStore owner, BankAccountInfoStore target, BankInfoStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoSetBank(target, selected);
  }

  /// UNSET bank
  Future<void> testOptionalTypeCompanyInfoMainAccountUnsetBank(CompanyInfoStore owner, BankAccountInfoStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountInfoUnsetBank(target);
  }
}
