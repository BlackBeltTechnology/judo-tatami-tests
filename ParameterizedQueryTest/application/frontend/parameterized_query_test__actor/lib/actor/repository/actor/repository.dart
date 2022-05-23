//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: ParameterizedQueryTest::Actor//
//
//    Relation ParameterizedQueryTest::Actor.testers (ParameterizedQueryTest::Tester) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: ParameterizedQueryTest::Tester behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of actor.repository;

@lazySingleton
class ActorRepository
    with
        ActorRepositoryForTesters,
        QueryResultRepositoryForMappedQueryContainers,
        QueryResultRepositoryForQueryContainers,
        QueryResultRepositoryForStaticQueryContainers,
        MappedQueryContainerRepository,
        QueryContainerRepository,
        QueryResultRepository,
        TesterRepository {
  /// UPLOAD
  Future<String> uploadFile(String attributePath, PlatformFile file) async {
    final uploadResponse = await locator<JudoApiClient>().uploadFile(attributePath, file);
    return ActorRepositoryStoreMapper.getDownloadTokenFromUploadResponse(uploadResponse);
  }

  /// DOWNLOAD
  Future<JudoDownloadFile> downloadFile(String downloadToken) async {
    final http.Response downloadResponse = await locator<JudoApiClient>().downloadFile(downloadToken);
    return ActorRepositoryStoreMapper.getDownloadedFileFromDownloadResponse(downloadResponse);
  }
}
