//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestReadOnly::Actor

part of actor.store;

class RoomInfoStore extends _RoomInfoStore with _$RoomInfoStore {
  RoomInfoStore() : super();

  RoomInfoStore.clone(RoomInfoStore storeToClone) : super.clone(storeToClone);
}

abstract class _RoomInfoStore with Store {
  _RoomInfoStore();

  _RoomInfoStore.clone(RoomInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    area = storeToClone.area;
    built = storeToClone.built;
    cozy = storeToClone.cozy;
    feedbackAllowed = storeToClone.feedbackAllowed;
    furnished = storeToClone.furnished;
    goodbye = storeToClone.goodbye;
    happyFeedback = storeToClone.happyFeedback;
    message = storeToClone.message;
    moreInfo = storeToClone.moreInfo;
    name = storeToClone.name;
    sadFeedback = storeToClone.sadFeedback;
    style = storeToClone.style;
    uncomfy = storeToClone.uncomfy;
    updateDoors = storeToClone.updateDoors;
    welcome = storeToClone.welcome;

    // Relations
    if (storeToClone.backDoor != null) {
      backDoor = DoorInfoStore.clone(storeToClone.backDoor);
    } else {
      backDoor = null;
    }
    if (storeToClone.colours != null) {
      colours = ObservableList.of(storeToClone.colours);
    } else {
      colours = ObservableList.of([]);
    }
    if (storeToClone.frontDoor != null) {
      frontDoor = DoorInfoStore.clone(storeToClone.frontDoor);
    } else {
      frontDoor = null;
    }
    if (storeToClone.furnitures != null) {
      furnitures = ObservableList.of(storeToClone.furnitures);
    } else {
      furnitures = ObservableList.of([]);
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
  double area;

  @observable
  DateTime built;

  @observable
  bool cozy = false;

  @observable
  bool feedbackAllowed = false;

  @observable
  DateTime furnished;

  @observable
  String goodbye;

  @observable
  String happyFeedback;

  @observable
  String message;

  @observable
  String moreInfo;

  @observable
  String name;

  @observable
  String sadFeedback;

  @observable
  String style;

  @observable
  bool uncomfy = false;

  @observable
  bool updateDoors = false;

  @observable
  String welcome;

  // Relations

  @observable
  DoorInfoStore backDoor;

  @observable
  var colours = ObservableList<ColourInfoStore>();

  @observable
  DoorInfoStore frontDoor;

  @observable
  var furnitures = ObservableList<FurnitureInfoStore>();

  // Attributes
  @action
  void setArea(double area) {
    this.area = area;
  }

  @action
  void setBuilt(DateTime built) {
    this.built = built;
  }

  @action
  void setCozy(bool cozy) {
    this.cozy = cozy;
  }

  @action
  void setFeedbackAllowed(bool feedbackAllowed) {
    this.feedbackAllowed = feedbackAllowed;
  }

  @action
  void setFurnished(DateTime furnished) {
    this.furnished = furnished;
  }

  @action
  void setGoodbye(String goodbye) {
    this.goodbye = goodbye;
  }

  @action
  void setHappyFeedback(String happyFeedback) {
    this.happyFeedback = happyFeedback;
  }

  @action
  void setMessage(String message) {
    this.message = message;
  }

  @action
  void setMoreInfo(String moreInfo) {
    this.moreInfo = moreInfo;
  }

  @action
  void setName(String name) {
    this.name = name;
  }

  @action
  void setSadFeedback(String sadFeedback) {
    this.sadFeedback = sadFeedback;
  }

  @action
  void setStyle(String style) {
    this.style = style;
  }

  @action
  void setUncomfy(bool uncomfy) {
    this.uncomfy = uncomfy;
  }

  @action
  void setUpdateDoors(bool updateDoors) {
    this.updateDoors = updateDoors;
  }

  @action
  void setWelcome(String welcome) {
    this.welcome = welcome;
  }

  // Relations
  @action
  void setBackDoor(DoorInfoStore backDoor) {
    this.backDoor = backDoor;
  }

  @action
  void setColours(List<ColourInfoStore> colours) {
    this.colours.clear();
    this.colours.addAll(colours);
  }

  @action
  void setFrontDoor(DoorInfoStore frontDoor) {
    this.frontDoor = frontDoor;
  }

  @action
  void setFurnitures(List<FurnitureInfoStore> furnitures) {
    this.furnitures.clear();
    this.furnitures.addAll(furnitures);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _RoomInfoStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(RoomInfoStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    area = storeToClone.area;
    built = storeToClone.built;
    cozy = storeToClone.cozy;
    feedbackAllowed = storeToClone.feedbackAllowed;
    furnished = storeToClone.furnished;
    goodbye = storeToClone.goodbye;
    happyFeedback = storeToClone.happyFeedback;
    message = storeToClone.message;
    moreInfo = storeToClone.moreInfo;
    name = storeToClone.name;
    sadFeedback = storeToClone.sadFeedback;
    style = storeToClone.style;
    uncomfy = storeToClone.uncomfy;
    updateDoors = storeToClone.updateDoors;
    welcome = storeToClone.welcome;

    // Relations
    if (storeToClone.backDoor != null) {
      backDoor = DoorInfoStore.clone(storeToClone.backDoor);
    } else {
      backDoor = null;
    }
    if (storeToClone.colours != null) {
      colours = ObservableList.of(storeToClone.colours);
    } else {
      colours = ObservableList.of([]);
    }
    if (storeToClone.frontDoor != null) {
      frontDoor = DoorInfoStore.clone(storeToClone.frontDoor);
    } else {
      frontDoor = null;
    }
    if (storeToClone.furnitures != null) {
      furnitures = ObservableList.of(storeToClone.furnitures);
    } else {
      furnitures = ObservableList.of([]);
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
