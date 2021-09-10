// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.confirmation_request.funding.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ConfirmationRequestFundingViewPageStore on _ConfirmationRequestFundingViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ConfirmationRequestFundingViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ConfirmationRequestFundingViewPageStore.targetStore');

  @override
  FundingStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FundingStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$_ConfirmationRequestFundingViewPageStoreActionController = ActionController(name: '_ConfirmationRequestFundingViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_ConfirmationRequestFundingViewPageStoreActionController.startAction(name: '_ConfirmationRequestFundingViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ConfirmationRequestFundingViewPageStoreActionController.endAction(_$actionInfo);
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
