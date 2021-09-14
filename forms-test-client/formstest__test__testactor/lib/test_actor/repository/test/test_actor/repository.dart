//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: FormsTest::test::TestActor//
//
//    Relation FormsTest::test::TestActor.tests (FormsTest::test::TestFormTO) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::TestFormTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of testActor.repository;

@lazySingleton
class TestTestActorRepository with TestTestActorRepositoryForTests, TestTestFormTORepository {}
