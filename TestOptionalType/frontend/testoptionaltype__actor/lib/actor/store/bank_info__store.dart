//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOptionalType::Actor

part of actor.store;

class BankInfoStore extends _BankInfoStore with _$BankInfoStore {
  BankInfoStore() : super();

  BankInfoStore.clone(BankInfoStore storeToClone) : super.clone(storeToClone);
}

abstract class _BankInfoStore with Store {
  _BankInfoStore();

  _BankInfoStore.clone(BankInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    address = storeToClone.address;
    name = storeToClone.name;

    // Relations
    if (storeToClone.bankAccounts != null) {
      bankAccounts = ObservableList.of(storeToClone.bankAccounts);
    } else {
      bankAccounts = ObservableList.of([]);
    }
  }

  // ignore: non_constant_identifier_names
  String internal__identifier;

  // ignore: non_constant_identifier_names
  String internal__signedIdentifier;

  // ignore: non_constant_identifier_names
  String internal__referenceIdentifier = Uuid().v1();

  // ignore: non_constant_identifier_names
  @observable
  bool internal__updatable = true;

  // ignore: non_constant_identifier_names
  @observable
  bool internal__deletable = true;

  // Attributes

  @observable
  String address;

  @observable
  String name;

  // Relations

  @observable
  var bankAccounts = ObservableList<BankAccountInfoStore>();

  // Attributes
  @action
  void setAddress(String address) {
    this.address = address;
  }

  @action
  void setName(String name) {
    this.name = name;
  }

  // Relations
  @action
  void setBankAccounts(List<BankAccountInfoStore> bankAccounts) {
    this.bankAccounts.clear();
    this.bankAccounts.addAll(bankAccounts);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _BankInfoStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(BankInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    address = storeToClone.address;
    name = storeToClone.name;

    // Relations
    if (storeToClone.bankAccounts != null) {
      bankAccounts = ObservableList.of(storeToClone.bankAccounts);
    } else {
      bankAccounts = ObservableList.of([]);
    }
  }

  ////

  /*
    @observable
    ObservableFuture<NorthwindServicesProductInfoStore> _northwindServicesProductInfoStoreFuture;

    @computed
    StoreState get store__state {
      if (_northwindServicesProductInfoStoreFuture == null ||
       _northwindServicesProductInfoStoreFuture.status == FutureStatus.rejected) {
        return StoreState.initial;
      }
      return _northwindServicesProductInfoStoreFuture.status == FutureStatus.pending
        ? StoreState.loading
        : StoreState.loaded;
    }
    */

}
