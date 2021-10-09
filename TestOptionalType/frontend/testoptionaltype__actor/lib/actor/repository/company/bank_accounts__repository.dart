//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOptionalType::Actor
//
//   Relation: bankAccounts
//   Relation owner: TestOptionalType::Company
//   Relation target: TestOptionalType::BankAccount
//   Access: false
//
//    Relation: TestOptionalType::Company.bankAccounts (TestOptionalType::BankAccount) behaviours:  LIST  REFRESH
//    TransferObject: TestOptionalType::BankAccount behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CompanyRepositoryForBankAccounts {
  /// GET Collection
  Future<List<BankAccountStore>> testOptionalTypeCompanyBankAccountsList(CompanyStore owner,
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

    List<dynamic> bankAccountListResponse =
        await locator<JudoApiClient>().testOptionalTypeCompanyListBankAccounts(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return bankAccountListResponse.map<BankAccountStore>(ActorRepositoryStoreMapper.createBankAccountStoreFromTestOptionalTypeBankAccount).toList();
  }

  // Target relations
  /// GET CREATE RANGE FOR bank
  Future<List<BankStore>> testOptionalTypeCompanyBankAccountsRangeOfBankToCreate(BankAccountStore target,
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
  Future<List<BankStore>> testOptionalTypeCompanyBankAccountsRangeOfBankToUpdate(BankAccountStore target,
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
  Future<void> testOptionalTypeCompanyBankAccountsSetBank(CompanyStore owner, BankAccountStore target, BankStore selected) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountSetBank(target, selected);
  }

  /// UNSET bank
  Future<void> testOptionalTypeCompanyBankAccountsUnsetBank(CompanyStore owner, BankAccountStore target) async {
    return await locator<ActorRepository>().testOptionalTypeBankAccountUnsetBank(target);
  }
}
