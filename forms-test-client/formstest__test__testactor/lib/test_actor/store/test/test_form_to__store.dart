//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: FormsTest::test::TestActor

part of testActor.store;

class TestTestFormTOStore extends _TestTestFormTOStore with _$TestTestFormTOStore {
  TestTestFormTOStore() : super();

  TestTestFormTOStore.clone(TestTestFormTOStore storeToClone) : super.clone(storeToClone);
}

abstract class _TestTestFormTOStore with Store {
  _TestTestFormTOStore();

  _TestTestFormTOStore.clone(TestTestFormTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    booleanAttribute = storeToClone.booleanAttribute;
    dateAttribute = storeToClone.dateAttribute;
    integerAttribute = storeToClone.integerAttribute;
    integerEnabler = storeToClone.integerEnabler;
    stringAttribute = storeToClone.stringAttribute;
    testAttribute = storeToClone.testAttribute;
    textAttribute = storeToClone.textAttribute;
    timeStampEnabler = storeToClone.timeStampEnabler;
    timestampAttribute = storeToClone.timestampAttribute;

    // Relations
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
  bool booleanAttribute = false;

  @observable
  DateTime dateAttribute;

  @observable
  int integerAttribute;

  @observable
  bool integerEnabler = false;

  @observable
  String stringAttribute;

  @observable
  String testAttribute;

  @observable
  String textAttribute;

  @observable
  bool timeStampEnabler = false;

  @observable
  DateTime timestampAttribute;

  // Relations

  // Attributes
  @action
  void setBooleanAttribute(bool booleanAttribute) {
    this.booleanAttribute = booleanAttribute;
  }

  @action
  void setDateAttribute(DateTime dateAttribute) {
    this.dateAttribute = dateAttribute;
  }

  @action
  void setIntegerAttribute(int integerAttribute) {
    this.integerAttribute = integerAttribute;
  }

  @action
  void setIntegerEnabler(bool integerEnabler) {
    this.integerEnabler = integerEnabler;
  }

  @action
  void setStringAttribute(String stringAttribute) {
    this.stringAttribute = stringAttribute;
  }

  @action
  void setTestAttribute(String testAttribute) {
    this.testAttribute = testAttribute;
  }

  @action
  void setTextAttribute(String textAttribute) {
    this.textAttribute = textAttribute;
  }

  @action
  void setTimeStampEnabler(bool timeStampEnabler) {
    this.timeStampEnabler = timeStampEnabler;
  }

  @action
  void setTimestampAttribute(DateTime timestampAttribute) {
    this.timestampAttribute = timestampAttribute;
  }

  // Relations

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TestTestFormTOStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void updateWith(TestTestFormTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    booleanAttribute = storeToClone.booleanAttribute;
    dateAttribute = storeToClone.dateAttribute;
    integerAttribute = storeToClone.integerAttribute;
    integerEnabler = storeToClone.integerEnabler;
    stringAttribute = storeToClone.stringAttribute;
    testAttribute = storeToClone.testAttribute;
    textAttribute = storeToClone.textAttribute;
    timeStampEnabler = storeToClone.timeStampEnabler;
    timestampAttribute = storeToClone.timestampAttribute;

    // Relations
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
