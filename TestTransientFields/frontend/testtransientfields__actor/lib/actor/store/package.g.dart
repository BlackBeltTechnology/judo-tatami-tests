// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.store;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CampaignStore on _CampaignStore, Store {
  final _$internal__updatableAtom = Atom(name: '_CampaignStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_CampaignStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$descriptionAtom = Atom(name: '_CampaignStore.description');

  @override
  String get description {
    _$descriptionAtom.reportRead();
    return super.description;
  }

  @override
  set description(String value) {
    _$descriptionAtom.reportWrite(value, super.description, () {
      super.description = value;
    });
  }

  final _$finishDateAtom = Atom(name: '_CampaignStore.finishDate');

  @override
  DateTime get finishDate {
    _$finishDateAtom.reportRead();
    return super.finishDate;
  }

  @override
  set finishDate(DateTime value) {
    _$finishDateAtom.reportWrite(value, super.finishDate, () {
      super.finishDate = value;
    });
  }

  final _$startDateAtom = Atom(name: '_CampaignStore.startDate');

  @override
  DateTime get startDate {
    _$startDateAtom.reportRead();
    return super.startDate;
  }

  @override
  set startDate(DateTime value) {
    _$startDateAtom.reportWrite(value, super.startDate, () {
      super.startDate = value;
    });
  }

  final _$titleAtom = Atom(name: '_CampaignStore.title');

  @override
  String get title {
    _$titleAtom.reportRead();
    return super.title;
  }

  @override
  set title(String value) {
    _$titleAtom.reportWrite(value, super.title, () {
      super.title = value;
    });
  }

  final _$confirmationRequestsAtom = Atom(name: '_CampaignStore.confirmationRequests');

  @override
  ObservableList<ConfirmationRequestStore> get confirmationRequests {
    _$confirmationRequestsAtom.reportRead();
    return super.confirmationRequests;
  }

  @override
  set confirmationRequests(ObservableList<ConfirmationRequestStore> value) {
    _$confirmationRequestsAtom.reportWrite(value, super.confirmationRequests, () {
      super.confirmationRequests = value;
    });
  }

  final _$futureRequestsAtom = Atom(name: '_CampaignStore.futureRequests');

  @override
  ObservableList<ConfirmationRequestStore> get futureRequests {
    _$futureRequestsAtom.reportRead();
    return super.futureRequests;
  }

  @override
  set futureRequests(ObservableList<ConfirmationRequestStore> value) {
    _$futureRequestsAtom.reportWrite(value, super.futureRequests, () {
      super.futureRequests = value;
    });
  }

  final _$messageAtom = Atom(name: '_CampaignStore.message');

  @override
  MessageStore get message {
    _$messageAtom.reportRead();
    return super.message;
  }

  @override
  set message(MessageStore value) {
    _$messageAtom.reportWrite(value, super.message, () {
      super.message = value;
    });
  }

  final _$messagesAtom = Atom(name: '_CampaignStore.messages');

  @override
  ObservableList<MessageStore> get messages {
    _$messagesAtom.reportRead();
    return super.messages;
  }

  @override
  set messages(ObservableList<MessageStore> value) {
    _$messagesAtom.reportWrite(value, super.messages, () {
      super.messages = value;
    });
  }

  final _$_CampaignStoreActionController = ActionController(name: '_CampaignStore');

  @override
  void setDescription(String description) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setDescription');
    try {
      return super.setDescription(description);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFinishDate(DateTime finishDate) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setFinishDate');
    try {
      return super.setFinishDate(finishDate);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setStartDate(DateTime startDate) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setStartDate');
    try {
      return super.setStartDate(startDate);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setTitle(String title) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setTitle');
    try {
      return super.setTitle(title);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setConfirmationRequests(List<ConfirmationRequestStore> confirmationRequests) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setConfirmationRequests');
    try {
      return super.setConfirmationRequests(confirmationRequests);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFutureRequests(List<ConfirmationRequestStore> futureRequests) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setFutureRequests');
    try {
      return super.setFutureRequests(futureRequests);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMessage(MessageStore message) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setMessage');
    try {
      return super.setMessage(message);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMessages(List<MessageStore> messages) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.setMessages');
    try {
      return super.setMessages(messages);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(CampaignStore storeToClone) {
    final _$actionInfo = _$_CampaignStoreActionController.startAction(name: '_CampaignStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_CampaignStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
description: ${description},
finishDate: ${finishDate},
startDate: ${startDate},
title: ${title},
confirmationRequests: ${confirmationRequests},
futureRequests: ${futureRequests},
message: ${message},
messages: ${messages}
    ''';
  }
}

mixin _$ConfirmationRequestStore on _ConfirmationRequestStore, Store {
  final _$internal__updatableAtom = Atom(name: '_ConfirmationRequestStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_ConfirmationRequestStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$commentAtom = Atom(name: '_ConfirmationRequestStore.comment');

  @override
  String get comment {
    _$commentAtom.reportRead();
    return super.comment;
  }

  @override
  set comment(String value) {
    _$commentAtom.reportWrite(value, super.comment, () {
      super.comment = value;
    });
  }

  final _$effectiveDateAtom = Atom(name: '_ConfirmationRequestStore.effectiveDate');

  @override
  DateTime get effectiveDate {
    _$effectiveDateAtom.reportRead();
    return super.effectiveDate;
  }

  @override
  set effectiveDate(DateTime value) {
    _$effectiveDateAtom.reportWrite(value, super.effectiveDate, () {
      super.effectiveDate = value;
    });
  }

  final _$fundingAtom = Atom(name: '_ConfirmationRequestStore.funding');

  @override
  FundingStore get funding {
    _$fundingAtom.reportRead();
    return super.funding;
  }

  @override
  set funding(FundingStore value) {
    _$fundingAtom.reportWrite(value, super.funding, () {
      super.funding = value;
    });
  }

  final _$managerAtom = Atom(name: '_ConfirmationRequestStore.manager');

  @override
  ManagerStore get manager {
    _$managerAtom.reportRead();
    return super.manager;
  }

  @override
  set manager(ManagerStore value) {
    _$managerAtom.reportWrite(value, super.manager, () {
      super.manager = value;
    });
  }

  final _$_ConfirmationRequestStoreActionController = ActionController(name: '_ConfirmationRequestStore');

  @override
  void setComment(String comment) {
    final _$actionInfo = _$_ConfirmationRequestStoreActionController.startAction(name: '_ConfirmationRequestStore.setComment');
    try {
      return super.setComment(comment);
    } finally {
      _$_ConfirmationRequestStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEffectiveDate(DateTime effectiveDate) {
    final _$actionInfo = _$_ConfirmationRequestStoreActionController.startAction(name: '_ConfirmationRequestStore.setEffectiveDate');
    try {
      return super.setEffectiveDate(effectiveDate);
    } finally {
      _$_ConfirmationRequestStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFunding(FundingStore funding) {
    final _$actionInfo = _$_ConfirmationRequestStoreActionController.startAction(name: '_ConfirmationRequestStore.setFunding');
    try {
      return super.setFunding(funding);
    } finally {
      _$_ConfirmationRequestStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setManager(ManagerStore manager) {
    final _$actionInfo = _$_ConfirmationRequestStoreActionController.startAction(name: '_ConfirmationRequestStore.setManager');
    try {
      return super.setManager(manager);
    } finally {
      _$_ConfirmationRequestStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(ConfirmationRequestStore storeToClone) {
    final _$actionInfo = _$_ConfirmationRequestStoreActionController.startAction(name: '_ConfirmationRequestStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_ConfirmationRequestStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
comment: ${comment},
effectiveDate: ${effectiveDate},
funding: ${funding},
manager: ${manager}
    ''';
  }
}

mixin _$FundingStore on _FundingStore, Store {
  final _$internal__updatableAtom = Atom(name: '_FundingStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_FundingStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$amountAtom = Atom(name: '_FundingStore.amount');

  @override
  double get amount {
    _$amountAtom.reportRead();
    return super.amount;
  }

  @override
  set amount(double value) {
    _$amountAtom.reportWrite(value, super.amount, () {
      super.amount = value;
    });
  }

  final _$source_Atom = Atom(name: '_FundingStore.source_');

  @override
  String get source_ {
    _$source_Atom.reportRead();
    return super.source_;
  }

  @override
  set source_(String value) {
    _$source_Atom.reportWrite(value, super.source_, () {
      super.source_ = value;
    });
  }

  final _$_FundingStoreActionController = ActionController(name: '_FundingStore');

  @override
  void setAmount(double amount) {
    final _$actionInfo = _$_FundingStoreActionController.startAction(name: '_FundingStore.setAmount');
    try {
      return super.setAmount(amount);
    } finally {
      _$_FundingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSource(String source_) {
    final _$actionInfo = _$_FundingStoreActionController.startAction(name: '_FundingStore.setSource');
    try {
      return super.setSource(source_);
    } finally {
      _$_FundingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(FundingStore storeToClone) {
    final _$actionInfo = _$_FundingStoreActionController.startAction(name: '_FundingStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_FundingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
amount: ${amount},
source_: ${source_}
    ''';
  }
}

mixin _$ManagerStore on _ManagerStore, Store {
  final _$internal__updatableAtom = Atom(name: '_ManagerStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_ManagerStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$emailAtom = Atom(name: '_ManagerStore.email');

  @override
  String get email {
    _$emailAtom.reportRead();
    return super.email;
  }

  @override
  set email(String value) {
    _$emailAtom.reportWrite(value, super.email, () {
      super.email = value;
    });
  }

  final _$nameAtom = Atom(name: '_ManagerStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$_ManagerStoreActionController = ActionController(name: '_ManagerStore');

  @override
  void setEmail(String email) {
    final _$actionInfo = _$_ManagerStoreActionController.startAction(name: '_ManagerStore.setEmail');
    try {
      return super.setEmail(email);
    } finally {
      _$_ManagerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_ManagerStoreActionController.startAction(name: '_ManagerStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_ManagerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(ManagerStore storeToClone) {
    final _$actionInfo = _$_ManagerStoreActionController.startAction(name: '_ManagerStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_ManagerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
email: ${email},
name: ${name}
    ''';
  }
}

mixin _$MessageStore on _MessageStore, Store {
  final _$internal__updatableAtom = Atom(name: '_MessageStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_MessageStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$costsAtom = Atom(name: '_MessageStore.costs');

  @override
  double get costs {
    _$costsAtom.reportRead();
    return super.costs;
  }

  @override
  set costs(double value) {
    _$costsAtom.reportWrite(value, super.costs, () {
      super.costs = value;
    });
  }

  final _$effectiveDateAtom = Atom(name: '_MessageStore.effectiveDate');

  @override
  DateTime get effectiveDate {
    _$effectiveDateAtom.reportRead();
    return super.effectiveDate;
  }

  @override
  set effectiveDate(DateTime value) {
    _$effectiveDateAtom.reportWrite(value, super.effectiveDate, () {
      super.effectiveDate = value;
    });
  }

  final _$messageAtom = Atom(name: '_MessageStore.message');

  @override
  String get message {
    _$messageAtom.reportRead();
    return super.message;
  }

  @override
  set message(String value) {
    _$messageAtom.reportWrite(value, super.message, () {
      super.message = value;
    });
  }

  final _$numberOfUsersAtom = Atom(name: '_MessageStore.numberOfUsers');

  @override
  int get numberOfUsers {
    _$numberOfUsersAtom.reportRead();
    return super.numberOfUsers;
  }

  @override
  set numberOfUsers(int value) {
    _$numberOfUsersAtom.reportWrite(value, super.numberOfUsers, () {
      super.numberOfUsers = value;
    });
  }

  final _$allManagersAtom = Atom(name: '_MessageStore.allManagers');

  @override
  ObservableList<ManagerStore> get allManagers {
    _$allManagersAtom.reportRead();
    return super.allManagers;
  }

  @override
  set allManagers(ObservableList<ManagerStore> value) {
    _$allManagersAtom.reportWrite(value, super.allManagers, () {
      super.allManagers = value;
    });
  }

  final _$assistantsAtom = Atom(name: '_MessageStore.assistants');

  @override
  ObservableList<ManagerStore> get assistants {
    _$assistantsAtom.reportRead();
    return super.assistants;
  }

  @override
  set assistants(ObservableList<ManagerStore> value) {
    _$assistantsAtom.reportWrite(value, super.assistants, () {
      super.assistants = value;
    });
  }

  final _$managerAtom = Atom(name: '_MessageStore.manager');

  @override
  ManagerStore get manager {
    _$managerAtom.reportRead();
    return super.manager;
  }

  @override
  set manager(ManagerStore value) {
    _$managerAtom.reportWrite(value, super.manager, () {
      super.manager = value;
    });
  }

  final _$_MessageStoreActionController = ActionController(name: '_MessageStore');

  @override
  void setCosts(double costs) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setCosts');
    try {
      return super.setCosts(costs);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEffectiveDate(DateTime effectiveDate) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setEffectiveDate');
    try {
      return super.setEffectiveDate(effectiveDate);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMessage(String message) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setMessage');
    try {
      return super.setMessage(message);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNumberOfUsers(int numberOfUsers) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setNumberOfUsers');
    try {
      return super.setNumberOfUsers(numberOfUsers);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setAllManagers(List<ManagerStore> allManagers) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setAllManagers');
    try {
      return super.setAllManagers(allManagers);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setAssistants(List<ManagerStore> assistants) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setAssistants');
    try {
      return super.setAssistants(assistants);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setManager(ManagerStore manager) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.setManager');
    try {
      return super.setManager(manager);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(MessageStore storeToClone) {
    final _$actionInfo = _$_MessageStoreActionController.startAction(name: '_MessageStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_MessageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
costs: ${costs},
effectiveDate: ${effectiveDate},
message: ${message},
numberOfUsers: ${numberOfUsers},
allManagers: ${allManagers},
assistants: ${assistants},
manager: ${manager}
    ''';
  }
}
