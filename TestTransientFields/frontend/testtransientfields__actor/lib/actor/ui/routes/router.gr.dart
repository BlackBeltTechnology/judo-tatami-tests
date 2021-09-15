// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../store/package.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

class Routes {
  static const String actorCampaignsTablePage = '/testtransientfields-actor-campaigns-table';
  static const String _actorCampaignsViewPage = '/testtransientfields-actor-campaigns-view/:id';
  static String actorCampaignsViewPage({@required dynamic id}) => '/testtransientfields-actor-campaigns-view/$id';
  static const String actorManagersTablePage = '/testtransientfields-actor-managers-table';
  static const String _actorManagersViewPage = '/testtransientfields-actor-managers-view/:id';
  static String actorManagersViewPage({@required dynamic id}) => '/testtransientfields-actor-managers-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorCampaignsCreatePage = '/testtransientfields-actor-campaigns-create';
  static const String actorCampaignsUpdatePage = '/testtransientfields-actor-campaigns-edit';
  static const String campaignCalculateMessageOperationInputPage = '/testtransientfields-campaign-calculatemessage-input';
  static const String campaignCalculateMessageOperationOutputPage = '/testtransientfields-campaign-calculatemessage-output';
  static const String campaignConfirmationRequestsViewPage = '/testtransientfields-campaign-confirmationrequests-view';
  static const String campaignFutureRequestsUpdatePage = '/testtransientfields-campaign-futurerequests-edit';
  static const String campaignFutureRequestsViewPage = '/testtransientfields-campaign-futurerequests-view';
  static const String campaignMessageViewPage = '/testtransientfields-campaign-message-view';
  static const String campaignMessagesViewPage = '/testtransientfields-campaign-messages-view';
  static const String campaignSubmitRequestOperationInputPage = '/testtransientfields-campaign-submitrequest-input';
  static const String campaignSubmitRequestOperationOutputPage = '/testtransientfields-campaign-submitrequest-output';
  static const String confirmationRequestFundingViewPage = '/testtransientfields-confirmationrequest-funding-view';
  static const String confirmationRequestManagerCreatePage = '/testtransientfields-confirmationrequest-manager-create';
  static const String confirmationRequestManagerUpdatePage = '/testtransientfields-confirmationrequest-manager-edit';
  static const String confirmationRequestManagerViewPage = '/testtransientfields-confirmationrequest-manager-view';
  static const String messageAllManagersUpdatePage = '/testtransientfields-message-allmanagers-edit';
  static const String messageAllManagersViewPage = '/testtransientfields-message-allmanagers-view';
  static const String messageAssistantsViewPage = '/testtransientfields-message-assistants-view';
  static const String messageManagerViewPage = '/testtransientfields-message-manager-view';
  static const String testTransientFieldsActorSettingsPage = '/test-transient-fields-actor-settings-page';
  static const String testTransientFieldsActorErrorPage = '/test-transient-fields-actor-error-page';
  static const String testTransientFieldsActorBlankPage = '/test-transient-fields-actor-blank-page';
  static const all = <String>{
    actorCampaignsTablePage,
    _actorCampaignsViewPage,
    actorManagersTablePage,
    _actorManagersViewPage,
    actorDashboardPage,
    actorCampaignsCreatePage,
    actorCampaignsUpdatePage,
    campaignCalculateMessageOperationInputPage,
    campaignCalculateMessageOperationOutputPage,
    campaignConfirmationRequestsViewPage,
    campaignFutureRequestsUpdatePage,
    campaignFutureRequestsViewPage,
    campaignMessageViewPage,
    campaignMessagesViewPage,
    campaignSubmitRequestOperationInputPage,
    campaignSubmitRequestOperationOutputPage,
    confirmationRequestFundingViewPage,
    confirmationRequestManagerCreatePage,
    confirmationRequestManagerUpdatePage,
    confirmationRequestManagerViewPage,
    messageAllManagersUpdatePage,
    messageAllManagersViewPage,
    messageAssistantsViewPage,
    messageManagerViewPage,
    testTransientFieldsActorSettingsPage,
    testTransientFieldsActorErrorPage,
    testTransientFieldsActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorCampaignsTablePage, page: ActorCampaignsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorCampaignsViewPage, page: ActorCampaignsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorManagersTablePage, page: ActorManagersTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorManagersViewPage, page: ActorManagersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorCampaignsCreatePage, page: ActorCampaignsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorCampaignsUpdatePage, page: ActorCampaignsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.campaignCalculateMessageOperationInputPage, page: CampaignCalculateMessageOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignCalculateMessageOperationOutputPage, page: CampaignCalculateMessageOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignConfirmationRequestsViewPage, page: CampaignConfirmationRequestsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignFutureRequestsUpdatePage, page: CampaignFutureRequestsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.campaignFutureRequestsViewPage, page: CampaignFutureRequestsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignMessageViewPage, page: CampaignMessageViewPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignMessagesViewPage, page: CampaignMessagesViewPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignSubmitRequestOperationInputPage, page: CampaignSubmitRequestOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.campaignSubmitRequestOperationOutputPage, page: CampaignSubmitRequestOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.confirmationRequestFundingViewPage, page: ConfirmationRequestFundingViewPage, guards: [AuthGuard]),
    RouteDef(Routes.confirmationRequestManagerCreatePage, page: ConfirmationRequestManagerCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.confirmationRequestManagerUpdatePage, page: ConfirmationRequestManagerUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.confirmationRequestManagerViewPage, page: ConfirmationRequestManagerViewPage, guards: [AuthGuard]),
    RouteDef(Routes.messageAllManagersUpdatePage, page: MessageAllManagersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.messageAllManagersViewPage, page: MessageAllManagersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.messageAssistantsViewPage, page: MessageAssistantsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.messageManagerViewPage, page: MessageManagerViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTransientFieldsActorSettingsPage, page: TestTransientFieldsActorSettingsPage),
    RouteDef(Routes.testTransientFieldsActorErrorPage, page: TestTransientFieldsActorErrorPage),
    RouteDef(Routes.testTransientFieldsActorBlankPage, page: TestTransientFieldsActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorCampaignsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorCampaignsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCampaignsViewPage: (data) {
      final args = data.getArgs<ActorCampaignsViewPageArguments>(
        orElse: () => ActorCampaignsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorCampaignsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorManagersTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorManagersTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorManagersViewPage: (data) {
      final args = data.getArgs<ActorManagersViewPageArguments>(
        orElse: () => ActorManagersViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorManagersViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDashboardPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDashboardPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCampaignsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorCampaignsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCampaignsUpdatePage: (data) {
      final args = data.getArgs<ActorCampaignsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorCampaignsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignCalculateMessageOperationInputPage: (data) {
      final args = data.getArgs<CampaignCalculateMessageOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignCalculateMessageOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignCalculateMessageOperationOutputPage: (data) {
      final args = data.getArgs<CampaignCalculateMessageOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignCalculateMessageOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignConfirmationRequestsViewPage: (data) {
      final args = data.getArgs<CampaignConfirmationRequestsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignConfirmationRequestsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignFutureRequestsUpdatePage: (data) {
      final args = data.getArgs<CampaignFutureRequestsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignFutureRequestsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignFutureRequestsViewPage: (data) {
      final args = data.getArgs<CampaignFutureRequestsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignFutureRequestsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignMessageViewPage: (data) {
      final args = data.getArgs<CampaignMessageViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignMessageViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignMessagesViewPage: (data) {
      final args = data.getArgs<CampaignMessagesViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignMessagesViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignSubmitRequestOperationInputPage: (data) {
      final args = data.getArgs<CampaignSubmitRequestOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignSubmitRequestOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CampaignSubmitRequestOperationOutputPage: (data) {
      final args = data.getArgs<CampaignSubmitRequestOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CampaignSubmitRequestOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ConfirmationRequestFundingViewPage: (data) {
      final args = data.getArgs<ConfirmationRequestFundingViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ConfirmationRequestFundingViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ConfirmationRequestManagerCreatePage: (data) {
      final args = data.getArgs<ConfirmationRequestManagerCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ConfirmationRequestManagerCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ConfirmationRequestManagerUpdatePage: (data) {
      final args = data.getArgs<ConfirmationRequestManagerUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ConfirmationRequestManagerUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ConfirmationRequestManagerViewPage: (data) {
      final args = data.getArgs<ConfirmationRequestManagerViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ConfirmationRequestManagerViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    MessageAllManagersUpdatePage: (data) {
      final args = data.getArgs<MessageAllManagersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => MessageAllManagersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    MessageAllManagersViewPage: (data) {
      final args = data.getArgs<MessageAllManagersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => MessageAllManagersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    MessageAssistantsViewPage: (data) {
      final args = data.getArgs<MessageAssistantsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => MessageAssistantsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    MessageManagerViewPage: (data) {
      final args = data.getArgs<MessageManagerViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => MessageManagerViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTransientFieldsActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTransientFieldsActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTransientFieldsActorErrorPage: (data) {
      final args = data.getArgs<TestTransientFieldsActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTransientFieldsActorErrorPage(
          errorCode: args.errorCode,
          errorMessage: args.errorMessage,
          errorDescription: args.errorDescription,
          stackTrace: args.stackTrace,
          icon: args.icon,
          title: args.title,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTransientFieldsActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTransientFieldsActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorCampaignsViewPage arguments holder class
class ActorCampaignsViewPageArguments {
  final Key key;
  ActorCampaignsViewPageArguments({this.key});
}

/// ActorManagersViewPage arguments holder class
class ActorManagersViewPageArguments {
  final Key key;
  ActorManagersViewPageArguments({this.key});
}

/// ActorCampaignsUpdatePage arguments holder class
class ActorCampaignsUpdatePageArguments {
  final Key key;
  final CampaignStore targetStore;
  ActorCampaignsUpdatePageArguments({this.key, @required this.targetStore});
}

/// CampaignCalculateMessageOperationInputPage arguments holder class
class CampaignCalculateMessageOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  CampaignCalculateMessageOperationInputPageArguments({this.key, @required this.operationCall});
}

/// CampaignCalculateMessageOperationOutputPage arguments holder class
class CampaignCalculateMessageOperationOutputPageArguments {
  final Key key;
  final MessageStore targetStore;
  CampaignCalculateMessageOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// CampaignConfirmationRequestsViewPage arguments holder class
class CampaignConfirmationRequestsViewPageArguments {
  final Key key;
  final ConfirmationRequestStore targetStore;
  final CampaignStore ownerStore;
  CampaignConfirmationRequestsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CampaignFutureRequestsUpdatePage arguments holder class
class CampaignFutureRequestsUpdatePageArguments {
  final Key key;
  final ConfirmationRequestStore targetStore;
  CampaignFutureRequestsUpdatePageArguments({this.key, @required this.targetStore});
}

/// CampaignFutureRequestsViewPage arguments holder class
class CampaignFutureRequestsViewPageArguments {
  final Key key;
  final ConfirmationRequestStore targetStore;
  final CampaignStore ownerStore;
  CampaignFutureRequestsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CampaignMessageViewPage arguments holder class
class CampaignMessageViewPageArguments {
  final Key key;
  final MessageStore targetStore;
  final CampaignStore ownerStore;
  CampaignMessageViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CampaignMessagesViewPage arguments holder class
class CampaignMessagesViewPageArguments {
  final Key key;
  final MessageStore targetStore;
  final CampaignStore ownerStore;
  CampaignMessagesViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CampaignSubmitRequestOperationInputPage arguments holder class
class CampaignSubmitRequestOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  CampaignSubmitRequestOperationInputPageArguments({this.key, @required this.operationCall});
}

/// CampaignSubmitRequestOperationOutputPage arguments holder class
class CampaignSubmitRequestOperationOutputPageArguments {
  final Key key;
  final ConfirmationRequestStore targetStore;
  CampaignSubmitRequestOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// ConfirmationRequestFundingViewPage arguments holder class
class ConfirmationRequestFundingViewPageArguments {
  final Key key;
  final FundingStore targetStore;
  final ConfirmationRequestStore ownerStore;
  ConfirmationRequestFundingViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// ConfirmationRequestManagerCreatePage arguments holder class
class ConfirmationRequestManagerCreatePageArguments {
  final Key key;
  final ConfirmationRequestStore ownerStore;
  ConfirmationRequestManagerCreatePageArguments({this.key, @required this.ownerStore});
}

/// ConfirmationRequestManagerUpdatePage arguments holder class
class ConfirmationRequestManagerUpdatePageArguments {
  final Key key;
  final ManagerStore targetStore;
  ConfirmationRequestManagerUpdatePageArguments({this.key, @required this.targetStore});
}

/// ConfirmationRequestManagerViewPage arguments holder class
class ConfirmationRequestManagerViewPageArguments {
  final Key key;
  final ManagerStore targetStore;
  final ConfirmationRequestStore ownerStore;
  ConfirmationRequestManagerViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// MessageAllManagersUpdatePage arguments holder class
class MessageAllManagersUpdatePageArguments {
  final Key key;
  final ManagerStore targetStore;
  MessageAllManagersUpdatePageArguments({this.key, @required this.targetStore});
}

/// MessageAllManagersViewPage arguments holder class
class MessageAllManagersViewPageArguments {
  final Key key;
  final ManagerStore targetStore;
  final MessageStore ownerStore;
  MessageAllManagersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// MessageAssistantsViewPage arguments holder class
class MessageAssistantsViewPageArguments {
  final Key key;
  final ManagerStore targetStore;
  final MessageStore ownerStore;
  MessageAssistantsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// MessageManagerViewPage arguments holder class
class MessageManagerViewPageArguments {
  final Key key;
  final ManagerStore targetStore;
  final MessageStore ownerStore;
  MessageManagerViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestTransientFieldsActorErrorPage arguments holder class
class TestTransientFieldsActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  TestTransientFieldsActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
