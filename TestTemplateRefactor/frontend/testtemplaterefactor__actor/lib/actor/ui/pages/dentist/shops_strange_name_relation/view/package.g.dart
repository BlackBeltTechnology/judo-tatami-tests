// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.dentist.shops_strange_name_relation.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$DentistShopsStrangeNameRelationViewPageStore on _DentistShopsStrangeNameRelationViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_DentistShopsStrangeNameRelationViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_DentistShopsStrangeNameRelationViewPageStore.targetStore');

  @override
  StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshOrganicMarketAsyncAction = AsyncAction('_DentistShopsStrangeNameRelationViewPageStore.refreshOrganicMarket');

  @override
  Future<void> refreshOrganicMarket(StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore targetStore) {
    return _$refreshOrganicMarketAsyncAction.run(() => super.refreshOrganicMarket(targetStore));
  }

  final _$_DentistShopsStrangeNameRelationViewPageStoreActionController = ActionController(name: '_DentistShopsStrangeNameRelationViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_DentistShopsStrangeNameRelationViewPageStoreActionController.startAction(
        name: '_DentistShopsStrangeNameRelationViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_DentistShopsStrangeNameRelationViewPageStoreActionController.endAction(_$actionInfo);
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
