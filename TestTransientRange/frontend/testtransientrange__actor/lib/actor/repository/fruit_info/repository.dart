//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientRange::Actor
//
//   Class: TestTransientRange::FruitInfo behaviours:  REFRESH 

part of actor.repository;

class FruitInfoRepository {

    /// REFRESH (Reload with Signed ID)
    Future<FruitInfoStore> testTransientRangeFruitInfoGetByIdentifier(FruitInfoStore target, {String mask}) async {
        var queryCustomizer = TestTransientRangeExtensionQueryCustomizerFruitInfo();
        if (mask != null) {
            queryCustomizer.mask = mask;
        }
        final fruitInfoResponse = await locator<JudoApiClient>().testTransientRangeFruitInfoRefreshInstanceTestTransientRangeFruitInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
        return ActorRepositoryStoreMapper.createFruitInfoStoreFromTestTransientRangeFruitInfo(fruitInfoResponse);
    }





}
