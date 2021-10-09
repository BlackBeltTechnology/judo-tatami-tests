//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.store;

class GardenStore extends _GardenStore with _$GardenStore {
  GardenStore() : super();

  GardenStore.clone(GardenStore storeToClone) : super.clone(storeToClone);
}

abstract class _GardenStore with Store {
  _GardenStore();

  _GardenStore.clone(GardenStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    address = storeToClone.address;
    id = storeToClone.id;
    lastMowingDate = storeToClone.lastMowingDate;
    pretty = storeToClone.pretty;
    type = storeToClone.type;

    // Relations
    if (storeToClone.equipment != null) {
      equipment = ObservableList.of(storeToClone.equipment);
    } else {
      equipment = ObservableList.of([]);
    }
    if (storeToClone.extraGnome != null) {
      extraGnome = GnomeStore.clone(storeToClone.extraGnome);
    } else {
      extraGnome = null;
    }
    if (storeToClone.firstWorkingEquipment != null) {
      firstWorkingEquipment = EquipmentStore.clone(storeToClone.firstWorkingEquipment);
    } else {
      firstWorkingEquipment = null;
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
    if (storeToClone.lawn != null) {
      lawn = LawnStore.clone(storeToClone.lawn);
    } else {
      lawn = null;
    }
    if (storeToClone.redFlowers != null) {
      redFlowers = ObservableList.of(storeToClone.redFlowers);
    } else {
      redFlowers = ObservableList.of([]);
    }
    if (storeToClone.workingEquipment != null) {
      workingEquipment = ObservableList.of(storeToClone.workingEquipment);
    } else {
      workingEquipment = ObservableList.of([]);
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
  bool pretty = false;

  @observable
  TypesGardenType type;

  // Relations

  @observable
  var equipment = ObservableList<EquipmentStore>();

  @observable
  GnomeStore extraGnome;

  @observable
  EquipmentStore firstWorkingEquipment;

  @observable
  var flowers = ObservableList<FlowerStore>();

  @observable
  GnomeStore gnome;

  @observable
  LawnStore lawn;

  @observable
  var redFlowers = ObservableList<FlowerStore>();

  @observable
  var workingEquipment = ObservableList<EquipmentStore>();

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
  void setPretty(bool pretty) {
    this.pretty = pretty;
  }

  @action
  void setType(TypesGardenType type) {
    this.type = type;
  }

  // Relations
  @action
  void setEquipment(List<EquipmentStore> equipment) {
    this.equipment.clear();
    this.equipment.addAll(equipment);
  }

  @action
  void setExtraGnome(GnomeStore extraGnome) {
    this.extraGnome = extraGnome;
  }

  @action
  void setFirstWorkingEquipment(EquipmentStore firstWorkingEquipment) {
    this.firstWorkingEquipment = firstWorkingEquipment;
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
  void setLawn(LawnStore lawn) {
    this.lawn = lawn;
  }

  @action
  void setRedFlowers(List<FlowerStore> redFlowers) {
    this.redFlowers.clear();
    this.redFlowers.addAll(redFlowers);
  }

  @action
  void setWorkingEquipment(List<EquipmentStore> workingEquipment) {
    this.workingEquipment.clear();
    this.workingEquipment.addAll(workingEquipment);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _GardenStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(GardenStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    address = storeToClone.address;
    id = storeToClone.id;
    lastMowingDate = storeToClone.lastMowingDate;
    pretty = storeToClone.pretty;
    type = storeToClone.type;

    // Relations
    if (storeToClone.equipment != null) {
      equipment = ObservableList.of(storeToClone.equipment);
    } else {
      equipment = ObservableList.of([]);
    }
    if (storeToClone.extraGnome != null) {
      extraGnome = GnomeStore.clone(storeToClone.extraGnome);
    } else {
      extraGnome = null;
    }
    if (storeToClone.firstWorkingEquipment != null) {
      firstWorkingEquipment = EquipmentStore.clone(storeToClone.firstWorkingEquipment);
    } else {
      firstWorkingEquipment = null;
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
    if (storeToClone.lawn != null) {
      lawn = LawnStore.clone(storeToClone.lawn);
    } else {
      lawn = null;
    }
    if (storeToClone.redFlowers != null) {
      redFlowers = ObservableList.of(storeToClone.redFlowers);
    } else {
      redFlowers = ObservableList.of([]);
    }
    if (storeToClone.workingEquipment != null) {
      workingEquipment = ObservableList.of(storeToClone.workingEquipment);
    } else {
      workingEquipment = ObservableList.of([]);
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
