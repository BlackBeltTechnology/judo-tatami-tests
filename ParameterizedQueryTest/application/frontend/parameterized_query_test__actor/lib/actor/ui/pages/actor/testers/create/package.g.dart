// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.testers.create;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorTestersCreatePageStore on _ActorTestersCreatePageStore, Store {
  final _$targetStoreAtom = Atom(name: '_ActorTestersCreatePageStore.targetStore');

  @override
  TesterStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TesterStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$getDefaultsAsyncAction = AsyncAction('_ActorTestersCreatePageStore.getDefaults');

  @override
  Future<TesterStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$validateAsyncAction = AsyncAction('_ActorTestersCreatePageStore.validate');

  @override
  Future<TesterStore> validate(TesterStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$createTestersAsyncAction = AsyncAction('_ActorTestersCreatePageStore.createTesters');

  @override
  Future<TesterStore> createTesters(TesterStore targetStore) {
    return _$createTestersAsyncAction.run(() => super.createTesters(targetStore));
  }

  final _$uploadFileAsyncAction = AsyncAction('_ActorTestersCreatePageStore.uploadFile');

  @override
  Future<String> uploadFile(String attributePath, PlatformFile file) {
    return _$uploadFileAsyncAction.run(() => super.uploadFile(attributePath, file));
  }

  final _$downloadFileAsyncAction = AsyncAction('_ActorTestersCreatePageStore.downloadFile');

  @override
  Future<void> downloadFile(String downloadToken) {
    return _$downloadFileAsyncAction.run(() => super.downloadFile(downloadToken));
  }

  @override
  String toString() {
    return '''
targetStore: ${targetStore}
    ''';
  }
}
