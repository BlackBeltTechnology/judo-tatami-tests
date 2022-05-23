//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #storeClassPath(#self.owner.actor,#self)
// Overwrite: true
// Template name: flutter/lib/store/model_store.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.store;

class QueryResultStore extends _QueryResultStore with _$QueryResultStore {
  QueryResultStore() : super();

  QueryResultStore.clone(QueryResultStore storeToClone) : super.clone(storeToClone);
}

abstract class _QueryResultStore with Store {
  Set<String> changedFields = Set();
  bool internal__isOriginEmpty;

  _QueryResultStore();

  _QueryResultStore.clone(QueryResultStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__entityType = storeToClone.internal__entityType;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    //Attributes
    attribute = storeToClone.attribute;
    mappedAttribute = storeToClone.mappedAttribute;
    staticAttribute = storeToClone.staticAttribute;

    // Relations
    if (storeToClone.mappedQueryContainers != null) {
      mappedQueryContainers = ObservableList.of(storeToClone.mappedQueryContainers);
    } else {
      mappedQueryContainers = ObservableList.of([]);
    }
    if (storeToClone.queryContainers != null) {
      queryContainers = ObservableList.of(storeToClone.queryContainers);
    } else {
      queryContainers = ObservableList.of([]);
    }
    if (storeToClone.staticQueryContainers != null) {
      staticQueryContainers = ObservableList.of(storeToClone.staticQueryContainers);
    } else {
      staticQueryContainers = ObservableList.of([]);
    }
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
  @observable
  String mappedAttribute;
  @observable
  String staticAttribute;

  // Relations

  @observable
  var mappedQueryContainers = ObservableList<MappedQueryContainerStore>();

  @observable
  var queryContainers = ObservableList<QueryContainerStore>();

  @observable
  var staticQueryContainers = ObservableList<QueryContainerStore>();

  // Attributes
  @action
  void setAttribute(String attribute) {
    this.attribute = attribute;
    changedFields.add('attribute');
  }

  @action
  void setMappedAttribute(String mappedAttribute) {
    this.mappedAttribute = mappedAttribute;
    changedFields.add('mappedAttribute');
  }

  @action
  void setStaticAttribute(String staticAttribute) {
    this.staticAttribute = staticAttribute;
    changedFields.add('staticAttribute');
  }

  // Relations
  @action
  void addAllMappedQueryContainers(List<MappedQueryContainerStore> mappedQueryContainers) {
    this.mappedQueryContainers.addAll(mappedQueryContainers);
    changedFields.add('mappedQueryContainers');
  }

  @action
  void setMappedQueryContainers(List<MappedQueryContainerStore> mappedQueryContainers) {
    this.mappedQueryContainers.clear();
    this.mappedQueryContainers.addAll(mappedQueryContainers);
    changedFields.add('mappedQueryContainers');
  }

  @action
  void removeMappedQueryContainers(MappedQueryContainerStore mappedQueryContainers) {
    this.mappedQueryContainers.remove(mappedQueryContainers);
    changedFields.add('mappedQueryContainers');
  }

  @action
  void addAllQueryContainers(List<QueryContainerStore> queryContainers) {
    this.queryContainers.addAll(queryContainers);
    changedFields.add('queryContainers');
  }

  @action
  void setQueryContainers(List<QueryContainerStore> queryContainers) {
    this.queryContainers.clear();
    this.queryContainers.addAll(queryContainers);
    changedFields.add('queryContainers');
  }

  @action
  void removeQueryContainers(QueryContainerStore queryContainers) {
    this.queryContainers.remove(queryContainers);
    changedFields.add('queryContainers');
  }

  @action
  void addAllStaticQueryContainers(List<QueryContainerStore> staticQueryContainers) {
    this.staticQueryContainers.addAll(staticQueryContainers);
    changedFields.add('staticQueryContainers');
  }

  @action
  void setStaticQueryContainers(List<QueryContainerStore> staticQueryContainers) {
    this.staticQueryContainers.clear();
    this.staticQueryContainers.addAll(staticQueryContainers);
    changedFields.add('staticQueryContainers');
  }

  @action
  void removeStaticQueryContainers(QueryContainerStore staticQueryContainers) {
    this.staticQueryContainers.remove(staticQueryContainers);
    changedFields.add('staticQueryContainers');
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _QueryResultStore &&
          runtimeType == other.runtimeType &&
          ((internal__signedIdentifier == other.internal__signedIdentifier && internal__signedIdentifier != null && other.internal__signedIdentifier != null) ||
              (internal__identifier == other.internal__identifier && internal__identifier != null && other.internal__identifier != null) ||
              (internal__referenceIdentifier == other.internal__referenceIdentifier &&
                  internal__referenceIdentifier != null &&
                  other.internal__referenceIdentifier != null));

  @override
  int get hashCode => hash3(internal__signedIdentifier, internal__identifier, internal__referenceIdentifier);

  @action
  void initWithDefaults(QueryResultStore storeToClone) {
    /// Attributes
    if (storeToClone.attribute != null) {
      setAttribute(storeToClone.attribute);
    }
    if (storeToClone.mappedAttribute != null) {
      setMappedAttribute(storeToClone.mappedAttribute);
    }
    if (storeToClone.staticAttribute != null) {
      setStaticAttribute(storeToClone.staticAttribute);
    }

    /// Relations
    if (storeToClone.mappedQueryContainers != null) {
      setMappedQueryContainers(ObservableList.of(storeToClone.mappedQueryContainers));
    } else {
      setMappedQueryContainers(ObservableList.of([]));

      /// Ensure List is initialized even if there is no source.
    }
    if (storeToClone.queryContainers != null) {
      setQueryContainers(ObservableList.of(storeToClone.queryContainers));
    } else {
      setQueryContainers(ObservableList.of([]));

      /// Ensure List is initialized even if there is no source.
    }
    if (storeToClone.staticQueryContainers != null) {
      setStaticQueryContainers(ObservableList.of(storeToClone.staticQueryContainers));
    } else {
      setStaticQueryContainers(ObservableList.of([]));

      /// Ensure List is initialized even if there is no source.
    }
  }

  @action
  void updateWith(QueryResultStore storeToClone) {
    internal__identifier = storeToClone.internal__identifier;
    internal__signedIdentifier = storeToClone.internal__signedIdentifier;
    internal__entityType = storeToClone.internal__entityType;
    internal__referenceIdentifier = storeToClone.internal__referenceIdentifier;
    internal__updatable = storeToClone.internal__updatable ?? true;
    internal__deletable = storeToClone.internal__deletable ?? true;

    /// Attributes
    attribute = storeToClone.attribute;
    mappedAttribute = storeToClone.mappedAttribute;
    staticAttribute = storeToClone.staticAttribute;

    /// Relations
    if (storeToClone.mappedQueryContainers != null) {
      mappedQueryContainers = ObservableList.of(storeToClone.mappedQueryContainers);
    } else {
      mappedQueryContainers = ObservableList.of([]);
    }
    if (storeToClone.queryContainers != null) {
      queryContainers = ObservableList.of(storeToClone.queryContainers);
    } else {
      queryContainers = ObservableList.of([]);
    }
    if (storeToClone.staticQueryContainers != null) {
      staticQueryContainers = ObservableList.of(storeToClone.staticQueryContainers);
    } else {
      staticQueryContainers = ObservableList.of([]);
    }

    changedFields.clear();
  }
}
