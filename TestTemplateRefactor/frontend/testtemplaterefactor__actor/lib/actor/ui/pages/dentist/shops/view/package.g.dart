// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.dentist.shops.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$DentistShopsViewPageStore on _DentistShopsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_DentistShopsViewPageStore.errorMessage');

  @override
  String get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  final _$targetStoreAtom = Atom(name: '_DentistShopsViewPageStore.targetStore');

  @override
  StrangePackageNameShopsServicesMedicalServicesDentalClinicStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(StrangePackageNameShopsServicesMedicalServicesDentalClinicStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshDentalClinicAsyncAction = AsyncAction('_DentistShopsViewPageStore.refreshDentalClinic');

  @override
  Future<void> refreshDentalClinic(StrangePackageNameShopsServicesMedicalServicesDentalClinicStore targetStore) {
    return _$refreshDentalClinicAsyncAction.run(() => super.refreshDentalClinic(targetStore));
  }

  final _$_DentistShopsViewPageStoreActionController = ActionController(name: '_DentistShopsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_DentistShopsViewPageStoreActionController.startAction(name: '_DentistShopsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_DentistShopsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore}
    ''';
  }
}
