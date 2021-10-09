// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.store;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankStore on _BankStore, Store {
  final _$internal__updatableAtom = Atom(name: '_BankStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_BankStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$addressAtom = Atom(name: '_BankStore.address');

  @override
  String get address {
    _$addressAtom.reportRead();
    return super.address;
  }

  @override
  set address(String value) {
    _$addressAtom.reportWrite(value, super.address, () {
      super.address = value;
    });
  }

  final _$nameAtom = Atom(name: '_BankStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$bankAccountsAtom = Atom(name: '_BankStore.bankAccounts');

  @override
  ObservableList<BankAccountStore> get bankAccounts {
    _$bankAccountsAtom.reportRead();
    return super.bankAccounts;
  }

  @override
  set bankAccounts(ObservableList<BankAccountStore> value) {
    _$bankAccountsAtom.reportWrite(value, super.bankAccounts, () {
      super.bankAccounts = value;
    });
  }

  final _$_BankStoreActionController = ActionController(name: '_BankStore');

  @override
  void setAddress(String address) {
    final _$actionInfo = _$_BankStoreActionController.startAction(name: '_BankStore.setAddress');
    try {
      return super.setAddress(address);
    } finally {
      _$_BankStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_BankStoreActionController.startAction(name: '_BankStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_BankStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccounts(List<BankAccountStore> bankAccounts) {
    final _$actionInfo = _$_BankStoreActionController.startAction(name: '_BankStore.setBankAccounts');
    try {
      return super.setBankAccounts(bankAccounts);
    } finally {
      _$_BankStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(BankStore storeToClone) {
    final _$actionInfo = _$_BankStoreActionController.startAction(name: '_BankStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_BankStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
address: ${address},
name: ${name},
bankAccounts: ${bankAccounts}
    ''';
  }
}

mixin _$BankAccountStore on _BankAccountStore, Store {
  final _$internal__updatableAtom = Atom(name: '_BankAccountStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_BankAccountStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$bankNameAtom = Atom(name: '_BankAccountStore.bankName');

  @override
  String get bankName {
    _$bankNameAtom.reportRead();
    return super.bankName;
  }

  @override
  set bankName(String value) {
    _$bankNameAtom.reportWrite(value, super.bankName, () {
      super.bankName = value;
    });
  }

  final _$creditAtom = Atom(name: '_BankAccountStore.credit');

  @override
  bool get credit {
    _$creditAtom.reportRead();
    return super.credit;
  }

  @override
  set credit(bool value) {
    _$creditAtom.reportWrite(value, super.credit, () {
      super.credit = value;
    });
  }

  final _$depositAtom = Atom(name: '_BankAccountStore.deposit');

  @override
  int get deposit {
    _$depositAtom.reportRead();
    return super.deposit;
  }

  @override
  set deposit(int value) {
    _$depositAtom.reportWrite(value, super.deposit, () {
      super.deposit = value;
    });
  }

  final _$numberAtom = Atom(name: '_BankAccountStore.number');

  @override
  String get number {
    _$numberAtom.reportRead();
    return super.number;
  }

  @override
  set number(String value) {
    _$numberAtom.reportWrite(value, super.number, () {
      super.number = value;
    });
  }

  final _$withdrawalAtom = Atom(name: '_BankAccountStore.withdrawal');

  @override
  int get withdrawal {
    _$withdrawalAtom.reportRead();
    return super.withdrawal;
  }

  @override
  set withdrawal(int value) {
    _$withdrawalAtom.reportWrite(value, super.withdrawal, () {
      super.withdrawal = value;
    });
  }

  final _$bankAtom = Atom(name: '_BankAccountStore.bank');

  @override
  BankStore get bank {
    _$bankAtom.reportRead();
    return super.bank;
  }

  @override
  set bank(BankStore value) {
    _$bankAtom.reportWrite(value, super.bank, () {
      super.bank = value;
    });
  }

  final _$_BankAccountStoreActionController = ActionController(name: '_BankAccountStore');

  @override
  void setBankName(String bankName) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.setBankName');
    try {
      return super.setBankName(bankName);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCredit(bool credit) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.setCredit');
    try {
      return super.setCredit(credit);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDeposit(int deposit) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.setDeposit');
    try {
      return super.setDeposit(deposit);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNumber(String number) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.setNumber');
    try {
      return super.setNumber(number);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setWithdrawal(int withdrawal) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.setWithdrawal');
    try {
      return super.setWithdrawal(withdrawal);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBank(BankStore bank) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.setBank');
    try {
      return super.setBank(bank);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(BankAccountStore storeToClone) {
    final _$actionInfo = _$_BankAccountStoreActionController.startAction(name: '_BankAccountStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_BankAccountStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
bankName: ${bankName},
credit: ${credit},
deposit: ${deposit},
number: ${number},
withdrawal: ${withdrawal},
bank: ${bank}
    ''';
  }
}

mixin _$BankAccountInfoStore on _BankAccountInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_BankAccountInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_BankAccountInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$balanceAtom = Atom(name: '_BankAccountInfoStore.balance');

  @override
  int get balance {
    _$balanceAtom.reportRead();
    return super.balance;
  }

  @override
  set balance(int value) {
    _$balanceAtom.reportWrite(value, super.balance, () {
      super.balance = value;
    });
  }

  final _$bankNameAtom = Atom(name: '_BankAccountInfoStore.bankName');

  @override
  String get bankName {
    _$bankNameAtom.reportRead();
    return super.bankName;
  }

  @override
  set bankName(String value) {
    _$bankNameAtom.reportWrite(value, super.bankName, () {
      super.bankName = value;
    });
  }

  final _$creditAtom = Atom(name: '_BankAccountInfoStore.credit');

  @override
  bool get credit {
    _$creditAtom.reportRead();
    return super.credit;
  }

  @override
  set credit(bool value) {
    _$creditAtom.reportWrite(value, super.credit, () {
      super.credit = value;
    });
  }

  final _$depositAtom = Atom(name: '_BankAccountInfoStore.deposit');

  @override
  int get deposit {
    _$depositAtom.reportRead();
    return super.deposit;
  }

  @override
  set deposit(int value) {
    _$depositAtom.reportWrite(value, super.deposit, () {
      super.deposit = value;
    });
  }

  final _$numberAtom = Atom(name: '_BankAccountInfoStore.number');

  @override
  String get number {
    _$numberAtom.reportRead();
    return super.number;
  }

  @override
  set number(String value) {
    _$numberAtom.reportWrite(value, super.number, () {
      super.number = value;
    });
  }

  final _$withdrawalAtom = Atom(name: '_BankAccountInfoStore.withdrawal');

  @override
  int get withdrawal {
    _$withdrawalAtom.reportRead();
    return super.withdrawal;
  }

  @override
  set withdrawal(int value) {
    _$withdrawalAtom.reportWrite(value, super.withdrawal, () {
      super.withdrawal = value;
    });
  }

  final _$bankAtom = Atom(name: '_BankAccountInfoStore.bank');

  @override
  BankInfoStore get bank {
    _$bankAtom.reportRead();
    return super.bank;
  }

  @override
  set bank(BankInfoStore value) {
    _$bankAtom.reportWrite(value, super.bank, () {
      super.bank = value;
    });
  }

  final _$_BankAccountInfoStoreActionController = ActionController(name: '_BankAccountInfoStore');

  @override
  void setBalance(int balance) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setBalance');
    try {
      return super.setBalance(balance);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankName(String bankName) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setBankName');
    try {
      return super.setBankName(bankName);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCredit(bool credit) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setCredit');
    try {
      return super.setCredit(credit);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDeposit(int deposit) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setDeposit');
    try {
      return super.setDeposit(deposit);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNumber(String number) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setNumber');
    try {
      return super.setNumber(number);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setWithdrawal(int withdrawal) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setWithdrawal');
    try {
      return super.setWithdrawal(withdrawal);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBank(BankInfoStore bank) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.setBank');
    try {
      return super.setBank(bank);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(BankAccountInfoStore storeToClone) {
    final _$actionInfo = _$_BankAccountInfoStoreActionController.startAction(name: '_BankAccountInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_BankAccountInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
balance: ${balance},
bankName: ${bankName},
credit: ${credit},
deposit: ${deposit},
number: ${number},
withdrawal: ${withdrawal},
bank: ${bank}
    ''';
  }
}

mixin _$BankInfoStore on _BankInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_BankInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_BankInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$addressAtom = Atom(name: '_BankInfoStore.address');

  @override
  String get address {
    _$addressAtom.reportRead();
    return super.address;
  }

  @override
  set address(String value) {
    _$addressAtom.reportWrite(value, super.address, () {
      super.address = value;
    });
  }

  final _$nameAtom = Atom(name: '_BankInfoStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$bankAccountsAtom = Atom(name: '_BankInfoStore.bankAccounts');

  @override
  ObservableList<BankAccountInfoStore> get bankAccounts {
    _$bankAccountsAtom.reportRead();
    return super.bankAccounts;
  }

  @override
  set bankAccounts(ObservableList<BankAccountInfoStore> value) {
    _$bankAccountsAtom.reportWrite(value, super.bankAccounts, () {
      super.bankAccounts = value;
    });
  }

  final _$_BankInfoStoreActionController = ActionController(name: '_BankInfoStore');

  @override
  void setAddress(String address) {
    final _$actionInfo = _$_BankInfoStoreActionController.startAction(name: '_BankInfoStore.setAddress');
    try {
      return super.setAddress(address);
    } finally {
      _$_BankInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_BankInfoStoreActionController.startAction(name: '_BankInfoStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_BankInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccounts(List<BankAccountInfoStore> bankAccounts) {
    final _$actionInfo = _$_BankInfoStoreActionController.startAction(name: '_BankInfoStore.setBankAccounts');
    try {
      return super.setBankAccounts(bankAccounts);
    } finally {
      _$_BankInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(BankInfoStore storeToClone) {
    final _$actionInfo = _$_BankInfoStoreActionController.startAction(name: '_BankInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_BankInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
address: ${address},
name: ${name},
bankAccounts: ${bankAccounts}
    ''';
  }
}

mixin _$CompanyStore on _CompanyStore, Store {
  final _$internal__updatableAtom = Atom(name: '_CompanyStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_CompanyStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$addressAtom = Atom(name: '_CompanyStore.address');

  @override
  String get address {
    _$addressAtom.reportRead();
    return super.address;
  }

  @override
  set address(String value) {
    _$addressAtom.reportWrite(value, super.address, () {
      super.address = value;
    });
  }

  final _$nameAtom = Atom(name: '_CompanyStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$nameAndAddressAtom = Atom(name: '_CompanyStore.nameAndAddress');

  @override
  String get nameAndAddress {
    _$nameAndAddressAtom.reportRead();
    return super.nameAndAddress;
  }

  @override
  set nameAndAddress(String value) {
    _$nameAndAddressAtom.reportWrite(value, super.nameAndAddress, () {
      super.nameAndAddress = value;
    });
  }

  final _$regNumberAtom = Atom(name: '_CompanyStore.regNumber');

  @override
  int get regNumber {
    _$regNumberAtom.reportRead();
    return super.regNumber;
  }

  @override
  set regNumber(int value) {
    _$regNumberAtom.reportWrite(value, super.regNumber, () {
      super.regNumber = value;
    });
  }

  final _$bankAccountsAtom = Atom(name: '_CompanyStore.bankAccounts');

  @override
  ObservableList<BankAccountStore> get bankAccounts {
    _$bankAccountsAtom.reportRead();
    return super.bankAccounts;
  }

  @override
  set bankAccounts(ObservableList<BankAccountStore> value) {
    _$bankAccountsAtom.reportWrite(value, super.bankAccounts, () {
      super.bankAccounts = value;
    });
  }

  final _$mainBankAccountAtom = Atom(name: '_CompanyStore.mainBankAccount');

  @override
  BankAccountStore get mainBankAccount {
    _$mainBankAccountAtom.reportRead();
    return super.mainBankAccount;
  }

  @override
  set mainBankAccount(BankAccountStore value) {
    _$mainBankAccountAtom.reportWrite(value, super.mainBankAccount, () {
      super.mainBankAccount = value;
    });
  }

  final _$_CompanyStoreActionController = ActionController(name: '_CompanyStore');

  @override
  void setAddress(String address) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.setAddress');
    try {
      return super.setAddress(address);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNameAndAddress(String nameAndAddress) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.setNameAndAddress');
    try {
      return super.setNameAndAddress(nameAndAddress);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRegNumber(int regNumber) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.setRegNumber');
    try {
      return super.setRegNumber(regNumber);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccounts(List<BankAccountStore> bankAccounts) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.setBankAccounts');
    try {
      return super.setBankAccounts(bankAccounts);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMainBankAccount(BankAccountStore mainBankAccount) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.setMainBankAccount');
    try {
      return super.setMainBankAccount(mainBankAccount);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(CompanyStore storeToClone) {
    final _$actionInfo = _$_CompanyStoreActionController.startAction(name: '_CompanyStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_CompanyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
address: ${address},
name: ${name},
nameAndAddress: ${nameAndAddress},
regNumber: ${regNumber},
bankAccounts: ${bankAccounts},
mainBankAccount: ${mainBankAccount}
    ''';
  }
}

mixin _$CompanyInfoStore on _CompanyInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_CompanyInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_CompanyInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$addressAtom = Atom(name: '_CompanyInfoStore.address');

  @override
  String get address {
    _$addressAtom.reportRead();
    return super.address;
  }

  @override
  set address(String value) {
    _$addressAtom.reportWrite(value, super.address, () {
      super.address = value;
    });
  }

  final _$nameAtom = Atom(name: '_CompanyInfoStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$nameAndAddressAtom = Atom(name: '_CompanyInfoStore.nameAndAddress');

  @override
  String get nameAndAddress {
    _$nameAndAddressAtom.reportRead();
    return super.nameAndAddress;
  }

  @override
  set nameAndAddress(String value) {
    _$nameAndAddressAtom.reportWrite(value, super.nameAndAddress, () {
      super.nameAndAddress = value;
    });
  }

  final _$nameAndRegNumberAtom = Atom(name: '_CompanyInfoStore.nameAndRegNumber');

  @override
  String get nameAndRegNumber {
    _$nameAndRegNumberAtom.reportRead();
    return super.nameAndRegNumber;
  }

  @override
  set nameAndRegNumber(String value) {
    _$nameAndRegNumberAtom.reportWrite(value, super.nameAndRegNumber, () {
      super.nameAndRegNumber = value;
    });
  }

  final _$bankAccountsAtom = Atom(name: '_CompanyInfoStore.bankAccounts');

  @override
  ObservableList<BankAccountInfoStore> get bankAccounts {
    _$bankAccountsAtom.reportRead();
    return super.bankAccounts;
  }

  @override
  set bankAccounts(ObservableList<BankAccountInfoStore> value) {
    _$bankAccountsAtom.reportWrite(value, super.bankAccounts, () {
      super.bankAccounts = value;
    });
  }

  final _$mainAccountAtom = Atom(name: '_CompanyInfoStore.mainAccount');

  @override
  BankAccountInfoStore get mainAccount {
    _$mainAccountAtom.reportRead();
    return super.mainAccount;
  }

  @override
  set mainAccount(BankAccountInfoStore value) {
    _$mainAccountAtom.reportWrite(value, super.mainAccount, () {
      super.mainAccount = value;
    });
  }

  final _$_CompanyInfoStoreActionController = ActionController(name: '_CompanyInfoStore');

  @override
  void setAddress(String address) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.setAddress');
    try {
      return super.setAddress(address);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNameAndAddress(String nameAndAddress) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.setNameAndAddress');
    try {
      return super.setNameAndAddress(nameAndAddress);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNameAndRegNumber(String nameAndRegNumber) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.setNameAndRegNumber');
    try {
      return super.setNameAndRegNumber(nameAndRegNumber);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccounts(List<BankAccountInfoStore> bankAccounts) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.setBankAccounts');
    try {
      return super.setBankAccounts(bankAccounts);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMainAccount(BankAccountInfoStore mainAccount) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.setMainAccount');
    try {
      return super.setMainAccount(mainAccount);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(CompanyInfoStore storeToClone) {
    final _$actionInfo = _$_CompanyInfoStoreActionController.startAction(name: '_CompanyInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_CompanyInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
address: ${address},
name: ${name},
nameAndAddress: ${nameAndAddress},
nameAndRegNumber: ${nameAndRegNumber},
bankAccounts: ${bankAccounts},
mainAccount: ${mainAccount}
    ''';
  }
}
