// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_banks.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorEBanksUpdatePageStore on _ActorEBanksUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorEBanksUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorEBanksUpdatePageStore.targetStore');

  @override
  BankStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorEBanksUpdatePageStore.validationAttributeErrorMessageMap');

  @override
  ObservableMap<String, ErrorMessage> get validationAttributeErrorMessageMap {
    _$validationAttributeErrorMessageMapAtom.reportRead();
    return super.validationAttributeErrorMessageMap;
  }

  @override
  set validationAttributeErrorMessageMap(ObservableMap<String, ErrorMessage> value) {
    _$validationAttributeErrorMessageMapAtom.reportWrite(value, super.validationAttributeErrorMessageMap, () {
      super.validationAttributeErrorMessageMap = value;
    });
  }

  final _$refreshBankAsyncAction = AsyncAction('_ActorEBanksUpdatePageStore.refreshBank');

  @override
  Future<void> refreshBank(BankStore targetStore) {
    return _$refreshBankAsyncAction.run(() => super.refreshBank(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorEBanksUpdatePageStore.validate');

  @override
  Future<BankStore> validate(BankStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_ActorEBanksUpdatePageStoreActionController = ActionController(name: '_ActorEBanksUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorEBanksUpdatePageStoreActionController.startAction(name: '_ActorEBanksUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorEBanksUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap}
    ''';
  }
}
