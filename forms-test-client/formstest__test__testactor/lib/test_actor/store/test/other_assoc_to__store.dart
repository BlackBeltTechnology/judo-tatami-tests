//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: FormsTest::test::TestActor

part of testActor.store;

class TestOtherAssocTOStore extends _TestOtherAssocTOStore with _$TestOtherAssocTOStore {
  TestOtherAssocTOStore() : super();

  TestOtherAssocTOStore.clone(TestOtherAssocTOStore storeToClone) : super.clone(storeToClone);
}

abstract class _TestOtherAssocTOStore with Store {
  Set<String> changedFields = Set();

  _TestOtherAssocTOStore();

  _TestOtherAssocTOStore.clone(TestOtherAssocTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    attributeeeeee = storeToClone.attributeeeeee;
    integeeeeer = storeToClone.integeeeeer;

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
  String attributeeeeee;

  @observable
  int integeeeeer;

  // Relations

  // Attributes
  @action
  void setAttributeeeeee(String attributeeeeee) {
    this.attributeeeeee = attributeeeeee;
    changedFields.add('attributeeeeee');
  }

  @action
  void setIntegeeeeer(int integeeeeer) {
    this.integeeeeer = integeeeeer;
    changedFields.add('integeeeeer');
  }

  // Relations

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TestOtherAssocTOStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void initWithDefaults(TestOtherAssocTOStore storeToClone) {
    /// Clear history first, just in case. Set non-null props after, with triggers to changedFields to preserve defaults.
    changedFields.clear();

    /// Attributes
    if (storeToClone.attributeeeeee != null) {
      setAttributeeeeee(storeToClone.attributeeeeee);
    }
    if (storeToClone.integeeeeer != null) {
      setIntegeeeeer(storeToClone.integeeeeer);
    }

    /// Relations
  }

  @action
  void updateWith(TestOtherAssocTOStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    /// Attributes
    attributeeeeee = storeToClone.attributeeeeee;
    integeeeeer = storeToClone.integeeeeer;

    /// Relations

    changedFields.clear();
  }
}
