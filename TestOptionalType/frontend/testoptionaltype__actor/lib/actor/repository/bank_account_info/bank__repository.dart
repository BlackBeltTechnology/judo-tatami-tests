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
//   Relation owner: TestOptionalType::BankAccountInfo
//   Relation target: TestOptionalType::BankInfo
//   Access: false
//
//    Relation: TestOptionalType::BankAccountInfo.bank (TestOptionalType::BankInfo) behaviours:  LIST  SET  UNSET  RANGE  REFRESH
//    TransferObject: TestOptionalType::BankInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class BankAccountInfoRepositoryForBank {
  /// GET SINGLE
  Future<BankInfoStore> testOptionalTypeBankAccountInfoBankGet(BankAccountInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOptionalTypeExtensionQueryCustomizerBankInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final bankInfoResponse =
        await locator<JudoApiClient>().testOptionalTypeBankAccountInfoListBank(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBankInfoStoreFromTestOptionalTypeBankInfo(bankInfoResponse);
  }

  // Target relations
  /// GET CREATE RANGE FOR bankAccounts
  Future<List<BankAccountInfoStore>> testOptionalTypeBankAccountInfoBankRangeOfBankAccountsToCreate(BankInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoRangeOfBankAccountsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR bankAccounts
  Future<List<BankAccountInfoStore>> testOptionalTypeBankAccountInfoBankRangeOfBankAccountsToUpdate(BankInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      BankAccountInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoRangeOfBankAccountsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET bankAccounts Collection
  Future<void> testOptionalTypeBankAccountInfoBankSetBankAccounts(BankAccountInfoStore owner, BankInfoStore target, List<BankAccountInfoStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoSetBankAccounts(target, selected);
  }

  /// ADD bankAccounts
  Future<void> testOptionalTypeBankAccountInfoBankAddBankAccounts(BankAccountInfoStore owner, BankInfoStore target, List<BankAccountInfoStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoAddBankAccounts(target, selected);
  }

  /// REMOVE bankAccounts
  Future<void> testOptionalTypeBankAccountInfoBankRemoveBankAccounts(
      BankAccountInfoStore owner, BankInfoStore target, List<BankAccountInfoStore> selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankInfoRemoveBankAccounts(target, selected);
  }
}
