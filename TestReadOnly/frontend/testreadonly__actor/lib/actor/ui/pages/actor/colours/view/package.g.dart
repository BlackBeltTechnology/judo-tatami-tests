// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.colours.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorColoursViewPageStore on _ActorColoursViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorColoursViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorColoursViewPageStore.targetStore');

  @override
  ColourInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(ColourInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$doorInfoSortColumnIndexAtom = Atom(name: '_ActorColoursViewPageStore.doorInfoSortColumnIndex');

  @override
  int get doorInfoSortColumnIndex {
    _$doorInfoSortColumnIndexAtom.reportRead();
    return super.doorInfoSortColumnIndex;
  }

  @override
  set doorInfoSortColumnIndex(int value) {
    _$doorInfoSortColumnIndexAtom.reportWrite(value, super.doorInfoSortColumnIndex, () {
      super.doorInfoSortColumnIndex = value;
    });
  }

  final _$doorInfoSortColumnNameAtom = Atom(name: '_ActorColoursViewPageStore.doorInfoSortColumnName');

  @override
  String get doorInfoSortColumnName {
    _$doorInfoSortColumnNameAtom.reportRead();
    return super.doorInfoSortColumnName;
  }

  @override
  set doorInfoSortColumnName(String value) {
    _$doorInfoSortColumnNameAtom.reportWrite(value, super.doorInfoSortColumnName, () {
      super.doorInfoSortColumnName = value;
    });
  }

  final _$doorInfoSortAscAtom = Atom(name: '_ActorColoursViewPageStore.doorInfoSortAsc');

  @override
  bool get doorInfoSortAsc {
    _$doorInfoSortAscAtom.reportRead();
    return super.doorInfoSortAsc;
  }

  @override
  set doorInfoSortAsc(bool value) {
    _$doorInfoSortAscAtom.reportWrite(value, super.doorInfoSortAsc, () {
      super.doorInfoSortAsc = value;
    });
  }

  final _$doorInfoSortCompareAtom = Atom(name: '_ActorColoursViewPageStore.doorInfoSortCompare');

  @override
  Comparator<dynamic> get doorInfoSortCompare {
    _$doorInfoSortCompareAtom.reportRead();
    return super.doorInfoSortCompare;
  }

  @override
  set doorInfoSortCompare(Comparator<dynamic> value) {
    _$doorInfoSortCompareAtom.reportWrite(value, super.doorInfoSortCompare, () {
      super.doorInfoSortCompare = value;
    });
  }

  final _$refreshColourInfoAsyncAction = AsyncAction('_ActorColoursViewPageStore.refreshColourInfo');

  @override
  Future<void> refreshColourInfo(ColourInfoStore targetStore) {
    return _$refreshColourInfoAsyncAction.run(() => super.refreshColourInfo(targetStore));
  }

  final _$updateColourInfoAsyncAction = AsyncAction('_ActorColoursViewPageStore.updateColourInfo');

  @override
  Future<void> updateColourInfo(ColourInfoStore newTargetStore, ColourInfoStore oldTargetStore) {
    return _$updateColourInfoAsyncAction.run(() => super.updateColourInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteColourInfoAsyncAction = AsyncAction('_ActorColoursViewPageStore.deleteColourInfo');

  @override
  Future<void> deleteColourInfo(ColourInfoStore targetStore) {
    return _$deleteColourInfoAsyncAction.run(() => super.deleteColourInfo(targetStore));
  }

  final _$_ActorColoursViewPageStoreActionController = ActionController(name: '_ActorColoursViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorColoursViewPageStoreActionController.startAction(name: '_ActorColoursViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorColoursViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void doorInfoSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, ColourInfoStore store) {
    final _$actionInfo = _$_ActorColoursViewPageStoreActionController.startAction(name: '_ActorColoursViewPageStore.doorInfoSetSort');
    try {
      return super.doorInfoSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorColoursViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
doorInfoSortColumnIndex: ${doorInfoSortColumnIndex},
doorInfoSortColumnName: ${doorInfoSortColumnName},
doorInfoSortAsc: ${doorInfoSortAsc},
doorInfoSortCompare: ${doorInfoSortCompare}
    ''';
  }
}
