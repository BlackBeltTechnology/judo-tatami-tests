//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.store;

class DentistStore extends _DentistStore with _$DentistStore {
  DentistStore() : super();

  DentistStore.clone(DentistStore storeToClone) : super.clone(storeToClone);
}

abstract class _DentistStore with Store {
  _DentistStore();

  _DentistStore.clone(DentistStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    name = storeToClone.name;

    // Relations
    if (storeToClone.shops != null) {
      shops = ObservableList.of(storeToClone.shops);
    } else {
      shops = ObservableList.of([]);
    }
    if (storeToClone.shopsStrangeNameRelation != null) {
      shopsStrangeNameRelation = ObservableList.of(storeToClone.shopsStrangeNameRelation);
    } else {
      shopsStrangeNameRelation = ObservableList.of([]);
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
  String name;

  // Relations

  @observable
  var shops = ObservableList<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>();

  @observable
  var shopsStrangeNameRelation = ObservableList<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>();

  // Attributes
  @action
  void setName(String name) {
    this.name = name;
  }

  // Relations
  @action
  void setShops(List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> shops) {
    this.shops.clear();
    this.shops.addAll(shops);
  }

  @action
  void setShopsStrangeNameRelation(List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> shopsStrangeNameRelation) {
    this.shopsStrangeNameRelation.clear();
    this.shopsStrangeNameRelation.addAll(shopsStrangeNameRelation);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DentistStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(DentistStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    name = storeToClone.name;

    // Relations
    if (storeToClone.shops != null) {
      shops = ObservableList.of(storeToClone.shops);
    } else {
      shops = ObservableList.of([]);
    }
    if (storeToClone.shopsStrangeNameRelation != null) {
      shopsStrangeNameRelation = ObservableList.of(storeToClone.shopsStrangeNameRelation);
    } else {
      shopsStrangeNameRelation = ObservableList.of([]);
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
