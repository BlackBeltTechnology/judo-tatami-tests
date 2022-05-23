//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.store;

class MappedQueryContainerStore extends _MappedQueryContainerStore with _$MappedQueryContainerStore {
  MappedQueryContainerStore() : super();

  MappedQueryContainerStore.clone(MappedQueryContainerStore storeToClone) : super.clone(storeToClone);
}

abstract class _MappedQueryContainerStore with Store {
  Set<String> changedFields = Set();
  bool internal__isOriginEmpty;

  _MappedQueryContainerStore();

  _MappedQueryContainerStore.clone(MappedQueryContainerStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__entityType = storeToClone.internal__entityType;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    attribute = storeToClone.attribute;

    // Relations
  }

  // ignore: non_constant_identifier_names
  String internal__identifier;

  // ignore: non_constant_identifier_names
  String internal__entityType;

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
  String attribute;

  // Relations

  // Attributes
  @action
  void setAttribute(String attribute) {
    this.attribute = attribute;
    changedFields.add('attribute');
  }

  // Relations

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _MappedQueryContainerStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void initWithDefaults(MappedQueryContainerStore storeToClone) {
    /// Attributes
    if (storeToClone.attribute != null) {
      setAttribute(storeToClone.attribute);
    }

    /// Relations
  }

  @action
  void updateWith(MappedQueryContainerStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__entityType = storeToClone.internal__entityType;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    /// Attributes
    attribute = storeToClone.attribute;

    /// Relations

    changedFields.clear();
  }
}
