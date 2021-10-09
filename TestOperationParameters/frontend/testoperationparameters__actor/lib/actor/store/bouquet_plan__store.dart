//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.store;

class BouquetPlanStore extends _BouquetPlanStore with _$BouquetPlanStore {
  BouquetPlanStore() : super();

  BouquetPlanStore.clone(BouquetPlanStore storeToClone) : super.clone(storeToClone);
}

abstract class _BouquetPlanStore with Store {
  _BouquetPlanStore();

  _BouquetPlanStore.clone(BouquetPlanStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    wrapperColour = storeToClone.wrapperColour;

    // Relations
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.roses != null) {
      roses = ObservableList.of(storeToClone.roses);
    } else {
      roses = ObservableList.of([]);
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
  String wrapperColour;

  // Relations

  @observable
  var flowers = ObservableList<FlowerInfoStore>();

  @observable
  var roses = ObservableList<FlowerInfoStore>();

  // Attributes
  @action
  void setWrapperColour(String wrapperColour) {
    this.wrapperColour = wrapperColour;
  }

  // Relations
  @action
  void setFlowers(List<FlowerInfoStore> flowers) {
    this.flowers.clear();
    this.flowers.addAll(flowers);
  }

  @action
  void setRoses(List<FlowerInfoStore> roses) {
    this.roses.clear();
    this.roses.addAll(roses);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _BouquetPlanStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(BouquetPlanStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    wrapperColour = storeToClone.wrapperColour;

    // Relations
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.roses != null) {
      roses = ObservableList.of(storeToClone.roses);
    } else {
      roses = ObservableList.of([]);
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
