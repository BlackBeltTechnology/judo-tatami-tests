//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestTransientFields::Actor

part of actor.store;

class CampaignStore extends _CampaignStore with _$CampaignStore {
  CampaignStore() : super();

  CampaignStore.clone(CampaignStore storeToClone) : super.clone(storeToClone);
}

abstract class _CampaignStore with Store {
  _CampaignStore();

  _CampaignStore.clone(CampaignStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    description = storeToClone.description;
    finishDate = storeToClone.finishDate;
    startDate = storeToClone.startDate;
    title = storeToClone.title;

    // Relations
    if (storeToClone.confirmationRequests != null) {
      confirmationRequests = ObservableList.of(storeToClone.confirmationRequests);
    } else {
      confirmationRequests = ObservableList.of([]);
    }
    if (storeToClone.futureRequests != null) {
      futureRequests = ObservableList.of(storeToClone.futureRequests);
    } else {
      futureRequests = ObservableList.of([]);
    }
    if (storeToClone.message != null) {
      message = MessageStore.clone(storeToClone.message);
    } else {
      message = null;
    }
    if (storeToClone.messages != null) {
      messages = ObservableList.of(storeToClone.messages);
    } else {
      messages = ObservableList.of([]);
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
  String description;

  @observable
  DateTime finishDate;

  @observable
  DateTime startDate;

  @observable
  String title;

  // Relations

  @observable
  var confirmationRequests = ObservableList<ConfirmationRequestStore>();

  @observable
  var futureRequests = ObservableList<ConfirmationRequestStore>();

  @observable
  MessageStore message;

  @observable
  var messages = ObservableList<MessageStore>();

  // Attributes
  @action
  void setDescription(String description) {
    this.description = description;
  }

  @action
  void setFinishDate(DateTime finishDate) {
    this.finishDate = finishDate;
  }

  @action
  void setStartDate(DateTime startDate) {
    this.startDate = startDate;
  }

  @action
  void setTitle(String title) {
    this.title = title;
  }

  // Relations
  @action
  void setConfirmationRequests(List<ConfirmationRequestStore> confirmationRequests) {
    this.confirmationRequests.clear();
    this.confirmationRequests.addAll(confirmationRequests);
  }

  @action
  void setFutureRequests(List<ConfirmationRequestStore> futureRequests) {
    this.futureRequests.clear();
    this.futureRequests.addAll(futureRequests);
  }

  @action
  void setMessage(MessageStore message) {
    this.message = message;
  }

  @action
  void setMessages(List<MessageStore> messages) {
    this.messages.clear();
    this.messages.addAll(messages);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _CampaignStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(CampaignStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    description = storeToClone.description;
    finishDate = storeToClone.finishDate;
    startDate = storeToClone.startDate;
    title = storeToClone.title;

    // Relations
    if (storeToClone.confirmationRequests != null) {
      confirmationRequests = ObservableList.of(storeToClone.confirmationRequests);
    } else {
      confirmationRequests = ObservableList.of([]);
    }
    if (storeToClone.futureRequests != null) {
      futureRequests = ObservableList.of(storeToClone.futureRequests);
    } else {
      futureRequests = ObservableList.of([]);
    }
    if (storeToClone.message != null) {
      message = MessageStore.clone(storeToClone.message);
    } else {
      message = null;
    }
    if (storeToClone.messages != null) {
      messages = ObservableList.of(storeToClone.messages);
    } else {
      messages = ObservableList.of([]);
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
