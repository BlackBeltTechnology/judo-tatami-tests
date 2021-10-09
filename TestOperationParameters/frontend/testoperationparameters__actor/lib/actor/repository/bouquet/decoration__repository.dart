//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: decoration
//   Relation owner: TestOperationParameters::Bouquet
//   Relation target: TestOperationParameters::Decoration
//   Access: false
//
//    Relation: TestOperationParameters::Bouquet.decoration (TestOperationParameters::Decoration) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Decoration behaviours:  REFRESH

part of actor.repository;

class BouquetRepositoryForDecoration {
  /// GET SINGLE
  Future<DecorationStore> testOperationParametersBouquetDecorationGet(BouquetStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerDecoration();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final decorationResponse =
        await locator<JudoApiClient>().testOperationParametersBouquetListDecoration(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createDecorationStoreFromTestOperationParametersDecoration(decorationResponse);
  }

  // Target relations
}
