//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.store;

class BouquetStore extends _BouquetStore with _$BouquetStore {
  BouquetStore() : super();

  BouquetStore.clone(BouquetStore storeToClone) : super.clone(storeToClone);
}

abstract class _BouquetStore with Store {
  _BouquetStore();

  _BouquetStore.clone(BouquetStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    pretty = storeToClone.pretty;

    // Relations
    if (storeToClone.decoration != null) {
      decoration = DecorationStore.clone(storeToClone.decoration);
    } else {
      decoration = null;
    }
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.origin != null) {
      origin = ObservableList.of(storeToClone.origin);
    } else {
      origin = ObservableList.of([]);
    }
    if (storeToClone.redFlowers != null) {
      redFlowers = ObservableList.of(storeToClone.redFlowers);
    } else {
      redFlowers = ObservableList.of([]);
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
  bool pretty = false;

  // Relations

  @observable
  DecorationStore decoration;

  @observable
  var flowers = ObservableList<FlowerStore>();

  @observable
  var origin = ObservableList<GardenStore>();

  @observable
  var redFlowers = ObservableList<FlowerStore>();

  // Attributes
  @action
  void setPretty(bool pretty) {
    this.pretty = pretty;
  }

  // Relations
  @action
  void setDecoration(DecorationStore decoration) {
    this.decoration = decoration;
  }

  @action
  void setFlowers(List<FlowerStore> flowers) {
    this.flowers.clear();
    this.flowers.addAll(flowers);
  }

  @action
  void setOrigin(List<GardenStore> origin) {
    this.origin.clear();
    this.origin.addAll(origin);
  }

  @action
  void setRedFlowers(List<FlowerStore> redFlowers) {
    this.redFlowers.clear();
    this.redFlowers.addAll(redFlowers);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _BouquetStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(BouquetStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    pretty = storeToClone.pretty;

    // Relations
    if (storeToClone.decoration != null) {
      decoration = DecorationStore.clone(storeToClone.decoration);
    } else {
      decoration = null;
    }
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.origin != null) {
      origin = ObservableList.of(storeToClone.origin);
    } else {
      origin = ObservableList.of([]);
    }
    if (storeToClone.redFlowers != null) {
      redFlowers = ObservableList.of(storeToClone.redFlowers);
    } else {
      redFlowers = ObservableList.of([]);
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
