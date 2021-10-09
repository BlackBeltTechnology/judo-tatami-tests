//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: bank
//   Relation owner: TestOptionalType::BankAccount
//   Relation target: TestOptionalType::Bank
//   Access: false
//
//    Relation: TestOptionalType::BankAccount.bank (TestOptionalType::Bank) behaviours:  LIST  SET  UNSET  RANGE  REFRESH
//    TransferObject: TestOptionalType::Bank behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class BankAccountRepositoryForBank {
  /// GET SINGLE
  Future<BankStore> testOptionalTypeBankAccountBankGet(BankAccountStore owner, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBank();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final bankResponse = await locator<JudoApiClient>().testOptionalTypeBankAccountListBank(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankStoreFromTestOptionalTypeBank(bankResponse);
  }

  // Target relations
  /// GET CREATE RANGE FOR bankAccounts
  Future<List<BankAccountStore>> testOptionalTypeBankAccountBankRangeOfBankAccountsToCreate(BankStore target,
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
  Future<List<BankAccountStore>> testOptionalTypeBankAccountBankRangeOfBankAccountsToUpdate(BankStore target,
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

  /// SET bankAccounts Collection
  Future<void> testOptionalTypeBankAccountBankSetBankAccounts(BankAccountStore owner, BankStore target, List<BankAccountStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankSetBankAccounts(target, selected);
  }

  /// ADD bankAccounts
  Future<void> testOptionalTypeBankAccountBankAddBankAccounts(BankAccountStore owner, BankStore target, List<BankAccountStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAddBankAccounts(target, selected);
  }

  /// REMOVE bankAccounts
  Future<void> testOptionalTypeBankAccountBankRemoveBankAccounts(BankAccountStore owner, BankStore target, List<BankAccountStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankRemoveBankAccounts(target, selected);
  }
}
