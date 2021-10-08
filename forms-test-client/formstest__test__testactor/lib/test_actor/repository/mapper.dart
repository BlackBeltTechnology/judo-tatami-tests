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
  // MAPPERS FOR ActionInput
  static TestActionInputStore createTestActionInputStoreFromFormsTestTestActionInput(dynamic actionInput) {
    if (actionInput == null) {
      return null;
    }
    var store = TestActionInputStore();
    mapFormsTestTestActionInputToTestActionInputStore(actionInput, store);
    return store;
  }

  static void mapFormsTestTestActionInputToTestActionInputStore(dynamic actionInput, TestActionInputStore store) {
    // Identifier
    // Attributes
    store.a1 = actionInput['a1'];
    store.a2 = actionInput['a2'];
    // Relations
  }

  static dynamic createFormsTestTestActionInputFromTestActionInputStore(TestActionInputStore store) {
    if (store == null) {
      return null;
    }
    var actionInput = {};
    mapTestActionInputStoreToFormsTestTestActionInput(store, actionInput);
    return actionInput;
  }

  static void mapTestActionInputStoreToFormsTestTestActionInput(TestActionInputStore store, dynamic actionInput) {
    /// Attributes
    if (store.changedFields.contains(r'a1')) {
      actionInput['a1'] = store.a1;
    }
    if (store.changedFields.contains(r'a2')) {
      actionInput['a2'] = store.a2;
    }

    /// Relations
  }

  /// For rangeable handling

  static dynamic createFormsTestOptionalTransferobjecttypesTestActionInput(TestActionInputStore store) {
    if (store == null) {
      return null;
    }
    var optionalActionInput = {};

    /// Attributes
    if (store.changedFields.contains(r'a1')) {
      optionalActionInput['a1'] = store.a1;
    }
    if (store.changedFields.contains(r'a2')) {
      optionalActionInput['a2'] = store.a2;
    }

    /// Relations
    return optionalActionInput;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR OtherAssocTO
  static TestOtherAssocTOStore createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(dynamic otherAssocTO) {
    if (otherAssocTO == null) {
      return null;
    }
    var store = TestOtherAssocTOStore();
    mapFormsTestTestOtherAssocTOToTestOtherAssocTOStore(otherAssocTO, store);
    return store;
  }

  static void mapFormsTestTestOtherAssocTOToTestOtherAssocTOStore(dynamic otherAssocTO, TestOtherAssocTOStore store) {
    // Identifier
    store.internal__identifier = otherAssocTO['__identifier'];
    store.internal__signedIdentifier = otherAssocTO['__signedIdentifier'];
    store.internal__referenceIdentifier = otherAssocTO['__referenceId'];
    store.internal__updatable = otherAssocTO['__updateable'];
    store.internal__deletable = otherAssocTO['__deleteable'];

    // Attributes
    store.attributeeeeee = otherAssocTO['attributeeeeee'];
    store.integeeeeer = otherAssocTO['integeeeeer'];
    // Relations
  }

  static dynamic createFormsTestTestOtherAssocTOFromTestOtherAssocTOStore(TestOtherAssocTOStore store) {
    if (store == null) {
      return null;
    }
    var otherAssocTO = {};
    mapTestOtherAssocTOStoreToFormsTestTestOtherAssocTO(store, otherAssocTO);
    return otherAssocTO;
  }

  static void mapTestOtherAssocTOStoreToFormsTestTestOtherAssocTO(TestOtherAssocTOStore store, dynamic otherAssocTO) {
    otherAssocTO['__identifier'] = store.internal__identifier;
    otherAssocTO['__signedIdentifier'] = store.internal__signedIdentifier;
    otherAssocTO['__referenceId'] = store.internal__referenceIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attributeeeeee')) {
      otherAssocTO['attributeeeeee'] = store.attributeeeeee;
    }
    if (store.changedFields.contains(r'integeeeeer')) {
      otherAssocTO['integeeeeer'] = store.integeeeeer;
    }

    /// Relations
  }

  static dynamic createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(TestOtherAssocTOStore store) {
    var otherAssocTO = {};
    mapTestOtherAssocTOStoreToFormsTestTestOtherAssocTOForCreateAndUpdate(store, otherAssocTO);
    return otherAssocTO;
  }

  static void mapTestOtherAssocTOStoreToFormsTestTestOtherAssocTOForCreateAndUpdate(TestOtherAssocTOStore store, dynamic otherAssocTO) {
    /// Identifier
    otherAssocTO['__signedIdentifier'] = store.internal__signedIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attributeeeeee')) {
      otherAssocTO['attributeeeeee'] = store.attributeeeeee;
    }
    if (store.changedFields.contains(r'integeeeeer')) {
      otherAssocTO['integeeeeer'] = store.integeeeeer;
    }

    /// Relations
  }

  /// For rangeable handling

  static dynamic createFormsTestOptionalTransferobjecttypesTestOtherAssocTO(TestOtherAssocTOStore store) {
    if (store == null) {
      return null;
    }
    var optionalOtherAssocTO = {};
    optionalOtherAssocTO['__signedIdentifier'] = store.internal__signedIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attributeeeeee')) {
      optionalOtherAssocTO['attributeeeeee'] = store.attributeeeeee;
    }
    if (store.changedFields.contains(r'integeeeeer')) {
      optionalOtherAssocTO['integeeeeer'] = store.integeeeeer;
    }

    /// Relations
    return optionalOtherAssocTO;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR OtherTO
  static TestOtherTOStore createTestOtherTOStoreFromFormsTestTestOtherTO(dynamic otherTO) {
    if (otherTO == null) {
      return null;
    }
    var store = TestOtherTOStore();
    mapFormsTestTestOtherTOToTestOtherTOStore(otherTO, store);
    return store;
  }

  static void mapFormsTestTestOtherTOToTestOtherTOStore(dynamic otherTO, TestOtherTOStore store) {
    // Identifier
    store.internal__identifier = otherTO['__identifier'];
    store.internal__signedIdentifier = otherTO['__signedIdentifier'];
    store.internal__referenceIdentifier = otherTO['__referenceId'];
    store.internal__updatable = otherTO['__updateable'];
    store.internal__deletable = otherTO['__deleteable'];

    // Attributes
    store.attr1 = otherTO['attr1'];
    store.attr2 = otherTO['attr2'];
    // Relations
  }

  static dynamic createFormsTestTestOtherTOFromTestOtherTOStore(TestOtherTOStore store) {
    if (store == null) {
      return null;
    }
    var otherTO = {};
    mapTestOtherTOStoreToFormsTestTestOtherTO(store, otherTO);
    return otherTO;
  }

  static void mapTestOtherTOStoreToFormsTestTestOtherTO(TestOtherTOStore store, dynamic otherTO) {
    otherTO['__identifier'] = store.internal__identifier;
    otherTO['__signedIdentifier'] = store.internal__signedIdentifier;
    otherTO['__referenceId'] = store.internal__referenceIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attr1')) {
      otherTO['attr1'] = store.attr1;
    }
    if (store.changedFields.contains(r'attr2')) {
      otherTO['attr2'] = store.attr2;
    }

    /// Relations
  }

  static dynamic createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(TestOtherTOStore store) {
    var otherTO = {};
    mapTestOtherTOStoreToFormsTestTestOtherTOForCreateAndUpdate(store, otherTO);
    return otherTO;
  }

  static void mapTestOtherTOStoreToFormsTestTestOtherTOForCreateAndUpdate(TestOtherTOStore store, dynamic otherTO) {
    /// Identifier
    otherTO['__signedIdentifier'] = store.internal__signedIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attr1')) {
      otherTO['attr1'] = store.attr1;
    }
    if (store.changedFields.contains(r'attr2')) {
      otherTO['attr2'] = store.attr2;
    }

    /// Relations
  }

  /// For rangeable handling

  static dynamic createFormsTestOptionalTransferobjecttypesTestOtherTO(TestOtherTOStore store) {
    if (store == null) {
      return null;
    }
    var optionalOtherTO = {};
    optionalOtherTO['__signedIdentifier'] = store.internal__signedIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'attr1')) {
      optionalOtherTO['attr1'] = store.attr1;
    }
    if (store.changedFields.contains(r'attr2')) {
      optionalOtherTO['attr2'] = store.attr2;
    }

    /// Relations
    return optionalOtherTO;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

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
    if (testFormTO['multipleOthers'] != null) {
      store.multipleOthers.addAll(testFormTO['multipleOthers'].map<TestOtherTOStore>((otherTO) {
        var store = TestOtherTOStore();
        mapFormsTestTestOtherTOToTestOtherTOStore(otherTO, store);
        return store;
      }).toList());
    }
    if (testFormTO['oneOther'] != null) {
      var oneOther = TestOtherTOStore();
      mapFormsTestTestOtherTOToTestOtherTOStore(testFormTO['oneOther'], oneOther);
      store.setOneOther(oneOther);
    }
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

    /// Attributes
    if (store.changedFields.contains(r'booleanAttribute')) {
      testFormTO['booleanAttribute'] = store.booleanAttribute;
    }
    if (store.changedFields.contains(r'dateAttribute')) {
      testFormTO['dateAttribute'] = store.dateAttribute != null ? store.dateAttribute.toIso8601String().substring(0, 10) : null;
    }
    if (store.changedFields.contains(r'integerAttribute')) {
      testFormTO['integerAttribute'] = store.integerAttribute;
    }
    if (store.changedFields.contains(r'integerEnabler')) {
      testFormTO['integerEnabler'] = store.integerEnabler;
    }
    if (store.changedFields.contains(r'stringAttribute')) {
      testFormTO['stringAttribute'] = store.stringAttribute;
    }
    if (store.changedFields.contains(r'testAttribute')) {
      testFormTO['testAttribute'] = store.testAttribute;
    }
    if (store.changedFields.contains(r'textAttribute')) {
      testFormTO['textAttribute'] = store.textAttribute;
    }
    if (store.changedFields.contains(r'timeStampEnabler')) {
      testFormTO['timeStampEnabler'] = store.timeStampEnabler;
    }
    if (store.changedFields.contains(r'timestampAttribute')) {
      testFormTO['timestampAttribute'] = store.timestampAttribute != null ? store.timestampAttribute.toIso8601String() : null;
    }

    /// Relations
    if (store.changedFields.contains(r'multipleOthers')) {
      testFormTO['multipleOthers'] = store.multipleOthers.map<dynamic>(createFormsTestTestOtherTOFromTestOtherTOStore).toList();
    }
    if (store.changedFields.contains(r'oneOther')) {
      testFormTO['oneOther'] = createFormsTestTestOtherTOFromTestOtherTOStore(store.oneOther);
    }
  }

  static dynamic createFormsTestTestTestFormTOForCreateAndUpdateFromTestTestFormTOStore(TestTestFormTOStore store) {
    var testFormTO = {};
    mapTestTestFormTOStoreToFormsTestTestTestFormTOForCreateAndUpdate(store, testFormTO);
    return testFormTO;
  }

  static void mapTestTestFormTOStoreToFormsTestTestTestFormTOForCreateAndUpdate(TestTestFormTOStore store, dynamic testFormTO) {
    /// Identifier
    testFormTO['__signedIdentifier'] = store.internal__signedIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'booleanAttribute')) {
      testFormTO['booleanAttribute'] = store.booleanAttribute;
    }
    if (store.changedFields.contains(r'dateAttribute')) {
      testFormTO['dateAttribute'] = store.dateAttribute != null ? store.dateAttribute.toIso8601String().substring(0, 10) : null;
    }
    if (store.changedFields.contains(r'integerAttribute')) {
      testFormTO['integerAttribute'] = store.integerAttribute;
    }
    if (store.changedFields.contains(r'stringAttribute')) {
      testFormTO['stringAttribute'] = store.stringAttribute;
    }
    if (store.changedFields.contains(r'textAttribute')) {
      testFormTO['textAttribute'] = store.textAttribute;
    }
    if (store.changedFields.contains(r'timestampAttribute')) {
      testFormTO['timestampAttribute'] = store.timestampAttribute != null ? store.timestampAttribute.toIso8601String() : null;
    }

    /// Relations
    if (store.changedFields.contains(r'multipleOthers')) {
      testFormTO['multipleOthers'] = store.multipleOthers.map<dynamic>((store) {
        return createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(store);
      }).toList();
    }
    if (store.changedFields.contains(r'oneOther')) {
      testFormTO['oneOther'] = createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(store.oneOther);
    }
  }

  /// For rangeable handling
  static dynamic createFormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTOFromTestTestFormTOStore(TestTestFormTOStore store) {
    if (store == null) {
      return null;
    }
    var testFormTO = {};
    mapTestTestFormTOStoreToFormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO(testFormTO, store);
    return testFormTO;
  }

  static void mapTestTestFormTOStoreToFormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO(dynamic testFormTO, TestTestFormTOStore store) {
    var optionalTestFormTO = createFormsTestOptionalTransferobjecttypesTestTestFormTO(store);

    testFormTO['owner'] = optionalTestFormTO;
  }

  static dynamic createFormsTestExtensionTestGetRangeInputTestFormTOOneOtherAssocTOFromTestTestFormTOStore(TestTestFormTOStore store) {
    if (store == null) {
      return null;
    }
    var testFormTO = {};
    mapTestTestFormTOStoreToFormsTestExtensionTestGetRangeInputTestFormTOOneOtherAssocTO(testFormTO, store);
    return testFormTO;
  }

  static void mapTestTestFormTOStoreToFormsTestExtensionTestGetRangeInputTestFormTOOneOtherAssocTO(dynamic testFormTO, TestTestFormTOStore store) {
    var optionalTestFormTO = createFormsTestOptionalTransferobjecttypesTestTestFormTO(store);

    testFormTO['owner'] = optionalTestFormTO;
  }

  static dynamic createFormsTestOptionalTransferobjecttypesTestTestFormTO(TestTestFormTOStore store) {
    if (store == null) {
      return null;
    }
    var optionalTestFormTO = {};
    optionalTestFormTO['__signedIdentifier'] = store.internal__signedIdentifier;

    /// Attributes
    if (store.changedFields.contains(r'booleanAttribute')) {
      optionalTestFormTO['booleanAttribute'] = store.booleanAttribute;
    }
    if (store.changedFields.contains(r'dateAttribute')) {
      optionalTestFormTO['dateAttribute'] = store.dateAttribute != null ? store.dateAttribute.toIso8601String().substring(0, 10) : null;
    }
    if (store.changedFields.contains(r'integerAttribute')) {
      optionalTestFormTO['integerAttribute'] = store.integerAttribute;
    }
    if (store.changedFields.contains(r'integerEnabler')) {
      optionalTestFormTO['integerEnabler'] = store.integerEnabler;
    }
    if (store.changedFields.contains(r'stringAttribute')) {
      optionalTestFormTO['stringAttribute'] = store.stringAttribute;
    }
    if (store.changedFields.contains(r'testAttribute')) {
      optionalTestFormTO['testAttribute'] = store.testAttribute;
    }
    if (store.changedFields.contains(r'textAttribute')) {
      optionalTestFormTO['textAttribute'] = store.textAttribute;
    }
    if (store.changedFields.contains(r'timeStampEnabler')) {
      optionalTestFormTO['timeStampEnabler'] = store.timeStampEnabler;
    }
    if (store.changedFields.contains(r'timestampAttribute')) {
      optionalTestFormTO['timestampAttribute'] = store.timestampAttribute != null ? store.timestampAttribute.toIso8601String() : null;
    }

    /// Relations
    if (store.changedFields.contains(r'multipleOthers')) {
      optionalTestFormTO['multipleOthers'] = store.multipleOthers.map<dynamic>(createFormsTestOptionalTransferobjecttypesTestOtherTO).toList();
    }
    if (store.changedFields.contains(r'oneOther')) {
      optionalTestFormTO['oneOther'] = createFormsTestOptionalTransferobjecttypesTestOtherTO(store.oneOther);
    }
    return optionalTestFormTO;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
