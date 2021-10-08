//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: FormsTest::test::TestActor

part of testActor.store;

class TestOtherTOStore extends _TestOtherTOStore with _$TestOtherTOStore {
  TestOtherTOStore() : super();

  TestOtherTOStore.clone(TestOtherTOStore storeToClone) : super.clone(storeToClone);
}

abstract class _TestOtherTOStore with Store {
  Set<String> changedFields = Set();

  _TestOtherTOStore();

  _TestOtherTOStore.clone(TestOtherTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    attr1 = storeToClone.attr1;
    attr2 = storeToClone.attr2;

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
  String attr1;

  @observable
  int attr2;

  // Relations

  // Attributes
  @action
  void setAttr1(String attr1) {
    this.attr1 = attr1;
    changedFields.add('attr1');
  }

  @action
  void setAttr2(int attr2) {
    this.attr2 = attr2;
    changedFields.add('attr2');
  }

  // Relations

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TestOtherTOStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void initWithDefaults(TestOtherTOStore storeToClone) {
    /// Clear history first, just in case. Set non-null props after, with triggers to changedFields to preserve defaults.
    changedFields.clear();

    /// Attributes
    if (storeToClone.attr1 != null) {
      setAttr1(storeToClone.attr1);
    }
    if (storeToClone.attr2 != null) {
      setAttr2(storeToClone.attr2);
    }

    /// Relations
  }

  @action
  void updateWith(TestOtherTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    /// Attributes
    attr1 = storeToClone.attr1;
    attr2 = storeToClone.attr2;

    /// Relations

    changedFields.clear();
  }
}
