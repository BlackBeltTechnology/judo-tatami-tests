//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::strange_packageName_shops::GiftShop behaviours:  REFRESH

part of actor.repository;

class StrangePackageNameShopsGiftShopRepository {
  /// REFRESH (Reload with Signed ID)
  Future<StrangePackageNameShopsGiftShopStore> testTemplateRefactorStrangePackageNameShopsGiftShopGetByIdentifier(StrangePackageNameShopsGiftShopStore target,
      {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final giftShopResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsGiftShopRefreshInstanceTestTemplateRefactorStrangePackageNameShopsGiftShop(
            target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createStrangePackageNameShopsGiftShopStoreFromTestTemplateRefactorStrangePackageNameShopsGiftShop(giftShopResponse);
  }
}
