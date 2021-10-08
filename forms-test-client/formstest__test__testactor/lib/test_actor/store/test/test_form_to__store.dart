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
  Set<String> changedFields = Set();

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
    if (storeToClone.multipleOtherAssocTO != null) {
      multipleOtherAssocTO = ObservableList.of(storeToClone.multipleOtherAssocTO);
    } else {
      multipleOtherAssocTO = ObservableList.of([]);
    }
    if (storeToClone.multipleOthers != null) {
      multipleOthers = ObservableList.of(storeToClone.multipleOthers);
    } else {
      multipleOthers = ObservableList.of([]);
    }
    if (storeToClone.oneOther != null) {
      oneOther = TestOtherTOStore.clone(storeToClone.oneOther);
    } else {
      oneOther = null;
    }
    if (storeToClone.oneOtherAssocTO != null) {
      oneOtherAssocTO = TestOtherAssocTOStore.clone(storeToClone.oneOtherAssocTO);
    } else {
      oneOtherAssocTO = null;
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

  @observable
  var multipleOtherAssocTO = ObservableList<TestOtherAssocTOStore>();

  @observable
  var multipleOthers = ObservableList<TestOtherTOStore>();

  @observable
  TestOtherTOStore oneOther;

  @observable
  TestOtherAssocTOStore oneOtherAssocTO;

  // Attributes
  @action
  void setBooleanAttribute(bool booleanAttribute) {
    this.booleanAttribute = booleanAttribute;
    changedFields.add('booleanAttribute');
  }

  @action
  void setDateAttribute(DateTime dateAttribute) {
    this.dateAttribute = dateAttribute;
    changedFields.add('dateAttribute');
  }

  @action
  void setIntegerAttribute(int integerAttribute) {
    this.integerAttribute = integerAttribute;
    changedFields.add('integerAttribute');
  }

  @action
  void setIntegerEnabler(bool integerEnabler) {
    this.integerEnabler = integerEnabler;
    changedFields.add('integerEnabler');
  }

  @action
  void setStringAttribute(String stringAttribute) {
    this.stringAttribute = stringAttribute;
    changedFields.add('stringAttribute');
  }

  @action
  void setTestAttribute(String testAttribute) {
    this.testAttribute = testAttribute;
    changedFields.add('testAttribute');
  }

  @action
  void setTextAttribute(String textAttribute) {
    this.textAttribute = textAttribute;
    changedFields.add('textAttribute');
  }

  @action
  void setTimeStampEnabler(bool timeStampEnabler) {
    this.timeStampEnabler = timeStampEnabler;
    changedFields.add('timeStampEnabler');
  }

  @action
  void setTimestampAttribute(DateTime timestampAttribute) {
    this.timestampAttribute = timestampAttribute;
    changedFields.add('timestampAttribute');
  }

  // Relations
  @action
  void addAllMultipleOtherAssocTO(List<TestOtherAssocTOStore> multipleOtherAssocTO) {
    this.multipleOtherAssocTO.addAll(multipleOtherAssocTO);
  }

  @action
  void setMultipleOtherAssocTO(List<TestOtherAssocTOStore> multipleOtherAssocTO) {
    this.multipleOtherAssocTO.clear();
    this.multipleOtherAssocTO.addAll(multipleOtherAssocTO);
  }

  @action
  void removeMultipleOtherAssocTO(TestOtherAssocTOStore multipleOtherAssocTO) {
    this.multipleOtherAssocTO.remove(multipleOtherAssocTO);
  }

  @action
  void addAllMultipleOthers(List<TestOtherTOStore> multipleOthers) {
    this.multipleOthers.addAll(multipleOthers);
    changedFields.add('multipleOthers');
  }

  @action
  void setMultipleOthers(List<TestOtherTOStore> multipleOthers) {
    this.multipleOthers.clear();
    this.multipleOthers.addAll(multipleOthers);
    changedFields.add('multipleOthers');
  }

  @action
  void removeMultipleOthers(TestOtherTOStore multipleOthers) {
    this.multipleOthers.remove(multipleOthers);
    changedFields.add('multipleOthers');
  }

  @action
  void setOneOther(TestOtherTOStore oneOther) {
    this.oneOther = oneOther;
    changedFields.add('oneOther');
  }

  @action
  void setOneOtherAssocTO(TestOtherAssocTOStore oneOtherAssocTO) {
    this.oneOtherAssocTO = oneOtherAssocTO;
  }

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
  void initWithDefaults(TestTestFormTOStore storeToClone) {
    /// Clear history first, just in case. Set non-null props after, with triggers to changedFields to preserve defaults.
    changedFields.clear();

    /// Attributes
    if (storeToClone.booleanAttribute != null) {
      setBooleanAttribute(storeToClone.booleanAttribute);
    }
    if (storeToClone.dateAttribute != null) {
      setDateAttribute(storeToClone.dateAttribute);
    }
    if (storeToClone.integerAttribute != null) {
      setIntegerAttribute(storeToClone.integerAttribute);
    }
    if (storeToClone.integerEnabler != null) {
      setIntegerEnabler(storeToClone.integerEnabler);
    }
    if (storeToClone.stringAttribute != null) {
      setStringAttribute(storeToClone.stringAttribute);
    }
    if (storeToClone.testAttribute != null) {
      setTestAttribute(storeToClone.testAttribute);
    }
    if (storeToClone.textAttribute != null) {
      setTextAttribute(storeToClone.textAttribute);
    }
    if (storeToClone.timeStampEnabler != null) {
      setTimeStampEnabler(storeToClone.timeStampEnabler);
    }
    if (storeToClone.timestampAttribute != null) {
      setTimestampAttribute(storeToClone.timestampAttribute);
    }

    /// Relations
    if (storeToClone.multipleOtherAssocTO != null) {
      setMultipleOtherAssocTO(ObservableList.of(storeToClone.multipleOtherAssocTO));
    } else {
      setMultipleOtherAssocTO(ObservableList.of([]));

      /// Ensure List is initialized even if there is no source.
    }
    if (storeToClone.multipleOthers != null) {
      setMultipleOthers(ObservableList.of(storeToClone.multipleOthers));
    } else {
      setMultipleOthers(ObservableList.of([]));

      /// Ensure List is initialized even if there is no source.
    }
    if (storeToClone.oneOther != null) {
      setOneOther(TestOtherTOStore.clone(storeToClone.oneOther));
    }
    if (storeToClone.oneOtherAssocTO != null) {
      setOneOtherAssocTO(TestOtherAssocTOStore.clone(storeToClone.oneOtherAssocTO));
    }
  }

  @action
  void updateWith(TestTestFormTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    /// Attributes
    booleanAttribute = storeToClone.booleanAttribute;
    dateAttribute = storeToClone.dateAttribute;
    integerAttribute = storeToClone.integerAttribute;
    integerEnabler = storeToClone.integerEnabler;
    stringAttribute = storeToClone.stringAttribute;
    testAttribute = storeToClone.testAttribute;
    textAttribute = storeToClone.textAttribute;
    timeStampEnabler = storeToClone.timeStampEnabler;
    timestampAttribute = storeToClone.timestampAttribute;

    /// Relations
    if (storeToClone.multipleOtherAssocTO != null) {
      multipleOtherAssocTO = ObservableList.of(storeToClone.multipleOtherAssocTO);
    } else {
      multipleOtherAssocTO = ObservableList.of([]);
    }
    if (storeToClone.multipleOthers != null) {
      multipleOthers = ObservableList.of(storeToClone.multipleOthers);
    } else {
      multipleOthers = ObservableList.of([]);
    }
    if (storeToClone.oneOther != null) {
      oneOther = TestOtherTOStore.clone(storeToClone.oneOther);
    } else {
      oneOther = null;
    }
    if (storeToClone.oneOtherAssocTO != null) {
      oneOtherAssocTO = TestOtherAssocTOStore.clone(storeToClone.oneOtherAssocTO);
    } else {
      oneOtherAssocTO = null;
    }

    changedFields.clear();
  }
}
