//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: FormsTest::test::TestActor

part of testActor.repository;

class TestTestActorRepositoryStoreMapper {
  // MAPPERS FOR TestFormTO
  static TestTestFormTOStore createTestTestFormTOStoreFromFormsTestTestTestFormTO(dynamic testFormTO) {
    if (testFormTO == null) {
      return null;
    }
    var store = TestTestFormTOStore();
    mapFormsTestTestTestFormTOToTestTestFormTOStore(testFormTO, store);
    return store;
  }

  static void mapFormsTestTestTestFormTOToTestTestFormTOStore(dynamic testFormTO, TestTestFormTOStore store) {
    // Identifier
    store.internal__identifier = testFormTO['__identifier'];
    store.internal__signedIdentifier = testFormTO['__signedIdentifier'];
    store.internal__referenceIdentifier = testFormTO['__referenceId'];
    store.internal__updatable = testFormTO['__updateable'];
    store.internal__deletable = testFormTO['__deleteable'];

    // Attributes
    store.booleanAttribute = testFormTO['booleanAttribute'];
    store.dateAttribute = testFormTO['dateAttribute'] != null ? DateTime.tryParse(testFormTO['dateAttribute']) : null;
    store.integerAttribute = testFormTO['integerAttribute'];
    store.integerEnabler = testFormTO['integerEnabler'];
    store.stringAttribute = testFormTO['stringAttribute'];
    store.testAttribute = testFormTO['testAttribute'];
    store.textAttribute = testFormTO['textAttribute'];
    store.timeStampEnabler = testFormTO['timeStampEnabler'];
    store.timestampAttribute = testFormTO['timestampAttribute'] != null ? DateTime.tryParse(testFormTO['timestampAttribute']) : null;
    // Relations
  }

  static dynamic createFormsTestTestTestFormTOFromTestTestFormTOStore(TestTestFormTOStore store) {
    if (store == null) {
      return null;
    }
    var testFormTO = {};
    mapTestTestFormTOStoreToFormsTestTestTestFormTO(store, testFormTO);
    return testFormTO;
  }

  static void mapTestTestFormTOStoreToFormsTestTestTestFormTO(TestTestFormTOStore store, dynamic testFormTO) {
    testFormTO['__identifier'] = store.internal__identifier;
    testFormTO['__signedIdentifier'] = store.internal__signedIdentifier;
    testFormTO['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    testFormTO['booleanAttribute'] = store.booleanAttribute;
    if (store.dateAttribute != null) {
      testFormTO['dateAttribute'] = store.dateAttribute.toIso8601String().substring(0, 10);
    }
    testFormTO['integerAttribute'] = store.integerAttribute;
    testFormTO['integerEnabler'] = store.integerEnabler;
    testFormTO['stringAttribute'] = store.stringAttribute;
    testFormTO['testAttribute'] = store.testAttribute;
    testFormTO['textAttribute'] = store.textAttribute;
    testFormTO['timeStampEnabler'] = store.timeStampEnabler;
    if (store.timestampAttribute != null) {
      testFormTO['timestampAttribute'] = store.timestampAttribute.toIso8601String();
    }
    // Relations
  }

  static dynamic createFormsTestTestTestFormTOForCreateAndUpdateFromTestTestFormTOStore(TestTestFormTOStore store) {
    var testFormTO = {};
    mapTestTestFormTOStoreToFormsTestTestTestFormTOForCreateAndUpdate(store, testFormTO);
    return testFormTO;
  }

  static void mapTestTestFormTOStoreToFormsTestTestTestFormTOForCreateAndUpdate(TestTestFormTOStore store, dynamic testFormTO) {
    // Identifier
    testFormTO['__referenceId'] = store.internal__referenceIdentifier;
    testFormTO['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    testFormTO['booleanAttribute'] = store.booleanAttribute;
    if (store.dateAttribute != null) {
      testFormTO['dateAttribute'] = store.dateAttribute.toIso8601String().substring(0, 10);
    }
    testFormTO['integerAttribute'] = store.integerAttribute;
    testFormTO['stringAttribute'] = store.stringAttribute;
    testFormTO['textAttribute'] = store.textAttribute;
    if (store.timestampAttribute != null) {
      testFormTO['timestampAttribute'] = store.timestampAttribute.toIso8601String();
    }
    // Relations
  }

  // For rangeable handling

  static dynamic createFormsTestOptionalTransferobjecttypesTestTestFormTO(TestTestFormTOStore store) {
    if (store == null) {
      return null;
    }
    var optionalTestFormTO = {};
    optionalTestFormTO['__identifier'] = store.internal__identifier;
    optionalTestFormTO['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalTestFormTO['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalTestFormTO['booleanAttribute'] = store.booleanAttribute;
    if (store.dateAttribute != null) {
      optionalTestFormTO['dateAttribute'] = store.dateAttribute.toIso8601String().substring(0, 10);
    }
    optionalTestFormTO['integerAttribute'] = store.integerAttribute;
    optionalTestFormTO['integerEnabler'] = store.integerEnabler;
    optionalTestFormTO['stringAttribute'] = store.stringAttribute;
    optionalTestFormTO['testAttribute'] = store.testAttribute;
    optionalTestFormTO['textAttribute'] = store.textAttribute;
    optionalTestFormTO['timeStampEnabler'] = store.timeStampEnabler;
    if (store.timestampAttribute != null) {
      optionalTestFormTO['timestampAttribute'] = store.timestampAttribute.toIso8601String();
    }

    // Relations
    return optionalTestFormTO;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
