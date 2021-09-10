//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestTransientFields::Actor

part of actor.store;

class ConfirmationRequestStore extends _ConfirmationRequestStore with _$ConfirmationRequestStore {
  ConfirmationRequestStore() : super();

  ConfirmationRequestStore.clone(ConfirmationRequestStore storeToClone) : super.clone(storeToClone);
}

abstract class _ConfirmationRequestStore with Store {
  _ConfirmationRequestStore();

  _ConfirmationRequestStore.clone(ConfirmationRequestStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    comment = storeToClone.comment;
    effectiveDate = storeToClone.effectiveDate;

    // Relations
    if (storeToClone.funding != null) {
      funding = FundingStore.clone(storeToClone.funding);
    } else {
      funding = null;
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
  String comment;

  @observable
  DateTime effectiveDate;

  // Relations

  @observable
  FundingStore funding;

  @observable
  ManagerStore manager;

  // Attributes
  @action
  void setComment(String comment) {
    this.comment = comment;
  }

  @action
  void setEffectiveDate(DateTime effectiveDate) {
    this.effectiveDate = effectiveDate;
  }

  // Relations
  @action
  void setFunding(FundingStore funding) {
    this.funding = funding;
  }

  @action
  void setManager(ManagerStore manager) {
    this.manager = manager;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ConfirmationRequestStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(ConfirmationRequestStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    comment = storeToClone.comment;
    effectiveDate = storeToClone.effectiveDate;

    // Relations
    if (storeToClone.funding != null) {
      funding = FundingStore.clone(storeToClone.funding);
    } else {
      funding = null;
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
