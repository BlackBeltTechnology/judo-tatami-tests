//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientRange::Actor
//
//   Class: TestTransientRange::Window behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE 

part of actor.repository;

class WindowRepository {
    /// TEMPLATE (Default)
    Future<WindowStore> testTransientRangeWindowDefault() async {
        final response = await locator<JudoApiClient>().testTransientRangeWindowGetTemplateWindow();
        return ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow(response);
    }

    /// REFRESH (Reload with Signed ID)
    Future<WindowStore> testTransientRangeWindowGetByIdentifier(WindowStore target, {String mask}) async {
        var queryCustomizer = TestTransientRangeExtensionQueryCustomizerWindow();
        if (mask != null) {
            queryCustomizer.mask = mask;
        }
        final windowResponse = await locator<JudoApiClient>().testTransientRangeWindowRefreshInstanceTestTransientRangeWindow(target.internal__signedIdentifier, input: queryCustomizer.toJson());
        return ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow(windowResponse);
    }

    /// VALIDATE UPDATE
    Future<WindowStore> testTransientRangeWindowValidateForUpdate(WindowStore target) async {
        final windowRequest = ActorRepositoryStoreMapper.createTestTransientRangeWindowForCreateAndUpdateFromWindowStore(target);
        final windowResponse = await locator<JudoApiClient>().testTransientRangeWindowValidateUpdateInstanceTestTransientRangeWindow(target.internal__signedIdentifier, windowRequest);
        return ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow(windowResponse);
    }

    /// DELETE
    Future<void> testTransientRangeWindowDelete(WindowStore target) async {
        return await locator<JudoApiClient>().testTransientRangeWindowDeleteInstanceTestTransientRangeWindow(target.internal__signedIdentifier);
    }

    /// UPDATE
    Future<WindowStore> testTransientRangeWindowUpdate(WindowStore target) async {
        final windowRequest = ActorRepositoryStoreMapper.createTestTransientRangeWindowForCreateAndUpdateFromWindowStore(target);
        final windowResponse = await locator<JudoApiClient>().testTransientRangeWindowUpdateInstanceTestTransientRangeWindow(target.internal__signedIdentifier, windowRequest);
        return ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow(windowResponse);
    }


      /// OPERATION decorate
      Future<void> testTransientRangeWindowDecorate(WallShelfStore targetStore, WindowStore ownerStore) async {
          final testTransientRangeWallShelfInput = ActorRepositoryStoreMapper.createTestTransientRangeWallShelfFromWallShelfStore(targetStore);
              return await locator<JudoApiClient>().testTransientRangeWindowDecorate(
              ownerStore.internal__signedIdentifier, 
                  testTransientRangeWallShelfInput
);
      }

      /// OPERATION init
      Future<void> testTransientRangeWindowInit() async {
          
              return await locator<JudoApiClient>().testTransientRangeWindowInit(
              null, 
                  null
              );
      }

}
