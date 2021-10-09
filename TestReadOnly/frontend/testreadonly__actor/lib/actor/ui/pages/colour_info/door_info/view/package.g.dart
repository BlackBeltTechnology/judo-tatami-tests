// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.colour_info.door_info.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ColourInfoDoorInfoViewPageStore on _ColourInfoDoorInfoViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ColourInfoDoorInfoViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ColourInfoDoorInfoViewPageStore.targetStore');

  @override
  DoorInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(DoorInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshDoorInfoAsyncAction = AsyncAction('_ColourInfoDoorInfoViewPageStore.refreshDoorInfo');

  @override
  Future<void> refreshDoorInfo(DoorInfoStore targetStore) {
    return _$refreshDoorInfoAsyncAction.run(() => super.refreshDoorInfo(targetStore));
  }

  final _$_ColourInfoDoorInfoViewPageStoreActionController = ActionController(name: '_ColourInfoDoorInfoViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ColourInfoDoorInfoViewPageStoreActionController.startAction(name: '_ColourInfoDoorInfoViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ColourInfoDoorInfoViewPageStoreActionController.endAction(_$actionInfo);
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
