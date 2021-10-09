// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet.decoration.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetDecorationViewPageStore on _BouquetDecorationViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BouquetDecorationViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetDecorationViewPageStore.targetStore');

  @override
  DecorationStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(DecorationStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshDecorationAsyncAction = AsyncAction('_BouquetDecorationViewPageStore.refreshDecoration');

  @override
  Future<void> refreshDecoration(DecorationStore targetStore) {
    return _$refreshDecorationAsyncAction.run(() => super.refreshDecoration(targetStore));
  }

  final _$_BouquetDecorationViewPageStoreActionController = ActionController(name: '_BouquetDecorationViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BouquetDecorationViewPageStoreActionController.startAction(name: '_BouquetDecorationViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BouquetDecorationViewPageStoreActionController.endAction(_$actionInfo);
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
