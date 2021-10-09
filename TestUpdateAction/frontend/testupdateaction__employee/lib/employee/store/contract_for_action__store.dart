//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.store;

class ContractForActionStore extends _ContractForActionStore
    with _$ContractForActionStore {

    ContractForActionStore() : super();

    ContractForActionStore.clone(ContractForActionStore storeToClone) : super.clone(storeToClone);

}

abstract class _ContractForActionStore with Store {
  _ContractForActionStore();

  _ContractForActionStore.clone(ContractForActionStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    topic = storeToClone.topic;

    // Relations
    if (storeToClone.contractAggregation != null) {
      contractAggregation = ContractInfoStore.clone(storeToClone.contractAggregation);
    } else {
      contractAggregation = null;
    }
    if (storeToClone.contractReference != null) {
      contractReference = ContractInfoStore.clone(storeToClone.contractReference);
    } else {
      contractReference = null;
    }
    if (storeToClone.contracts2 != null) {
      contracts2 = ObservableList.of(storeToClone.contracts2);
    } else {
      contracts2 = ObservableList.of([]);
    }
    if (storeToClone.partners != null) {
      partners = ObservableList.of(storeToClone.partners);
    } else {
      partners = ObservableList.of([]);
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
  String topic;

  // Relations

  @observable
  ContractInfoStore contractAggregation;

  @observable
  ContractInfoStore contractReference;

  @observable
  var contracts2 = ObservableList<ContractInfoStore>();

  @observable
  var partners = ObservableList<PartnerInfoStore>();


  // Attributes
  @action
  void setTopic(String topic) {
    this.topic = topic;
  }

  // Relations
  @action
  void setContractAggregation(ContractInfoStore contractAggregation) {
    this.contractAggregation = contractAggregation;
  }

  @action
  void setContractReference(ContractInfoStore contractReference) {
    this.contractReference = contractReference;
  }

  @action
  void setContracts2(List<ContractInfoStore> contracts2) {
    this.contracts2.clear();
    this.contracts2.addAll(contracts2);
  }

  @action
  void setPartners(List<PartnerInfoStore> partners) {
    this.partners.clear();
    this.partners.addAll(partners);
  }



  @override
  bool operator ==(Object other) =>
    identical(this, other) ||
    other is _ContractForActionStore &&
        runtimeType == other.runtimeType &&
        (
          (
            internal__signedIdentifier == other.internal__signedIdentifier &&
            internal__signedIdentifier != null &&
            other.internal__signedIdentifier != null
          ) || (
            internal__identifier == other.internal__identifier &&
            internal__identifier != null &&
            other.internal__identifier != null
          ) || (
            internal__referenceIdentifier == other.internal__referenceIdentifier &&
            internal__referenceIdentifier != null &&
            other.internal__referenceIdentifier != null
          )
        );

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(ContractForActionStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

      topic = storeToClone.topic;

    // Relations
    if (storeToClone.contractAggregation != null) {
      contractAggregation = ContractInfoStore.clone(storeToClone.contractAggregation);
    } else {
      contractAggregation = null;
    }
    if (storeToClone.contractReference != null) {
      contractReference = ContractInfoStore.clone(storeToClone.contractReference);
    } else {
      contractReference = null;
    }
    if (storeToClone.contracts2 != null) {
      contracts2 = ObservableList.of(storeToClone.contracts2);
    } else {
      contracts2 = ObservableList.of([]);
    }
    if (storeToClone.partners != null) {
      partners = ObservableList.of(storeToClone.partners);
    } else {
      partners = ObservableList.of([]);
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
