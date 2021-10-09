//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketRepository {
  /// TEMPLATE (Default)
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDefault() async {
    final response =
        await locator<JudoApiClient>().testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketGetTemplateOrganicMarket();
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketGetByIdentifier(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target,
          {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final organicMarketResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketRefreshInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            organicMarketResponse);
  }

  /// VALIDATE UPDATE
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketValidateForUpdate(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    final organicMarketRequest = ActorRepositoryStoreMapper
        .createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdateFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
            target);
    final organicMarketResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketValidateUpdateInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            target.internal__signedIdentifier, organicMarketRequest);
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            organicMarketResponse);
  }

  /// DELETE
  Future<void> testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDelete(
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    return await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDeleteInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>
      testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketUpdate(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    final organicMarketRequest = ActorRepositoryStoreMapper
        .createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdateFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
            target);
    final organicMarketResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketUpdateInstanceTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            target.internal__signedIdentifier, organicMarketRequest);
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            organicMarketResponse);
  }
}
