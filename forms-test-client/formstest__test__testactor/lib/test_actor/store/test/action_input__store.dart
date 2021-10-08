//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: FormsTest::test::TestActor

part of testActor.store;

class TestActionInputStore extends _TestActionInputStore with _$TestActionInputStore {
  TestActionInputStore() : super();

  TestActionInputStore.clone(TestActionInputStore storeToClone) : super.clone(storeToClone);
}

abstract class _TestActionInputStore with Store {
  Set<String> changedFields = Set();

  _TestActionInputStore();

  _TestActionInputStore.clone(TestActionInputStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    a1 = storeToClone.a1;
    a2 = storeToClone.a2;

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
  String a1;

  @observable
  int a2;

  // Relations

  // Attributes
  @action
  void setA1(String a1) {
    this.a1 = a1;
    changedFields.add('a1');
  }

  @action
  void setA2(int a2) {
    this.a2 = a2;
    changedFields.add('a2');
  }

  // Relations

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TestActionInputStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void initWithDefaults(TestActionInputStore storeToClone) {
    /// Clear history first, just in case. Set non-null props after, with triggers to changedFields to preserve defaults.
    changedFields.clear();

    /// Attributes
    if (storeToClone.a1 != null) {
      setA1(storeToClone.a1);
    }
    if (storeToClone.a2 != null) {
      setA2(storeToClone.a2);
    }

    /// Relations
  }

  @action
  void updateWith(TestActionInputStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    /// Attributes
    a1 = storeToClone.a1;
    a2 = storeToClone.a2;

    /// Relations

    changedFields.clear();
  }
}
