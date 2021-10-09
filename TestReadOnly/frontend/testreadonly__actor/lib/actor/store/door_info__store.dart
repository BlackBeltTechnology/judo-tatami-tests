//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestReadOnly::Actor

part of actor.store;

class DoorInfoStore extends _DoorInfoStore with _$DoorInfoStore {
  DoorInfoStore() : super();

  DoorInfoStore.clone(DoorInfoStore storeToClone) : super.clone(storeToClone);
}

abstract class _DoorInfoStore with Store {
  _DoorInfoStore();

  _DoorInfoStore.clone(DoorInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    material = storeToClone.material;
    selectMaterial = storeToClone.selectMaterial;
    sign = storeToClone.sign;

    // Relations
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
  TestReadOnlyMaterial material;

  @observable
  bool selectMaterial = false;

  @observable
  String sign;

  // Relations

  // Attributes
  @action
  void setMaterial(TestReadOnlyMaterial material) {
    this.material = material;
  }

  @action
  void setSelectMaterial(bool selectMaterial) {
    this.selectMaterial = selectMaterial;
  }

  @action
  void setSign(String sign) {
    this.sign = sign;
  }

  // Relations

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DoorInfoStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(DoorInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    material = storeToClone.material;
    selectMaterial = storeToClone.selectMaterial;
    sign = storeToClone.sign;

    // Relations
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
