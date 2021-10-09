//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.store;

class GardenInfoStore extends _GardenInfoStore with _$GardenInfoStore {
  GardenInfoStore() : super();

  GardenInfoStore.clone(GardenInfoStore storeToClone) : super.clone(storeToClone);
}

abstract class _GardenInfoStore with Store {
  _GardenInfoStore();

  _GardenInfoStore.clone(GardenInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    address = storeToClone.address;
    desiredType = storeToClone.desiredType;
    id = storeToClone.id;
    lastMowingDate = storeToClone.lastMowingDate;
    pretty = storeToClone.pretty;
    type = storeToClone.type;

    // Relations
    if (storeToClone.daisies != null) {
      daisies = ObservableList.of(storeToClone.daisies);
    } else {
      daisies = ObservableList.of([]);
    }
    if (storeToClone.delicateFlowers != null) {
      delicateFlowers = ObservableList.of(storeToClone.delicateFlowers);
    } else {
      delicateFlowers = ObservableList.of([]);
    }
    if (storeToClone.equipment != null) {
      equipment = ObservableList.of(storeToClone.equipment);
    } else {
      equipment = ObservableList.of([]);
    }
    if (storeToClone.extraGnome != null) {
      extraGnome = GnomeInfoStore.clone(storeToClone.extraGnome);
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
      gnome = GnomeInfoStore.clone(storeToClone.gnome);
    } else {
      gnome = null;
    }
    if (storeToClone.lawn != null) {
      lawn = LawnStore.clone(storeToClone.lawn);
    } else {
      lawn = null;
    }
    if (storeToClone.oneDaisy != null) {
      oneDaisy = FlowerInfoStore.clone(storeToClone.oneDaisy);
    } else {
      oneDaisy = null;
    }
    if (storeToClone.redFlowers != null) {
      redFlowers = ObservableList.of(storeToClone.redFlowers);
    } else {
      redFlowers = ObservableList.of([]);
    }
    if (storeToClone.welcomeFlower != null) {
      welcomeFlower = FlowerInfoStore.clone(storeToClone.welcomeFlower);
    } else {
      welcomeFlower = null;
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
  TypesGardenType desiredType;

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
  var daisies = ObservableList<FlowerInfoStore>();

  @observable
  var delicateFlowers = ObservableList<FlowerInfoStore>();

  @observable
  var equipment = ObservableList<EquipmentStore>();

  @observable
  GnomeInfoStore extraGnome;

  @observable
  EquipmentStore firstWorkingEquipment;

  @observable
  var flowers = ObservableList<FlowerInfoStore>();

  @observable
  GnomeInfoStore gnome;

  @observable
  LawnStore lawn;

  @observable
  FlowerInfoStore oneDaisy;

  @observable
  var redFlowers = ObservableList<FlowerInfoStore>();

  @observable
  FlowerInfoStore welcomeFlower;

  @observable
  var workingEquipment = ObservableList<EquipmentStore>();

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
  void setDaisies(List<FlowerInfoStore> daisies) {
    this.daisies.clear();
    this.daisies.addAll(daisies);
  }

  @action
  void setDelicateFlowers(List<FlowerInfoStore> delicateFlowers) {
    this.delicateFlowers.clear();
    this.delicateFlowers.addAll(delicateFlowers);
  }

  @action
  void setEquipment(List<EquipmentStore> equipment) {
    this.equipment.clear();
    this.equipment.addAll(equipment);
  }

  @action
  void setExtraGnome(GnomeInfoStore extraGnome) {
    this.extraGnome = extraGnome;
  }

  @action
  void setFirstWorkingEquipment(EquipmentStore firstWorkingEquipment) {
    this.firstWorkingEquipment = firstWorkingEquipment;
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

  @action
  void setLawn(LawnStore lawn) {
    this.lawn = lawn;
  }

  @action
  void setOneDaisy(FlowerInfoStore oneDaisy) {
    this.oneDaisy = oneDaisy;
  }

  @action
  void setRedFlowers(List<FlowerInfoStore> redFlowers) {
    this.redFlowers.clear();
    this.redFlowers.addAll(redFlowers);
  }

  @action
  void setWelcomeFlower(FlowerInfoStore welcomeFlower) {
    this.welcomeFlower = welcomeFlower;
  }

  @action
  void setWorkingEquipment(List<EquipmentStore> workingEquipment) {
    this.workingEquipment.clear();
    this.workingEquipment.addAll(workingEquipment);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _GardenInfoStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(GardenInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    address = storeToClone.address;
    desiredType = storeToClone.desiredType;
    id = storeToClone.id;
    lastMowingDate = storeToClone.lastMowingDate;
    pretty = storeToClone.pretty;
    type = storeToClone.type;

    // Relations
    if (storeToClone.daisies != null) {
      daisies = ObservableList.of(storeToClone.daisies);
    } else {
      daisies = ObservableList.of([]);
    }
    if (storeToClone.delicateFlowers != null) {
      delicateFlowers = ObservableList.of(storeToClone.delicateFlowers);
    } else {
      delicateFlowers = ObservableList.of([]);
    }
    if (storeToClone.equipment != null) {
      equipment = ObservableList.of(storeToClone.equipment);
    } else {
      equipment = ObservableList.of([]);
    }
    if (storeToClone.extraGnome != null) {
      extraGnome = GnomeInfoStore.clone(storeToClone.extraGnome);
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
      gnome = GnomeInfoStore.clone(storeToClone.gnome);
    } else {
      gnome = null;
    }
    if (storeToClone.lawn != null) {
      lawn = LawnStore.clone(storeToClone.lawn);
    } else {
      lawn = null;
    }
    if (storeToClone.oneDaisy != null) {
      oneDaisy = FlowerInfoStore.clone(storeToClone.oneDaisy);
    } else {
      oneDaisy = null;
    }
    if (storeToClone.redFlowers != null) {
      redFlowers = ObservableList.of(storeToClone.redFlowers);
    } else {
      redFlowers = ObservableList.of([]);
    }
    if (storeToClone.welcomeFlower != null) {
      welcomeFlower = FlowerInfoStore.clone(storeToClone.welcomeFlower);
    } else {
      welcomeFlower = null;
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
