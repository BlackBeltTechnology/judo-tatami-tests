//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.store;

class GardenPlanStore extends _GardenPlanStore with _$GardenPlanStore {
  GardenPlanStore() : super();

  GardenPlanStore.clone(GardenPlanStore storeToClone) : super.clone(storeToClone);
}

abstract class _GardenPlanStore with Store {
  _GardenPlanStore();

  _GardenPlanStore.clone(GardenPlanStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    address = storeToClone.address;
    desiredType = storeToClone.desiredType;
    lastMowingDate = storeToClone.lastMowingDate;
    pretty = storeToClone.pretty;
    type = storeToClone.type;

    // Relations
    if (storeToClone.allFlowers != null) {
      allFlowers = ObservableList.of(storeToClone.allFlowers);
    } else {
      allFlowers = ObservableList.of([]);
    }
    if (storeToClone.anyGnome != null) {
      anyGnome = GnomeInfoStore.clone(storeToClone.anyGnome);
    } else {
      anyGnome = null;
    }
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.gnome != null) {
      gnome = GnomeInfoStore.clone(storeToClone.gnome);
    } else {
      gnome = null;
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
  TypesGardenType desiredType;

  @observable
  DateTime lastMowingDate;

  @observable
  bool pretty = false;

  @observable
  TypesGardenType type;

  // Relations

  @observable
  var allFlowers = ObservableList<FlowerInfoStore>();

  @observable
  GnomeInfoStore anyGnome;

  @observable
  var flowers = ObservableList<FlowerInfoStore>();

  @observable
  GnomeInfoStore gnome;

  // Attributes
  @action
  void setAddress(String address) {
    this.address = address;
  }

  @action
  void setDesiredType(TypesGardenType desiredType) {
    this.desiredType = desiredType;
  }

  @action
  void setLastMowingDate(DateTime lastMowingDate) {
    this.lastMowingDate = lastMowingDate;
  }

  @action
  void setPretty(bool pretty) {
    this.pretty = pretty;
  }

  @action
  void setType(TypesGardenType type) {
    this.type = type;
  }

  // Relations
  @action
  void setAllFlowers(List<FlowerInfoStore> allFlowers) {
    this.allFlowers.clear();
    this.allFlowers.addAll(allFlowers);
  }

  @action
  void setAnyGnome(GnomeInfoStore anyGnome) {
    this.anyGnome = anyGnome;
  }

  @action
  void setFlowers(List<FlowerInfoStore> flowers) {
    this.flowers.clear();
    this.flowers.addAll(flowers);
  }

  @action
  void setGnome(GnomeInfoStore gnome) {
    this.gnome = gnome;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _GardenPlanStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(GardenPlanStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    address = storeToClone.address;
    desiredType = storeToClone.desiredType;
    lastMowingDate = storeToClone.lastMowingDate;
    pretty = storeToClone.pretty;
    type = storeToClone.type;

    // Relations
    if (storeToClone.allFlowers != null) {
      allFlowers = ObservableList.of(storeToClone.allFlowers);
    } else {
      allFlowers = ObservableList.of([]);
    }
    if (storeToClone.anyGnome != null) {
      anyGnome = GnomeInfoStore.clone(storeToClone.anyGnome);
    } else {
      anyGnome = null;
    }
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.gnome != null) {
      gnome = GnomeInfoStore.clone(storeToClone.gnome);
    } else {
      gnome = null;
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
