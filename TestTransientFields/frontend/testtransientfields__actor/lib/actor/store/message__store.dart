//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestTransientFields::Actor

part of actor.store;

class MessageStore extends _MessageStore with _$MessageStore {
  MessageStore() : super();

  MessageStore.clone(MessageStore storeToClone) : super.clone(storeToClone);
}

abstract class _MessageStore with Store {
  _MessageStore();

  _MessageStore.clone(MessageStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    costs = storeToClone.costs;
    effectiveDate = storeToClone.effectiveDate;
    message = storeToClone.message;
    numberOfUsers = storeToClone.numberOfUsers;

    // Relations
    if (storeToClone.allManagers != null) {
      allManagers = ObservableList.of(storeToClone.allManagers);
    } else {
      allManagers = ObservableList.of([]);
    }
    if (storeToClone.assistants != null) {
      assistants = ObservableList.of(storeToClone.assistants);
    } else {
      assistants = ObservableList.of([]);
    }
    if (storeToClone.manager != null) {
      manager = ManagerStore.clone(storeToClone.manager);
    } else {
      manager = null;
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
  double costs;

  @observable
  DateTime effectiveDate;

  @observable
  String message;

  @observable
  int numberOfUsers;

  // Relations

  @observable
  var allManagers = ObservableList<ManagerStore>();

  @observable
  var assistants = ObservableList<ManagerStore>();

  @observable
  ManagerStore manager;

  // Attributes
  @action
  void setCosts(double costs) {
    this.costs = costs;
  }

  @action
  void setEffectiveDate(DateTime effectiveDate) {
    this.effectiveDate = effectiveDate;
  }

  @action
  void setMessage(String message) {
    this.message = message;
  }

  @action
  void setNumberOfUsers(int numberOfUsers) {
    this.numberOfUsers = numberOfUsers;
  }

  // Relations
  @action
  void setAllManagers(List<ManagerStore> allManagers) {
    this.allManagers.clear();
    this.allManagers.addAll(allManagers);
  }

  @action
  void setAssistants(List<ManagerStore> assistants) {
    this.assistants.clear();
    this.assistants.addAll(assistants);
  }

  @action
  void setManager(ManagerStore manager) {
    this.manager = manager;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _MessageStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(MessageStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    costs = storeToClone.costs;
    effectiveDate = storeToClone.effectiveDate;
    message = storeToClone.message;
    numberOfUsers = storeToClone.numberOfUsers;

    // Relations
    if (storeToClone.allManagers != null) {
      allManagers = ObservableList.of(storeToClone.allManagers);
    } else {
      allManagers = ObservableList.of([]);
    }
    if (storeToClone.assistants != null) {
      assistants = ObservableList.of(storeToClone.assistants);
    } else {
      assistants = ObservableList.of([]);
    }
    if (storeToClone.manager != null) {
      manager = ManagerStore.clone(storeToClone.manager);
    } else {
      manager = null;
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
