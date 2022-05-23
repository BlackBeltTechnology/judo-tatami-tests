//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {
  // MAPPERS FOR MappedQueryContainer
  static MappedQueryContainerStore createMappedQueryContainerStoreFromParameterizedQueryTestMappedQueryContainer(dynamic mappedQueryContainer) {
    if (mappedQueryContainer == null) {
      return null;
    }
    var store = MappedQueryContainerStore();
    mapParameterizedQueryTestMappedQueryContainerToMappedQueryContainerStore(mappedQueryContainer, store);
    return store;
  }

  static void mapParameterizedQueryTestMappedQueryContainerToMappedQueryContainerStore(dynamic mappedQueryContainer, MappedQueryContainerStore store) {
    // Identifier
    store.internal__identifier = mappedQueryContainer['__identifier'];
    store.internal__signedIdentifier = mappedQueryContainer['__signedIdentifier'];
    store.internal__referenceIdentifier = mappedQueryContainer['__referenceId'];
    store.internal__entityType = mappedQueryContainer['__entityType'];
    store.internal__updatable = mappedQueryContainer['__updateable'];
    store.internal__deletable = mappedQueryContainer['__deleteable'];

    if (mappedQueryContainer != null && mappedQueryContainer.isEmpty) {
      store.internal__isOriginEmpty = true;
    }

    // Attributes
    store.attribute = mappedQueryContainer['attribute'];
    // Relations
  }

  static dynamic createParameterizedQueryTestMappedQueryContainerFromMappedQueryContainerStore(MappedQueryContainerStore store) {
    if (store == null) {
      return null;
    }
    var mappedQueryContainer = {};
    mapMappedQueryContainerStoreToParameterizedQueryTestMappedQueryContainer(store, mappedQueryContainer);
    return mappedQueryContainer;
  }

  static void mapMappedQueryContainerStoreToParameterizedQueryTestMappedQueryContainer(MappedQueryContainerStore store, dynamic mappedQueryContainer) {
    mappedQueryContainer['__identifier'] = store.internal__identifier;
    mappedQueryContainer['__signedIdentifier'] = store.internal__signedIdentifier;
    mappedQueryContainer['__entityType'] = store.internal__entityType;
    mappedQueryContainer['__referenceId'] = store.internal__referenceIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attribute')) {
      mappedQueryContainer['attribute'] = store.attribute;
    }

    /// Relations
  }

  // For rangeable handling

  static dynamic createParameterizedQueryTestOptionalTransferobjecttypesMappedQueryContainer(MappedQueryContainerStore store, {keepAllFields = false}) {
    if (store == null) {
      return null;
    }
    var optionalMappedQueryContainer = {};
    optionalMappedQueryContainer['__identifier'] = store.internal__identifier;
    optionalMappedQueryContainer['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalMappedQueryContainer['__entityType'] = store.internal__entityType;
    optionalMappedQueryContainer['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (keepAllFields || store.changedFields.contains(r'attribute')) {
      optionalMappedQueryContainer['attribute'] = store.attribute;
    }

    // Relations
    return optionalMappedQueryContainer;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR QueryContainer
  static QueryContainerStore createQueryContainerStoreFromParameterizedQueryTestQueryContainer(dynamic queryContainer) {
    if (queryContainer == null) {
      return null;
    }
    var store = QueryContainerStore();
    mapParameterizedQueryTestQueryContainerToQueryContainerStore(queryContainer, store);
    return store;
  }

  static void mapParameterizedQueryTestQueryContainerToQueryContainerStore(dynamic queryContainer, QueryContainerStore store) {
    // Identifier
    store.internal__identifier = queryContainer['__identifier'];
    store.internal__signedIdentifier = queryContainer['__signedIdentifier'];
    store.internal__referenceIdentifier = queryContainer['__referenceId'];
    store.internal__entityType = queryContainer['__entityType'];
    store.internal__updatable = queryContainer['__updateable'];
    store.internal__deletable = queryContainer['__deleteable'];

    if (queryContainer != null && queryContainer.isEmpty) {
      store.internal__isOriginEmpty = true;
    }

    // Attributes
    store.attribute = queryContainer['attribute'];
    // Relations
  }

  static dynamic createParameterizedQueryTestQueryContainerFromQueryContainerStore(QueryContainerStore store) {
    if (store == null) {
      return null;
    }
    var queryContainer = {};
    mapQueryContainerStoreToParameterizedQueryTestQueryContainer(store, queryContainer);
    return queryContainer;
  }

  static void mapQueryContainerStoreToParameterizedQueryTestQueryContainer(QueryContainerStore store, dynamic queryContainer) {
    queryContainer['__identifier'] = store.internal__identifier;
    queryContainer['__signedIdentifier'] = store.internal__signedIdentifier;
    queryContainer['__entityType'] = store.internal__entityType;
    queryContainer['__referenceId'] = store.internal__referenceIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attribute')) {
      queryContainer['attribute'] = store.attribute;
    }

    /// Relations
  }

  // For rangeable handling

  static dynamic createParameterizedQueryTestOptionalTransferobjecttypesQueryContainer(QueryContainerStore store, {keepAllFields = false}) {
    if (store == null) {
      return null;
    }
    var optionalQueryContainer = {};
    optionalQueryContainer['__identifier'] = store.internal__identifier;
    optionalQueryContainer['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalQueryContainer['__entityType'] = store.internal__entityType;
    optionalQueryContainer['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (keepAllFields || store.changedFields.contains(r'attribute')) {
      optionalQueryContainer['attribute'] = store.attribute;
    }

    // Relations
    return optionalQueryContainer;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR QueryResult
  static QueryResultStore createQueryResultStoreFromParameterizedQueryTestQueryResult(dynamic queryResult) {
    if (queryResult == null) {
      return null;
    }
    var store = QueryResultStore();
    mapParameterizedQueryTestQueryResultToQueryResultStore(queryResult, store);
    return store;
  }

  static void mapParameterizedQueryTestQueryResultToQueryResultStore(dynamic queryResult, QueryResultStore store) {
    // Identifier
    if (queryResult != null && queryResult.isEmpty) {
      store.internal__isOriginEmpty = true;
    }

    // Attributes
    store.attribute = queryResult['attribute'];
    store.mappedAttribute = queryResult['mappedAttribute'];
    store.staticAttribute = queryResult['staticAttribute'];
    // Relations
    if (queryResult['mappedQueryContainers'] != null) {
      store.mappedQueryContainers.addAll(queryResult['mappedQueryContainers'].map<MappedQueryContainerStore>((mappedQueryContainer) {
        var store = MappedQueryContainerStore();
        mapParameterizedQueryTestMappedQueryContainerToMappedQueryContainerStore(mappedQueryContainer, store);
        return store;
      }).toList());
    }
    if (queryResult['queryContainers'] != null) {
      store.queryContainers.addAll(queryResult['queryContainers'].map<QueryContainerStore>((queryContainer) {
        var store = QueryContainerStore();
        mapParameterizedQueryTestQueryContainerToQueryContainerStore(queryContainer, store);
        return store;
      }).toList());
    }
    if (queryResult['staticQueryContainers'] != null) {
      store.staticQueryContainers.addAll(queryResult['staticQueryContainers'].map<QueryContainerStore>((queryContainer) {
        var store = QueryContainerStore();
        mapParameterizedQueryTestQueryContainerToQueryContainerStore(queryContainer, store);
        return store;
      }).toList());
    }
  }

  static dynamic createParameterizedQueryTestQueryResultFromQueryResultStore(QueryResultStore store) {
    if (store == null) {
      return null;
    }
    var queryResult = {};
    mapQueryResultStoreToParameterizedQueryTestQueryResult(store, queryResult);
    return queryResult;
  }

  static void mapQueryResultStoreToParameterizedQueryTestQueryResult(QueryResultStore store, dynamic queryResult) {
    /// Attributes
    if (store.changedFields.contains(r'attribute')) {
      queryResult['attribute'] = store.attribute;
    }
    if (store.changedFields.contains(r'mappedAttribute')) {
      queryResult['mappedAttribute'] = store.mappedAttribute;
    }
    if (store.changedFields.contains(r'staticAttribute')) {
      queryResult['staticAttribute'] = store.staticAttribute;
    }

    /// Relations
    if (store.changedFields.contains(r'mappedQueryContainers')) {
      queryResult['mappedQueryContainers'] =
          store.mappedQueryContainers.map<dynamic>(createParameterizedQueryTestMappedQueryContainerFromMappedQueryContainerStore).toList();
    }
    if (store.changedFields.contains(r'queryContainers')) {
      queryResult['queryContainers'] = store.queryContainers.map<dynamic>(createParameterizedQueryTestQueryContainerFromQueryContainerStore).toList();
    }
    if (store.changedFields.contains(r'staticQueryContainers')) {
      queryResult['staticQueryContainers'] =
          store.staticQueryContainers.map<dynamic>(createParameterizedQueryTestQueryContainerFromQueryContainerStore).toList();
    }
  }

  // For rangeable handling

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Tester
  static TesterStore createTesterStoreFromParameterizedQueryTestTester(dynamic tester) {
    if (tester == null) {
      return null;
    }
    var store = TesterStore();
    mapParameterizedQueryTestTesterToTesterStore(tester, store);
    return store;
  }

  static void mapParameterizedQueryTestTesterToTesterStore(dynamic tester, TesterStore store) {
    // Identifier
    store.internal__identifier = tester['__identifier'];
    store.internal__signedIdentifier = tester['__signedIdentifier'];
    store.internal__referenceIdentifier = tester['__referenceId'];
    store.internal__entityType = tester['__entityType'];
    store.internal__updatable = tester['__updateable'];
    store.internal__deletable = tester['__deleteable'];

    if (tester != null && tester.isEmpty) {
      store.internal__isOriginEmpty = true;
    }

    // Attributes
    store.attribute = tester['attribute'];
    // Relations
  }

  static dynamic createParameterizedQueryTestTesterFromTesterStore(TesterStore store) {
    if (store == null) {
      return null;
    }
    var tester = {};
    mapTesterStoreToParameterizedQueryTestTester(store, tester);
    return tester;
  }

  static void mapTesterStoreToParameterizedQueryTestTester(TesterStore store, dynamic tester) {
    tester['__identifier'] = store.internal__identifier;
    tester['__signedIdentifier'] = store.internal__signedIdentifier;
    tester['__entityType'] = store.internal__entityType;
    tester['__referenceId'] = store.internal__referenceIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attribute')) {
      tester['attribute'] = store.attribute;
    }

    /// Relations
  }

  static dynamic createParameterizedQueryTestTesterForCreateAndUpdateFromTesterStore(TesterStore store) {
    var tester = {};
    mapTesterStoreToParameterizedQueryTestTesterForCreateAndUpdate(store, tester);
    return tester;
  }

  static void mapTesterStoreToParameterizedQueryTestTesterForCreateAndUpdate(TesterStore store, dynamic tester) {
    // Identifier
    tester['__referenceId'] = store.internal__referenceIdentifier;
    tester['__signedIdentifier'] = store.internal__signedIdentifier;
    tester['__entityType'] = store.internal__entityType;

    // Attributes
    if (store.changedFields.contains(r'attribute')) {
      tester['attribute'] = store.attribute;
    }
    // Relations
  }

  // For rangeable handling

  static dynamic createParameterizedQueryTestOptionalTransferobjecttypesTester(TesterStore store, {keepAllFields = false}) {
    if (store == null) {
      return null;
    }
    var optionalTester = {};
    optionalTester['__identifier'] = store.internal__identifier;
    optionalTester['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalTester['__entityType'] = store.internal__entityType;
    optionalTester['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (keepAllFields || store.changedFields.contains(r'attribute')) {
      optionalTester['attribute'] = store.attribute;
    }

    // Relations
    return optionalTester;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Upload
  static String getDownloadTokenFromUploadResponse(dynamic response) {
    JudoUploadData uploadData = JudoUploadData.fromJson(response);
    if (uploadData == null) {
      return null;
    }
    if (uploadData.files != null && uploadData.files.isNotEmpty) {
      return uploadData.files[0].token;
    } else {
      return null;
    }
  }

// Download
  static JudoDownloadFile getDownloadedFileFromDownloadResponse(http.Response response) {
    final contentType = response.headers['content-type'];
    final extension = extensionFromMime(contentType);
    final contentDisposition = response.headers['content-disposition'];
    String filename = 'download';
    if (contentDisposition != null) {
      final disposition = HeaderValue.parse(contentDisposition, preserveBackslash: true);
      final String headerFilename = disposition.parameters['filename'];
      if (headerFilename != null) {
        filename = headerFilename;
      } else {
        filename = filename + '.' + extension;
      }
    } else {
      filename = filename + '.' + extension;
    }

    final blob = Blob([response.bodyBytes]);
    return JudoDownloadFile(blob, filename);
  }
}
