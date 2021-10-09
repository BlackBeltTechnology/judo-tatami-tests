//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.store;

class LawnStore extends _LawnStore with _$LawnStore {
  LawnStore() : super();

  LawnStore.clone(LawnStore storeToClone) : super.clone(storeToClone);
}

abstract class _LawnStore with Store {
  _LawnStore();

  _LawnStore.clone(LawnStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    address = storeToClone.address;
    id = storeToClone.id;
    lastMowingDate = storeToClone.lastMowingDate;
    purpose = storeToClone.purpose;

    // Relations
    if (storeToClone.extraGnome != null) {
      extraGnome = GnomeStore.clone(storeToClone.extraGnome);
    } else {
      extraGnome = null;
    }
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.gnome != null) {
      gnome = GnomeStore.clone(storeToClone.gnome);
    } else {
      gnome = null;
    }
    if (storeToClone.neighbours != null) {
      neighbours = ObservableList.of(storeToClone.neighbours);
    } else {
      neighbours = ObservableList.of([]);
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
  String address;

  @observable
  int id;

  @observable
  DateTime lastMowingDate;

  @observable
  TypesPurpose purpose;

  // Relations

  @observable
  GnomeStore extraGnome;

  @observable
  var flowers = ObservableList<FlowerStore>();

  @observable
  GnomeStore gnome;

  @observable
  var neighbours = ObservableList<LawnStore>();

  @observable
  var redFlowers = ObservableList<FlowerStore>();

  // Attributes
  @action
  void setAddress(String address) {
    this.address = address;
  }

  @action
  void setId(int id) {
    this.id = id;
  }

  @action
  void setLastMowingDate(DateTime lastMowingDate) {
    this.lastMowingDate = lastMowingDate;
  }

  @action
  void setPurpose(TypesPurpose purpose) {
    this.purpose = purpose;
  }

  // Relations
  @action
  void setExtraGnome(GnomeStore extraGnome) {
    this.extraGnome = extraGnome;
  }

  @action
  void setFlowers(List<FlowerStore> flowers) {
    this.flowers.clear();
    this.flowers.addAll(flowers);
  }

  @action
  void setGnome(GnomeStore gnome) {
    this.gnome = gnome;
  }

  @action
  void setNeighbours(List<LawnStore> neighbours) {
    this.neighbours.clear();
    this.neighbours.addAll(neighbours);
  }

  @action
  void setRedFlowers(List<FlowerStore> redFlowers) {
    this.redFlowers.clear();
    this.redFlowers.addAll(redFlowers);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _LawnStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(LawnStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    address = storeToClone.address;
    id = storeToClone.id;
    lastMowingDate = storeToClone.lastMowingDate;
    purpose = storeToClone.purpose;

    // Relations
    if (storeToClone.extraGnome != null) {
      extraGnome = GnomeStore.clone(storeToClone.extraGnome);
    } else {
      extraGnome = null;
    }
    if (storeToClone.flowers != null) {
      flowers = ObservableList.of(storeToClone.flowers);
    } else {
      flowers = ObservableList.of([]);
    }
    if (storeToClone.gnome != null) {
      gnome = GnomeStore.clone(storeToClone.gnome);
    } else {
      gnome = null;
    }
    if (storeToClone.neighbours != null) {
      neighbours = ObservableList.of(storeToClone.neighbours);
    } else {
      neighbours = ObservableList.of([]);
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
