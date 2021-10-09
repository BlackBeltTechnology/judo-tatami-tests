//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: mainBankAccount
//   Relation owner: TestOptionalType::Company
//   Relation target: TestOptionalType::BankAccount
//   Access: false
//
//    Relation: TestOptionalType::Company.mainBankAccount (TestOptionalType::BankAccount) behaviours:  LIST  SET  UNSET  RANGE  REFRESH
//    TransferObject: TestOptionalType::BankAccount behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CompanyRepositoryForMainBankAccount {
  /// GET SINGLE
  Future<BankAccountStore> testOptionalTypeCompanyMainBankAccountGet(CompanyStore owner, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankAccount();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final bankAccountResponse =
        await locator<JudoApiClient>().testOptionalTypeCompanyListMainBankAccount(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount(bankAccountResponse);
  }

  // Target relations
  /// GET CREATE RANGE FOR bank
  Future<List<BankStore>> testOptionalTypeCompanyMainBankAccountRangeOfBankToCreate(BankAccountStore target,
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
  Future<List<BankStore>> testOptionalTypeCompanyMainBankAccountRangeOfBankToUpdate(BankAccountStore target,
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

  /// SET bank Single
  Future<void> testOptionalTypeCompanyMainBankAccountSetBank(CompanyStore owner, BankAccountStore target, BankStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountSetBank(target, selected);
  }

  /// UNSET bank
  Future<void> testOptionalTypeCompanyMainBankAccountUnsetBank(CompanyStore owner, BankAccountStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountUnsetBank(target);
  }
}
