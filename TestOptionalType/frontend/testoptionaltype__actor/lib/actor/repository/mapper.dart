//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestOptionalType::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {
  // MAPPERS FOR Bank
  static BankStore createBankStoreFromTestOptionalTypeBank(dynamic bank) {
    if (bank == null) {
      return null;
    }
    var store = BankStore();
    mapTestOptionalTypeBankToBankStore(bank, store);
    return store;
  }

  static void mapTestOptionalTypeBankToBankStore(dynamic bank, BankStore store) {
    // Identifier
    store.internal__identifier = bank['__identifier'];
    store.internal__signedIdentifier = bank['__signedIdentifier'];
    store.internal__referenceIdentifier = bank['__referenceId'];
    store.internal__updatable = bank['__updateable'];
    store.internal__deletable = bank['__deleteable'];

    // Attributes
    store.address = bank['address'];
    store.name = bank['name'];
    // Relations
  }

  static dynamic createTestOptionalTypeBankFromBankStore(BankStore store) {
    if (store == null) {
      return null;
    }
    var bank = {};
    mapBankStoreToTestOptionalTypeBank(store, bank);
    return bank;
  }

  static void mapBankStoreToTestOptionalTypeBank(BankStore store, dynamic bank) {
    bank['__identifier'] = store.internal__identifier;
    bank['__signedIdentifier'] = store.internal__signedIdentifier;
    bank['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    bank['address'] = store.address;
    bank['name'] = store.name;
    // Relations
  }

  static dynamic createTestOptionalTypeBankForCreateAndUpdateFromBankStore(BankStore store) {
    var bank = {};
    mapBankStoreToTestOptionalTypeBankForCreateAndUpdate(store, bank);
    return bank;
  }

  static void mapBankStoreToTestOptionalTypeBankForCreateAndUpdate(BankStore store, dynamic bank) {
    // Identifier
    bank['__referenceId'] = store.internal__referenceIdentifier;
    bank['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    bank['address'] = store.address;
    bank['name'] = store.name;
    // Relations
  }

  // For rangeable handling
  static dynamic createTestOptionalTypeExtensionGetRangeInputBankBankAccountsFromBankStore(BankStore store) {
    if (store == null) {
      return null;
    }
    var bank = {};
    mapBankStoreToTestOptionalTypeExtensionGetRangeInputBankBankAccounts(bank, store);
    return bank;
  }

  static void mapBankStoreToTestOptionalTypeExtensionGetRangeInputBankBankAccounts(dynamic bank, BankStore store) {
    var optionalBank = createTestOptionalTypeOptionalTransferobjecttypesBank(store);

    bank['owner'] = optionalBank;
  }

  static dynamic createTestOptionalTypeOptionalTransferobjecttypesBank(BankStore store) {
    if (store == null) {
      return null;
    }
    var optionalBank = {};
    optionalBank['__identifier'] = store.internal__identifier;
    optionalBank['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalBank['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalBank['address'] = store.address;
    optionalBank['name'] = store.name;

    // Relations
    return optionalBank;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR BankAccount
  static BankAccountStore createBankAccountStoreFromTestOptionalTypeBankAccount(dynamic bankAccount) {
    if (bankAccount == null) {
      return null;
    }
    var store = BankAccountStore();
    mapTestOptionalTypeBankAccountToBankAccountStore(bankAccount, store);
    return store;
  }

  static void mapTestOptionalTypeBankAccountToBankAccountStore(dynamic bankAccount, BankAccountStore store) {
    // Identifier
    store.internal__identifier = bankAccount['__identifier'];
    store.internal__signedIdentifier = bankAccount['__signedIdentifier'];
    store.internal__referenceIdentifier = bankAccount['__referenceId'];
    store.internal__updatable = bankAccount['__updateable'];
    store.internal__deletable = bankAccount['__deleteable'];

    // Attributes
    store.bankName = bankAccount['bankName'];
    store.credit = bankAccount['credit'];
    store.deposit = bankAccount['deposit'];
    store.number = bankAccount['number'];
    store.withdrawal = bankAccount['withdrawal'];
    // Relations
  }

  static dynamic createTestOptionalTypeBankAccountFromBankAccountStore(BankAccountStore store) {
    if (store == null) {
      return null;
    }
    var bankAccount = {};
    mapBankAccountStoreToTestOptionalTypeBankAccount(store, bankAccount);
    return bankAccount;
  }

  static void mapBankAccountStoreToTestOptionalTypeBankAccount(BankAccountStore store, dynamic bankAccount) {
    bankAccount['__identifier'] = store.internal__identifier;
    bankAccount['__signedIdentifier'] = store.internal__signedIdentifier;
    bankAccount['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    bankAccount['bankName'] = store.bankName;
    bankAccount['credit'] = store.credit;
    bankAccount['deposit'] = store.deposit;
    bankAccount['number'] = store.number;
    bankAccount['withdrawal'] = store.withdrawal;
    // Relations
  }

  static dynamic createTestOptionalTypeBankAccountForCreateAndUpdateFromBankAccountStore(BankAccountStore store) {
    var bankAccount = {};
    mapBankAccountStoreToTestOptionalTypeBankAccountForCreateAndUpdate(store, bankAccount);
    return bankAccount;
  }

  static void mapBankAccountStoreToTestOptionalTypeBankAccountForCreateAndUpdate(BankAccountStore store, dynamic bankAccount) {
    // Identifier
    bankAccount['__referenceId'] = store.internal__referenceIdentifier;
    bankAccount['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    bankAccount['credit'] = store.credit;
    bankAccount['deposit'] = store.deposit;
    bankAccount['number'] = store.number;
    bankAccount['withdrawal'] = store.withdrawal;
    // Relations
  }

  // For rangeable handling
  static dynamic createTestOptionalTypeExtensionGetRangeInputBankAccountBankFromBankAccountStore(BankAccountStore store) {
    if (store == null) {
      return null;
    }
    var bankAccount = {};
    mapBankAccountStoreToTestOptionalTypeExtensionGetRangeInputBankAccountBank(bankAccount, store);
    return bankAccount;
  }

  static void mapBankAccountStoreToTestOptionalTypeExtensionGetRangeInputBankAccountBank(dynamic bankAccount, BankAccountStore store) {
    var optionalBankAccount = createTestOptionalTypeOptionalTransferobjecttypesBankAccount(store);

    bankAccount['owner'] = optionalBankAccount;
  }

  static dynamic createTestOptionalTypeOptionalTransferobjecttypesBankAccount(BankAccountStore store) {
    if (store == null) {
      return null;
    }
    var optionalBankAccount = {};
    optionalBankAccount['__identifier'] = store.internal__identifier;
    optionalBankAccount['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalBankAccount['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalBankAccount['bankName'] = store.bankName;
    optionalBankAccount['credit'] = store.credit;
    optionalBankAccount['deposit'] = store.deposit;
    optionalBankAccount['number'] = store.number;
    optionalBankAccount['withdrawal'] = store.withdrawal;

    // Relations
    return optionalBankAccount;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR BankAccountInfo
  static BankAccountInfoStore createBankAccountInfoStoreFromTestOptionalTypeBankAccountInfo(dynamic bankAccountInfo) {
    if (bankAccountInfo == null) {
      return null;
    }
    var store = BankAccountInfoStore();
    mapTestOptionalTypeBankAccountInfoToBankAccountInfoStore(bankAccountInfo, store);
    return store;
  }

  static void mapTestOptionalTypeBankAccountInfoToBankAccountInfoStore(dynamic bankAccountInfo, BankAccountInfoStore store) {
    // Identifier
    store.internal__identifier = bankAccountInfo['__identifier'];
    store.internal__signedIdentifier = bankAccountInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = bankAccountInfo['__referenceId'];
    store.internal__updatable = bankAccountInfo['__updateable'];
    store.internal__deletable = bankAccountInfo['__deleteable'];

    // Attributes
    store.balance = bankAccountInfo['balance'];
    store.bankName = bankAccountInfo['bankName'];
    store.credit = bankAccountInfo['credit'];
    store.deposit = bankAccountInfo['deposit'];
    store.number = bankAccountInfo['number'];
    store.withdrawal = bankAccountInfo['withdrawal'];
    // Relations
  }

  static dynamic createTestOptionalTypeBankAccountInfoFromBankAccountInfoStore(BankAccountInfoStore store) {
    if (store == null) {
      return null;
    }
    var bankAccountInfo = {};
    mapBankAccountInfoStoreToTestOptionalTypeBankAccountInfo(store, bankAccountInfo);
    return bankAccountInfo;
  }

  static void mapBankAccountInfoStoreToTestOptionalTypeBankAccountInfo(BankAccountInfoStore store, dynamic bankAccountInfo) {
    bankAccountInfo['__identifier'] = store.internal__identifier;
    bankAccountInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    bankAccountInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    bankAccountInfo['balance'] = store.balance;
    bankAccountInfo['bankName'] = store.bankName;
    bankAccountInfo['credit'] = store.credit;
    bankAccountInfo['deposit'] = store.deposit;
    bankAccountInfo['number'] = store.number;
    bankAccountInfo['withdrawal'] = store.withdrawal;
    // Relations
  }

  static dynamic createTestOptionalTypeBankAccountInfoForCreateAndUpdateFromBankAccountInfoStore(BankAccountInfoStore store) {
    var bankAccountInfo = {};
    mapBankAccountInfoStoreToTestOptionalTypeBankAccountInfoForCreateAndUpdate(store, bankAccountInfo);
    return bankAccountInfo;
  }

  static void mapBankAccountInfoStoreToTestOptionalTypeBankAccountInfoForCreateAndUpdate(BankAccountInfoStore store, dynamic bankAccountInfo) {
    // Identifier
    bankAccountInfo['__referenceId'] = store.internal__referenceIdentifier;
    bankAccountInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    bankAccountInfo['credit'] = store.credit;
    bankAccountInfo['deposit'] = store.deposit;
    bankAccountInfo['number'] = store.number;
    bankAccountInfo['withdrawal'] = store.withdrawal;
    // Relations
  }

  // For rangeable handling
  static dynamic createTestOptionalTypeExtensionGetRangeInputBankAccountInfoBankFromBankAccountInfoStore(BankAccountInfoStore store) {
    if (store == null) {
      return null;
    }
    var bankAccountInfo = {};
    mapBankAccountInfoStoreToTestOptionalTypeExtensionGetRangeInputBankAccountInfoBank(bankAccountInfo, store);
    return bankAccountInfo;
  }

  static void mapBankAccountInfoStoreToTestOptionalTypeExtensionGetRangeInputBankAccountInfoBank(dynamic bankAccountInfo, BankAccountInfoStore store) {
    var optionalBankAccountInfo = createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo(store);

    bankAccountInfo['owner'] = optionalBankAccountInfo;
  }

  static dynamic createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo(BankAccountInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalBankAccountInfo = {};
    optionalBankAccountInfo['__identifier'] = store.internal__identifier;
    optionalBankAccountInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalBankAccountInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalBankAccountInfo['balance'] = store.balance;
    optionalBankAccountInfo['bankName'] = store.bankName;
    optionalBankAccountInfo['credit'] = store.credit;
    optionalBankAccountInfo['deposit'] = store.deposit;
    optionalBankAccountInfo['number'] = store.number;
    optionalBankAccountInfo['withdrawal'] = store.withdrawal;

    // Relations
    return optionalBankAccountInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR BankInfo
  static BankInfoStore createBankInfoStoreFromTestOptionalTypeBankInfo(dynamic bankInfo) {
    if (bankInfo == null) {
      return null;
    }
    var store = BankInfoStore();
    mapTestOptionalTypeBankInfoToBankInfoStore(bankInfo, store);
    return store;
  }

  static void mapTestOptionalTypeBankInfoToBankInfoStore(dynamic bankInfo, BankInfoStore store) {
    // Identifier
    store.internal__identifier = bankInfo['__identifier'];
    store.internal__signedIdentifier = bankInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = bankInfo['__referenceId'];
    store.internal__updatable = bankInfo['__updateable'];
    store.internal__deletable = bankInfo['__deleteable'];

    // Attributes
    store.address = bankInfo['address'];
    store.name = bankInfo['name'];
    // Relations
  }

  static dynamic createTestOptionalTypeBankInfoFromBankInfoStore(BankInfoStore store) {
    if (store == null) {
      return null;
    }
    var bankInfo = {};
    mapBankInfoStoreToTestOptionalTypeBankInfo(store, bankInfo);
    return bankInfo;
  }

  static void mapBankInfoStoreToTestOptionalTypeBankInfo(BankInfoStore store, dynamic bankInfo) {
    bankInfo['__identifier'] = store.internal__identifier;
    bankInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    bankInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    bankInfo['address'] = store.address;
    bankInfo['name'] = store.name;
    // Relations
  }

  static dynamic createTestOptionalTypeBankInfoForCreateAndUpdateFromBankInfoStore(BankInfoStore store) {
    var bankInfo = {};
    mapBankInfoStoreToTestOptionalTypeBankInfoForCreateAndUpdate(store, bankInfo);
    return bankInfo;
  }

  static void mapBankInfoStoreToTestOptionalTypeBankInfoForCreateAndUpdate(BankInfoStore store, dynamic bankInfo) {
    // Identifier
    bankInfo['__referenceId'] = store.internal__referenceIdentifier;
    bankInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    bankInfo['address'] = store.address;
    bankInfo['name'] = store.name;
    // Relations
  }

  // For rangeable handling
  static dynamic createTestOptionalTypeExtensionGetRangeInputBankInfoBankAccountsFromBankInfoStore(BankInfoStore store) {
    if (store == null) {
      return null;
    }
    var bankInfo = {};
    mapBankInfoStoreToTestOptionalTypeExtensionGetRangeInputBankInfoBankAccounts(bankInfo, store);
    return bankInfo;
  }

  static void mapBankInfoStoreToTestOptionalTypeExtensionGetRangeInputBankInfoBankAccounts(dynamic bankInfo, BankInfoStore store) {
    var optionalBankInfo = createTestOptionalTypeOptionalTransferobjecttypesBankInfo(store);

    bankInfo['owner'] = optionalBankInfo;
  }

  static dynamic createTestOptionalTypeOptionalTransferobjecttypesBankInfo(BankInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalBankInfo = {};
    optionalBankInfo['__identifier'] = store.internal__identifier;
    optionalBankInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalBankInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalBankInfo['address'] = store.address;
    optionalBankInfo['name'] = store.name;

    // Relations
    return optionalBankInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Company
  static CompanyStore createCompanyStoreFromTestOptionalTypeCompany(dynamic company) {
    if (company == null) {
      return null;
    }
    var store = CompanyStore();
    mapTestOptionalTypeCompanyToCompanyStore(company, store);
    return store;
  }

  static void mapTestOptionalTypeCompanyToCompanyStore(dynamic company, CompanyStore store) {
    // Identifier
    store.internal__identifier = company['__identifier'];
    store.internal__signedIdentifier = company['__signedIdentifier'];
    store.internal__referenceIdentifier = company['__referenceId'];
    store.internal__updatable = company['__updateable'];
    store.internal__deletable = company['__deleteable'];

    // Attributes
    store.address = company['address'];
    store.name = company['name'];
    store.nameAndAddress = company['nameAndAddress'];
    store.regNumber = company['regNumber'];
    // Relations
    if (company['bankAccounts'] != null) {
      store.bankAccounts.addAll(company['bankAccounts'].map<BankAccountStore>((bankAccount) {
        var store = BankAccountStore();
        mapTestOptionalTypeBankAccountToBankAccountStore(bankAccount, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestOptionalTypeCompanyFromCompanyStore(CompanyStore store) {
    if (store == null) {
      return null;
    }
    var company = {};
    mapCompanyStoreToTestOptionalTypeCompany(store, company);
    return company;
  }

  static void mapCompanyStoreToTestOptionalTypeCompany(CompanyStore store, dynamic company) {
    company['__identifier'] = store.internal__identifier;
    company['__signedIdentifier'] = store.internal__signedIdentifier;
    company['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    company['address'] = store.address;
    company['name'] = store.name;
    company['nameAndAddress'] = store.nameAndAddress;
    company['regNumber'] = store.regNumber;
    // Relations
    if (store.bankAccounts != null) {
      company['bankAccounts'] = store.bankAccounts.map<dynamic>(createTestOptionalTypeBankAccountFromBankAccountStore).toList();
    }
  }

  static dynamic createTestOptionalTypeCompanyForCreateAndUpdateFromCompanyStore(CompanyStore store) {
    var company = {};
    mapCompanyStoreToTestOptionalTypeCompanyForCreateAndUpdate(store, company);
    return company;
  }

  static void mapCompanyStoreToTestOptionalTypeCompanyForCreateAndUpdate(CompanyStore store, dynamic company) {
    // Identifier
    company['__referenceId'] = store.internal__referenceIdentifier;
    company['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    company['address'] = store.address;
    company['name'] = store.name;
    company['regNumber'] = store.regNumber;
    // Relations
    if (store.bankAccounts != null) {
      company['bankAccounts'] = store.bankAccounts.map<dynamic>((store) {
        return createTestOptionalTypeBankAccountForCreateAndUpdateFromBankAccountStore(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestOptionalTypeExtensionGetRangeInputCompanyMainBankAccountFromCompanyStore(CompanyStore store) {
    if (store == null) {
      return null;
    }
    var company = {};
    mapCompanyStoreToTestOptionalTypeExtensionGetRangeInputCompanyMainBankAccount(company, store);
    return company;
  }

  static void mapCompanyStoreToTestOptionalTypeExtensionGetRangeInputCompanyMainBankAccount(dynamic company, CompanyStore store) {
    var optionalCompany = createTestOptionalTypeOptionalTransferobjecttypesCompany(store);

    company['owner'] = optionalCompany;
  }

  static dynamic createTestOptionalTypeOptionalTransferobjecttypesCompany(CompanyStore store) {
    if (store == null) {
      return null;
    }
    var optionalCompany = {};
    optionalCompany['__identifier'] = store.internal__identifier;
    optionalCompany['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalCompany['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalCompany['address'] = store.address;
    optionalCompany['name'] = store.name;
    optionalCompany['nameAndAddress'] = store.nameAndAddress;
    optionalCompany['regNumber'] = store.regNumber;

    // Relations
    if (store.bankAccounts != null) {
      optionalCompany['bankAccounts'] = store.bankAccounts.map<dynamic>(createTestOptionalTypeOptionalTransferobjecttypesBankAccount).toList();
    }
    return optionalCompany;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR CompanyInfo
  static CompanyInfoStore createCompanyInfoStoreFromTestOptionalTypeCompanyInfo(dynamic companyInfo) {
    if (companyInfo == null) {
      return null;
    }
    var store = CompanyInfoStore();
    mapTestOptionalTypeCompanyInfoToCompanyInfoStore(companyInfo, store);
    return store;
  }

  static void mapTestOptionalTypeCompanyInfoToCompanyInfoStore(dynamic companyInfo, CompanyInfoStore store) {
    // Identifier
    store.internal__identifier = companyInfo['__identifier'];
    store.internal__signedIdentifier = companyInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = companyInfo['__referenceId'];
    store.internal__updatable = companyInfo['__updateable'];
    store.internal__deletable = companyInfo['__deleteable'];

    // Attributes
    store.address = companyInfo['address'];
    store.name = companyInfo['name'];
    store.nameAndAddress = companyInfo['nameAndAddress'];
    store.nameAndRegNumber = companyInfo['nameAndRegNumber'];
    // Relations
    if (companyInfo['bankAccounts'] != null) {
      store.bankAccounts.addAll(companyInfo['bankAccounts'].map<BankAccountInfoStore>((bankAccountInfo) {
        var store = BankAccountInfoStore();
        mapTestOptionalTypeBankAccountInfoToBankAccountInfoStore(bankAccountInfo, store);
        return store;
      }).toList());
    }
    if (companyInfo['mainAccount'] != null) {
      var mainAccount = BankAccountInfoStore();
      mapTestOptionalTypeBankAccountInfoToBankAccountInfoStore(companyInfo['mainAccount'], mainAccount);
      store.setMainAccount(mainAccount);
    }
  }

  static dynamic createTestOptionalTypeCompanyInfoFromCompanyInfoStore(CompanyInfoStore store) {
    if (store == null) {
      return null;
    }
    var companyInfo = {};
    mapCompanyInfoStoreToTestOptionalTypeCompanyInfo(store, companyInfo);
    return companyInfo;
  }

  static void mapCompanyInfoStoreToTestOptionalTypeCompanyInfo(CompanyInfoStore store, dynamic companyInfo) {
    companyInfo['__identifier'] = store.internal__identifier;
    companyInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    companyInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    companyInfo['address'] = store.address;
    companyInfo['name'] = store.name;
    companyInfo['nameAndAddress'] = store.nameAndAddress;
    companyInfo['nameAndRegNumber'] = store.nameAndRegNumber;
    // Relations
    if (store.bankAccounts != null) {
      companyInfo['bankAccounts'] = store.bankAccounts.map<dynamic>(createTestOptionalTypeBankAccountInfoFromBankAccountInfoStore).toList();
    }
    if (store.mainAccount != null) {
      companyInfo['mainAccount'] = createTestOptionalTypeBankAccountInfoFromBankAccountInfoStore(store.mainAccount);
    }
  }

  static dynamic createTestOptionalTypeCompanyInfoForCreateAndUpdateFromCompanyInfoStore(CompanyInfoStore store) {
    var companyInfo = {};
    mapCompanyInfoStoreToTestOptionalTypeCompanyInfoForCreateAndUpdate(store, companyInfo);
    return companyInfo;
  }

  static void mapCompanyInfoStoreToTestOptionalTypeCompanyInfoForCreateAndUpdate(CompanyInfoStore store, dynamic companyInfo) {
    // Identifier
    companyInfo['__referenceId'] = store.internal__referenceIdentifier;
    companyInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    companyInfo['address'] = store.address;
    companyInfo['name'] = store.name;
    // Relations
    if (store.bankAccounts != null) {
      companyInfo['bankAccounts'] = store.bankAccounts.map<dynamic>((store) {
        return createTestOptionalTypeBankAccountInfoForCreateAndUpdateFromBankAccountInfoStore(store);
      }).toList();
    }
    if (store.mainAccount != null) {
      companyInfo['mainAccount'] = createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo(store.mainAccount);
    }
  }

  // For rangeable handling
  static dynamic createTestOptionalTypeExtensionGetRangeInputCompanyInfoMainAccountFromCompanyInfoStore(CompanyInfoStore store) {
    if (store == null) {
      return null;
    }
    var companyInfo = {};
    mapCompanyInfoStoreToTestOptionalTypeExtensionGetRangeInputCompanyInfoMainAccount(companyInfo, store);
    return companyInfo;
  }

  static void mapCompanyInfoStoreToTestOptionalTypeExtensionGetRangeInputCompanyInfoMainAccount(dynamic companyInfo, CompanyInfoStore store) {
    var optionalCompanyInfo = createTestOptionalTypeOptionalTransferobjecttypesCompanyInfo(store);

    companyInfo['owner'] = optionalCompanyInfo;
  }

  static dynamic createTestOptionalTypeOptionalTransferobjecttypesCompanyInfo(CompanyInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalCompanyInfo = {};
    optionalCompanyInfo['__identifier'] = store.internal__identifier;
    optionalCompanyInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalCompanyInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalCompanyInfo['address'] = store.address;
    optionalCompanyInfo['name'] = store.name;
    optionalCompanyInfo['nameAndAddress'] = store.nameAndAddress;
    optionalCompanyInfo['nameAndRegNumber'] = store.nameAndRegNumber;

    // Relations
    if (store.bankAccounts != null) {
      optionalCompanyInfo['bankAccounts'] = store.bankAccounts.map<dynamic>(createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo).toList();
    }
    if (store.mainAccount != null) {
      optionalCompanyInfo['mainAccount'] = createTestOptionalTypeOptionalTransferobjecttypesBankAccountInfo(store.mainAccount);
    }
    return optionalCompanyInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
