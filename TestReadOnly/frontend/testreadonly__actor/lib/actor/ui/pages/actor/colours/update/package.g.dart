// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.colours.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorColoursUpdatePageStore on _ActorColoursUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorColoursUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorColoursUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorColoursUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$doorInfoSortColumnIndexAtom = Atom(name: '_ActorColoursUpdatePageStore.doorInfoSortColumnIndex');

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

  final _$doorInfoSortColumnNameAtom = Atom(name: '_ActorColoursUpdatePageStore.doorInfoSortColumnName');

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

  final _$doorInfoSortAscAtom = Atom(name: '_ActorColoursUpdatePageStore.doorInfoSortAsc');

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

  final _$doorInfoSortCompareAtom = Atom(name: '_ActorColoursUpdatePageStore.doorInfoSortCompare');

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

  final _$refreshColourInfoAsyncAction = AsyncAction('_ActorColoursUpdatePageStore.refreshColourInfo');

  @override
  Future<void> refreshColourInfo(ColourInfoStore targetStore) {
    return _$refreshColourInfoAsyncAction.run(() => super.refreshColourInfo(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorColoursUpdatePageStore.validate');

  @override
  Future<ColourInfoStore> validate(ColourInfoStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_ActorColoursUpdatePageStoreActionController = ActionController(name: '_ActorColoursUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorColoursUpdatePageStoreActionController.startAction(name: '_ActorColoursUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorColoursUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void doorInfoSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, ColourInfoStore store) {
    final _$actionInfo = _$_ActorColoursUpdatePageStoreActionController.startAction(name: '_ActorColoursUpdatePageStore.doorInfoSetSort');
    try {
      return super.doorInfoSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorColoursUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
doorInfoSortColumnIndex: ${doorInfoSortColumnIndex},
doorInfoSortColumnName: ${doorInfoSortColumnName},
doorInfoSortAsc: ${doorInfoSortAsc},
doorInfoSortCompare: ${doorInfoSortCompare}
    ''';
  }
}
