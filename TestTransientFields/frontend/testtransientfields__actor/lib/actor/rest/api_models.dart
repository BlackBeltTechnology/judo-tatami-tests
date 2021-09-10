part of actor.rest;

/// Meta
class JudoMetaData {
  List<JudoMetaDataSecurity> security = [];
  JudoMetaData();

  @override
  String toString() {
    return 'JudoMetaData[security=$security]';
  }

  fromJson(Map<String, dynamic> json) {
    if (json == null) return;

    {
      final _jsonData = json[r'security'];
      security = (_jsonData == null)
          ? null
          : ((dynamic data) {
              return JudoMetaDataSecurity.listFromJson(data);
            }(_jsonData));
    }
  }

  JudoMetaData.fromJson(Map<String, dynamic> json) {
    fromJson(json);
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (security != null) {
      json[r'security'] = security.map((v) => v.toJson()).toList();
    } else {
      json[r'security'] = null;
    }
    return json;
  }

  static List<JudoMetaData> listFromJson(List<dynamic> json) {
    return json == null ? <JudoMetaData>[] : json.map((value) => JudoMetaData.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is JudoMetaData && runtimeType == other.runtimeType) {
      return const ListEquality().equals(security, other.security);
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (security != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(security);
    }

    return hashCode;
  }

  JudoMetaData copyWith({List<JudoMetaDataSecurity> security}) {
    JudoMetaData copy = JudoMetaData();
    security ??= this.security;

    copy.security = (security == null)
        ? null
        : ((data) {
            return (data as List<JudoMetaDataSecurity>).map((data) => data.copyWith()).toList();
          }(security));

    return copy;
  }
}

class JudoMetaDataSecurity {
  String tokenEndpoint;

  String clientId;

  String openIdConfigurationUrl;

  String authEndpoint;

  String logoutEndpoint;

  String name;

  String defaultScopes;

  String clientBaseUrl;

  String issuer;
  JudoMetaDataSecurity();

  @override
  String toString() {
    return 'JudoMetaDataSecurity[tokenEndpoint=$tokenEndpoint, clientId=$clientId, openIdConfigurationUrl=$openIdConfigurationUrl, authEndpoint=$authEndpoint, logoutEndpoint=$logoutEndpoint, name=$name, defaultScopes=$defaultScopes, clientBaseUrl=$clientBaseUrl, issuer=$issuer, ]';
  }

  fromJson(Map<String, dynamic> json) {
    if (json == null) return;
    tokenEndpoint = (json[r'tokenEndpoint'] == null) ? null : (json[r'tokenEndpoint'] as String);
    clientId = (json[r'clientId'] == null) ? null : (json[r'clientId'] as String);
    openIdConfigurationUrl = (json[r'openIdConfigurationUrl'] == null) ? null : (json[r'openIdConfigurationUrl'] as String);
    authEndpoint = (json[r'authEndpoint'] == null) ? null : (json[r'authEndpoint'] as String);
    logoutEndpoint = (json[r'logoutEndpoint'] == null) ? null : (json[r'logoutEndpoint'] as String);
    name = (json[r'name'] == null) ? null : (json[r'name'] as String);
    defaultScopes = (json[r'defaultScopes'] == null) ? null : (json[r'defaultScopes'] as String);
    clientBaseUrl = (json[r'clientBaseUrl'] == null) ? null : (json[r'clientBaseUrl'] as String);
    issuer = (json[r'issuer'] == null) ? null : (json[r'issuer'] as String);
  }

  JudoMetaDataSecurity.fromJson(Map<String, dynamic> json) {
    fromJson(json);
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'tokenEndpoint'] = tokenEndpoint;
    json[r'clientId'] = clientId;
    json[r'openIdConfigurationUrl'] = openIdConfigurationUrl;
    json[r'authEndpoint'] = authEndpoint;
    json[r'logoutEndpoint'] = logoutEndpoint;
    json[r'name'] = name;
    json[r'defaultScopes'] = defaultScopes;
    json[r'clientBaseUrl'] = clientBaseUrl;
    json[r'issuer'] = issuer;
    return json;
  }

  static List<JudoMetaDataSecurity> listFromJson(List<dynamic> json) {
    return json == null ? <JudoMetaDataSecurity>[] : json.map((value) => JudoMetaDataSecurity.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is JudoMetaDataSecurity && runtimeType == other.runtimeType) {
      return tokenEndpoint == other.tokenEndpoint &&
          clientId == other.clientId &&
          openIdConfigurationUrl == other.openIdConfigurationUrl &&
          authEndpoint == other.authEndpoint &&
          logoutEndpoint == other.logoutEndpoint &&
          name == other.name &&
          defaultScopes == other.defaultScopes &&
          clientBaseUrl == other.clientBaseUrl &&
          issuer == other.issuer;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (tokenEndpoint != null) {
      hashCode = hashCode * 31 + tokenEndpoint.hashCode;
    }

    if (clientId != null) {
      hashCode = hashCode * 31 + clientId.hashCode;
    }

    if (openIdConfigurationUrl != null) {
      hashCode = hashCode * 31 + openIdConfigurationUrl.hashCode;
    }

    if (authEndpoint != null) {
      hashCode = hashCode * 31 + authEndpoint.hashCode;
    }

    if (logoutEndpoint != null) {
      hashCode = hashCode * 31 + logoutEndpoint.hashCode;
    }

    if (name != null) {
      hashCode = hashCode * 31 + name.hashCode;
    }

    if (defaultScopes != null) {
      hashCode = hashCode * 31 + defaultScopes.hashCode;
    }

    if (clientBaseUrl != null) {
      hashCode = hashCode * 31 + clientBaseUrl.hashCode;
    }

    if (issuer != null) {
      hashCode = hashCode * 31 + issuer.hashCode;
    }

    return hashCode;
  }

  JudoMetaDataSecurity copyWith({
    String tokenEndpoint,
    String clientId,
    String openIdConfigurationUrl,
    String authEndpoint,
    String logoutEndpoint,
    String name,
    String defaultScopes,
    String clientBaseUrl,
    String issuer,
  }) {
    JudoMetaDataSecurity copy = JudoMetaDataSecurity();
    tokenEndpoint ??= this.tokenEndpoint;
    clientId ??= this.clientId;
    openIdConfigurationUrl ??= this.openIdConfigurationUrl;
    authEndpoint ??= this.authEndpoint;
    logoutEndpoint ??= this.logoutEndpoint;
    name ??= this.name;
    defaultScopes ??= this.defaultScopes;
    clientBaseUrl ??= this.clientBaseUrl;
    issuer ??= this.issuer;

    copy.tokenEndpoint = tokenEndpoint;
    copy.clientId = clientId;
    copy.openIdConfigurationUrl = openIdConfigurationUrl;
    copy.authEndpoint = authEndpoint;
    copy.logoutEndpoint = logoutEndpoint;
    copy.name = name;
    copy.defaultScopes = defaultScopes;
    copy.clientBaseUrl = clientBaseUrl;
    copy.issuer = issuer;

    return copy;
  }
}

/// Query Customizer
class TestTransientFieldsExtensionQueryCustomizerCampaign extends RestSerializable {
  String mask;
  TestTransientFieldsExtensionSeekCampaign seek;
  List<TestTransientFieldsExtensionOrderingTypeCampaign> orderBy = [];
  List<TestTransientFieldsExtensionFilterByDate> finishDate = [];
  List<TestTransientFieldsExtensionFilterByDate> startDate = [];
  List<TestTransientFieldsExtensionFilterByString> title = [];

  TestTransientFieldsExtensionQueryCustomizerCampaign();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionQueryCustomizerCampaign[mask=$mask,seek=$seek,orderBy=$orderBy,,finishDate=$finishDate,startDate=$startDate,title=$title]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTransientFieldsExtensionSeekCampaign.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTransientFieldsExtensionOrderingTypeCampaign.listFromJson(json[r'_orderBy']);
    finishDate = json[r'finishDate'] == null ? null : TestTransientFieldsExtensionFilterByDate.listFromJson(json[r'finishDate']);
    startDate = json[r'startDate'] == null ? null : TestTransientFieldsExtensionFilterByDate.listFromJson(json[r'startDate']);
    title = json[r'title'] == null ? null : TestTransientFieldsExtensionFilterByString.listFromJson(json[r'title']);
  }

  TestTransientFieldsExtensionQueryCustomizerCampaign.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'finishDate'] = finishDate != null ? finishDate.map((v) => v.toJson()).toList() : null;
    json[r'startDate'] = startDate != null ? startDate.map((v) => v.toJson()).toList() : null;
    json[r'title'] = title != null ? title.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionQueryCustomizerCampaign> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionQueryCustomizerCampaign>[]
        : json.map((value) => TestTransientFieldsExtensionQueryCustomizerCampaign.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionQueryCustomizerCampaign && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(finishDate, other.finishDate) &&
          const ListEquality().equals(startDate, other.startDate) &&
          const ListEquality().equals(title, other.title);
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (seek != null) {
      hashCode = hashCode * 31 + seek.hashCode;
    }
    if (orderBy != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(orderBy);
    }
    if (mask != null) {
      hashCode = hashCode * 31 + mask.hashCode;
    }
    if (finishDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(finishDate);
    }
    if (startDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(startDate);
    }
    if (title != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(title);
    }

    return hashCode;
  }

  TestTransientFieldsExtensionQueryCustomizerCampaign copyWith({
    String mask,
    TestTransientFieldsExtensionSeekCampaign seek,
    List<TestTransientFieldsExtensionOrderingTypeCampaign> orderBy,
    List<TestTransientFieldsExtensionFilterByDate> finishDate,
    List<TestTransientFieldsExtensionFilterByDate> startDate,
    List<TestTransientFieldsExtensionFilterByString> title,
  }) {
    TestTransientFieldsExtensionQueryCustomizerCampaign copy = TestTransientFieldsExtensionQueryCustomizerCampaign();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    finishDate ??= this.finishDate;
    startDate ??= this.startDate;
    title ??= this.title;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionOrderingTypeCampaign>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.finishDate = (finishDate == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(finishDate));
    copy.startDate = (startDate == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(startDate));
    copy.title = (title == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(title));

    return copy;
  }
}

class TestTransientFieldsExtensionSeekCampaign extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTransientFieldsExtensionSeekCampaign();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionSeekCampaign[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTransientFieldsExtensionSeekCampaign.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'lastItem'] = lastItem;
    json[r'limit'] = limit;
    json[r'reverse'] = reverse;
    return json;
  }

  static List<TestTransientFieldsExtensionSeekCampaign> listFromJson(List<dynamic> json) {
    return json == null ? <TestTransientFieldsExtensionSeekCampaign>[] : json.map((value) => TestTransientFieldsExtensionSeekCampaign.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionSeekCampaign && runtimeType == other.runtimeType) {
      return lastItem == other.lastItem && limit == other.limit && reverse == other.reverse;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (lastItem != null) {
      hashCode = hashCode * 31 + lastItem.hashCode;
    }

    if (limit != null) {
      hashCode = hashCode * 31 + limit.hashCode;
    }

    if (reverse != null) {
      hashCode = hashCode * 31 + reverse.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionSeekCampaign copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTransientFieldsExtensionSeekCampaign copy = TestTransientFieldsExtensionSeekCampaign();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTransientFieldsExtensionOrderingTypeCampaign extends RestSerializable {
  TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum attribute;
  bool descending;

  TestTransientFieldsExtensionOrderingTypeCampaign();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionOrderingTypeCampaign[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTransientFieldsExtensionOrderingTypeCampaign.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTransientFieldsExtensionOrderingTypeCampaign> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionOrderingTypeCampaign>[]
        : json.map((value) => TestTransientFieldsExtensionOrderingTypeCampaign.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionOrderingTypeCampaign && runtimeType == other.runtimeType) {
      return attribute == other.attribute && descending == other.descending;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (attribute != null) {
      hashCode = hashCode * 31 + attribute.hashCode;
    }

    if (descending != null) {
      hashCode = hashCode * 31 + descending.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionOrderingTypeCampaign copyWith({
    TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum attribute,
    bool descending,
  }) {
    TestTransientFieldsExtensionOrderingTypeCampaign copy = TestTransientFieldsExtensionOrderingTypeCampaign();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum {
  description,
  finishDate,
  startDate,
  title,
}

extension TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnumExtension on TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum {
  static Map<String, TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum> fromMap = {
    'description': TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.description,
    'finishDate': TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.finishDate,
    'startDate': TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.startDate,
    'title': TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.title,
  };
  static Map<TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum, String> toMap = {
    TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.description: 'description',
    TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.finishDate: 'finishDate',
    TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.startDate: 'startDate',
    TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.title: 'title',
  };

  String toJson() => toMap[this];

  static TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum copyWith(TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum instance) =>
      instance;
}

class TestTransientFieldsExtensionQueryCustomizerConfirmationRequest extends RestSerializable {
  String mask;
  TestTransientFieldsExtensionSeekConfirmationRequest seek;
  List<TestTransientFieldsExtensionOrderingTypeConfirmationRequest> orderBy = [];
  List<TestTransientFieldsExtensionFilterByDate> effectiveDate = [];

  TestTransientFieldsExtensionQueryCustomizerConfirmationRequest();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionQueryCustomizerConfirmationRequest[mask=$mask,seek=$seek,orderBy=$orderBy,,effectiveDate=$effectiveDate]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTransientFieldsExtensionSeekConfirmationRequest.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTransientFieldsExtensionOrderingTypeConfirmationRequest.listFromJson(json[r'_orderBy']);
    effectiveDate = json[r'effectiveDate'] == null ? null : TestTransientFieldsExtensionFilterByDate.listFromJson(json[r'effectiveDate']);
  }

  TestTransientFieldsExtensionQueryCustomizerConfirmationRequest.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'effectiveDate'] = effectiveDate != null ? effectiveDate.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionQueryCustomizerConfirmationRequest> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionQueryCustomizerConfirmationRequest>[]
        : json.map((value) => TestTransientFieldsExtensionQueryCustomizerConfirmationRequest.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionQueryCustomizerConfirmationRequest && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(effectiveDate, other.effectiveDate);
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (seek != null) {
      hashCode = hashCode * 31 + seek.hashCode;
    }
    if (orderBy != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(orderBy);
    }
    if (mask != null) {
      hashCode = hashCode * 31 + mask.hashCode;
    }
    if (effectiveDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(effectiveDate);
    }

    return hashCode;
  }

  TestTransientFieldsExtensionQueryCustomizerConfirmationRequest copyWith({
    String mask,
    TestTransientFieldsExtensionSeekConfirmationRequest seek,
    List<TestTransientFieldsExtensionOrderingTypeConfirmationRequest> orderBy,
    List<TestTransientFieldsExtensionFilterByDate> effectiveDate,
  }) {
    TestTransientFieldsExtensionQueryCustomizerConfirmationRequest copy = TestTransientFieldsExtensionQueryCustomizerConfirmationRequest();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    effectiveDate ??= this.effectiveDate;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionOrderingTypeConfirmationRequest>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.effectiveDate = (effectiveDate == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(effectiveDate));

    return copy;
  }
}

class TestTransientFieldsExtensionSeekConfirmationRequest extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTransientFieldsExtensionSeekConfirmationRequest();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionSeekConfirmationRequest[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTransientFieldsExtensionSeekConfirmationRequest.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'lastItem'] = lastItem;
    json[r'limit'] = limit;
    json[r'reverse'] = reverse;
    return json;
  }

  static List<TestTransientFieldsExtensionSeekConfirmationRequest> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionSeekConfirmationRequest>[]
        : json.map((value) => TestTransientFieldsExtensionSeekConfirmationRequest.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionSeekConfirmationRequest && runtimeType == other.runtimeType) {
      return lastItem == other.lastItem && limit == other.limit && reverse == other.reverse;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (lastItem != null) {
      hashCode = hashCode * 31 + lastItem.hashCode;
    }

    if (limit != null) {
      hashCode = hashCode * 31 + limit.hashCode;
    }

    if (reverse != null) {
      hashCode = hashCode * 31 + reverse.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionSeekConfirmationRequest copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTransientFieldsExtensionSeekConfirmationRequest copy = TestTransientFieldsExtensionSeekConfirmationRequest();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTransientFieldsExtensionOrderingTypeConfirmationRequest extends RestSerializable {
  TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum attribute;
  bool descending;

  TestTransientFieldsExtensionOrderingTypeConfirmationRequest();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionOrderingTypeConfirmationRequest[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute =
        (json[r'attribute'] == null) ? null : TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTransientFieldsExtensionOrderingTypeConfirmationRequest.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTransientFieldsExtensionOrderingTypeConfirmationRequest> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionOrderingTypeConfirmationRequest>[]
        : json.map((value) => TestTransientFieldsExtensionOrderingTypeConfirmationRequest.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionOrderingTypeConfirmationRequest && runtimeType == other.runtimeType) {
      return attribute == other.attribute && descending == other.descending;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (attribute != null) {
      hashCode = hashCode * 31 + attribute.hashCode;
    }

    if (descending != null) {
      hashCode = hashCode * 31 + descending.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionOrderingTypeConfirmationRequest copyWith({
    TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum attribute,
    bool descending,
  }) {
    TestTransientFieldsExtensionOrderingTypeConfirmationRequest copy = TestTransientFieldsExtensionOrderingTypeConfirmationRequest();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum {
  comment,
  effectiveDate,
}

extension TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnumExtension
    on TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum {
  static Map<String, TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum> fromMap = {
    'comment': TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.comment,
    'effectiveDate': TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.effectiveDate,
  };
  static Map<TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum, String> toMap = {
    TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.comment: 'comment',
    TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.effectiveDate: 'effectiveDate',
  };

  String toJson() => toMap[this];

  static TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum copyWith(
          TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum instance) =>
      instance;
}

class TestTransientFieldsExtensionQueryCustomizerFunding extends RestSerializable {
  String mask;
  TestTransientFieldsExtensionSeekFunding seek;

  TestTransientFieldsExtensionQueryCustomizerFunding();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionQueryCustomizerFunding[mask=$mask,seek=$seek,,]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTransientFieldsExtensionSeekFunding.fromJson(json[r'_seek']);
  }

  TestTransientFieldsExtensionQueryCustomizerFunding.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionQueryCustomizerFunding> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionQueryCustomizerFunding>[]
        : json.map((value) => TestTransientFieldsExtensionQueryCustomizerFunding.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionQueryCustomizerFunding && runtimeType == other.runtimeType) {
      return mask == other.mask && seek == other.seek;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (seek != null) {
      hashCode = hashCode * 31 + seek.hashCode;
    }
    if (mask != null) {
      hashCode = hashCode * 31 + mask.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionQueryCustomizerFunding copyWith({
    String mask,
    TestTransientFieldsExtensionSeekFunding seek,
  }) {
    TestTransientFieldsExtensionQueryCustomizerFunding copy = TestTransientFieldsExtensionQueryCustomizerFunding();
    seek ??= this.seek;
    mask ??= this.mask;

    copy.mask = mask;
    copy.seek = seek?.copyWith();

    return copy;
  }
}

class TestTransientFieldsExtensionSeekFunding extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTransientFieldsExtensionSeekFunding();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionSeekFunding[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTransientFieldsExtensionSeekFunding.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'lastItem'] = lastItem;
    json[r'limit'] = limit;
    json[r'reverse'] = reverse;
    return json;
  }

  static List<TestTransientFieldsExtensionSeekFunding> listFromJson(List<dynamic> json) {
    return json == null ? <TestTransientFieldsExtensionSeekFunding>[] : json.map((value) => TestTransientFieldsExtensionSeekFunding.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionSeekFunding && runtimeType == other.runtimeType) {
      return lastItem == other.lastItem && limit == other.limit && reverse == other.reverse;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (lastItem != null) {
      hashCode = hashCode * 31 + lastItem.hashCode;
    }

    if (limit != null) {
      hashCode = hashCode * 31 + limit.hashCode;
    }

    if (reverse != null) {
      hashCode = hashCode * 31 + reverse.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionSeekFunding copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTransientFieldsExtensionSeekFunding copy = TestTransientFieldsExtensionSeekFunding();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTransientFieldsExtensionQueryCustomizerManager extends RestSerializable {
  String mask;
  TestTransientFieldsExtensionSeekManager seek;
  List<TestTransientFieldsExtensionOrderingTypeManager> orderBy = [];
  List<TestTransientFieldsExtensionFilterByString> email = [];
  List<TestTransientFieldsExtensionFilterByString> name = [];

  TestTransientFieldsExtensionQueryCustomizerManager();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionQueryCustomizerManager[mask=$mask,seek=$seek,orderBy=$orderBy,email=$email,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTransientFieldsExtensionSeekManager.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTransientFieldsExtensionOrderingTypeManager.listFromJson(json[r'_orderBy']);
    email = json[r'email'] == null ? null : TestTransientFieldsExtensionFilterByString.listFromJson(json[r'email']);
    name = json[r'name'] == null ? null : TestTransientFieldsExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTransientFieldsExtensionQueryCustomizerManager.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'email'] = email != null ? email.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionQueryCustomizerManager> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionQueryCustomizerManager>[]
        : json.map((value) => TestTransientFieldsExtensionQueryCustomizerManager.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionQueryCustomizerManager && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(email, other.email) &&
          const ListEquality().equals(name, other.name);
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (seek != null) {
      hashCode = hashCode * 31 + seek.hashCode;
    }
    if (orderBy != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(orderBy);
    }
    if (mask != null) {
      hashCode = hashCode * 31 + mask.hashCode;
    }
    if (email != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(email);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }

    return hashCode;
  }

  TestTransientFieldsExtensionQueryCustomizerManager copyWith({
    String mask,
    TestTransientFieldsExtensionSeekManager seek,
    List<TestTransientFieldsExtensionOrderingTypeManager> orderBy,
    List<TestTransientFieldsExtensionFilterByString> email,
    List<TestTransientFieldsExtensionFilterByString> name,
  }) {
    TestTransientFieldsExtensionQueryCustomizerManager copy = TestTransientFieldsExtensionQueryCustomizerManager();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    email ??= this.email;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionOrderingTypeManager>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.email = (email == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(email));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTransientFieldsExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTransientFieldsExtensionSeekManager extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTransientFieldsExtensionSeekManager();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionSeekManager[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTransientFieldsExtensionSeekManager.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'lastItem'] = lastItem;
    json[r'limit'] = limit;
    json[r'reverse'] = reverse;
    return json;
  }

  static List<TestTransientFieldsExtensionSeekManager> listFromJson(List<dynamic> json) {
    return json == null ? <TestTransientFieldsExtensionSeekManager>[] : json.map((value) => TestTransientFieldsExtensionSeekManager.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionSeekManager && runtimeType == other.runtimeType) {
      return lastItem == other.lastItem && limit == other.limit && reverse == other.reverse;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (lastItem != null) {
      hashCode = hashCode * 31 + lastItem.hashCode;
    }

    if (limit != null) {
      hashCode = hashCode * 31 + limit.hashCode;
    }

    if (reverse != null) {
      hashCode = hashCode * 31 + reverse.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionSeekManager copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTransientFieldsExtensionSeekManager copy = TestTransientFieldsExtensionSeekManager();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTransientFieldsExtensionOrderingTypeManager extends RestSerializable {
  TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum attribute;
  bool descending;

  TestTransientFieldsExtensionOrderingTypeManager();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionOrderingTypeManager[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestTransientFieldsExtensionOrderingTypeManagerAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTransientFieldsExtensionOrderingTypeManager.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTransientFieldsExtensionOrderingTypeManager> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionOrderingTypeManager>[]
        : json.map((value) => TestTransientFieldsExtensionOrderingTypeManager.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionOrderingTypeManager && runtimeType == other.runtimeType) {
      return attribute == other.attribute && descending == other.descending;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (attribute != null) {
      hashCode = hashCode * 31 + attribute.hashCode;
    }

    if (descending != null) {
      hashCode = hashCode * 31 + descending.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionOrderingTypeManager copyWith({
    TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum attribute,
    bool descending,
  }) {
    TestTransientFieldsExtensionOrderingTypeManager copy = TestTransientFieldsExtensionOrderingTypeManager();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum {
  email,
  name,
}

extension TestTransientFieldsExtensionOrderingTypeManagerAttributeEnumExtension on TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum {
  static Map<String, TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum> fromMap = {
    'email': TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.email,
    'name': TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.name,
  };
  static Map<TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum, String> toMap = {
    TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.email: 'email',
    TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum copyWith(TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum instance) =>
      instance;
}

class TestTransientFieldsExtensionQueryCustomizerMessage extends RestSerializable {
  String mask;
  TestTransientFieldsExtensionSeekMessage seek;

  TestTransientFieldsExtensionQueryCustomizerMessage();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionQueryCustomizerMessage[mask=$mask,seek=$seek,,,,]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTransientFieldsExtensionSeekMessage.fromJson(json[r'_seek']);
  }

  TestTransientFieldsExtensionQueryCustomizerMessage.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionQueryCustomizerMessage> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionQueryCustomizerMessage>[]
        : json.map((value) => TestTransientFieldsExtensionQueryCustomizerMessage.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionQueryCustomizerMessage && runtimeType == other.runtimeType) {
      return mask == other.mask && seek == other.seek;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (seek != null) {
      hashCode = hashCode * 31 + seek.hashCode;
    }
    if (mask != null) {
      hashCode = hashCode * 31 + mask.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionQueryCustomizerMessage copyWith({
    String mask,
    TestTransientFieldsExtensionSeekMessage seek,
  }) {
    TestTransientFieldsExtensionQueryCustomizerMessage copy = TestTransientFieldsExtensionQueryCustomizerMessage();
    seek ??= this.seek;
    mask ??= this.mask;

    copy.mask = mask;
    copy.seek = seek?.copyWith();

    return copy;
  }
}

class TestTransientFieldsExtensionSeekMessage extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTransientFieldsExtensionSeekMessage();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionSeekMessage[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTransientFieldsExtensionSeekMessage.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'lastItem'] = lastItem;
    json[r'limit'] = limit;
    json[r'reverse'] = reverse;
    return json;
  }

  static List<TestTransientFieldsExtensionSeekMessage> listFromJson(List<dynamic> json) {
    return json == null ? <TestTransientFieldsExtensionSeekMessage>[] : json.map((value) => TestTransientFieldsExtensionSeekMessage.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionSeekMessage && runtimeType == other.runtimeType) {
      return lastItem == other.lastItem && limit == other.limit && reverse == other.reverse;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (lastItem != null) {
      hashCode = hashCode * 31 + lastItem.hashCode;
    }

    if (limit != null) {
      hashCode = hashCode * 31 + limit.hashCode;
    }

    if (reverse != null) {
      hashCode = hashCode * 31 + reverse.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionSeekMessage copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTransientFieldsExtensionSeekMessage copy = TestTransientFieldsExtensionSeekMessage();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

/// Filters
class TestTransientFieldsExtensionFilterByDate extends RestSerializable {
  DateTime value;

  TestTransientFieldsExtensionFilterByDateOperatorEnum operator_;
  TestTransientFieldsExtensionFilterByDate();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionFilterByDate[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as DateTime);
    operator_ = (json[r'operator'] == null) ? null : TestTransientFieldsExtensionFilterByDateOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestTransientFieldsExtensionFilterByDate.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestTransientFieldsExtensionFilterByDate> listFromJson(List<dynamic> json) {
    return json == null ? <TestTransientFieldsExtensionFilterByDate>[] : json.map((value) => TestTransientFieldsExtensionFilterByDate.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionFilterByDate && runtimeType == other.runtimeType) {
      return value == other.value && operator_ == other.operator_;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (value != null) {
      hashCode = hashCode * 31 + value.hashCode;
    }

    if (operator_ != null) {
      hashCode = hashCode * 31 + operator_.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionFilterByDate copyWith({
    DateTime value,
    TestTransientFieldsExtensionFilterByDateOperatorEnum operator_,
  }) {
    TestTransientFieldsExtensionFilterByDate copy = TestTransientFieldsExtensionFilterByDate();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestTransientFieldsExtensionFilterByDateOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestTransientFieldsExtensionFilterByDateOperatorEnumExtension on TestTransientFieldsExtensionFilterByDateOperatorEnum {
  static Map<String, TestTransientFieldsExtensionFilterByDateOperatorEnum> fromMap = {
    'lessThan': TestTransientFieldsExtensionFilterByDateOperatorEnum.lessThan,
    'greaterThan': TestTransientFieldsExtensionFilterByDateOperatorEnum.greaterThan,
    'lessOrEqual': TestTransientFieldsExtensionFilterByDateOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestTransientFieldsExtensionFilterByDateOperatorEnum.greaterOrEqual,
    'equal': TestTransientFieldsExtensionFilterByDateOperatorEnum.equal,
    'notEqual': TestTransientFieldsExtensionFilterByDateOperatorEnum.notEqual,
  };
  static Map<TestTransientFieldsExtensionFilterByDateOperatorEnum, String> toMap = {
    TestTransientFieldsExtensionFilterByDateOperatorEnum.lessThan: 'lessThan',
    TestTransientFieldsExtensionFilterByDateOperatorEnum.greaterThan: 'greaterThan',
    TestTransientFieldsExtensionFilterByDateOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestTransientFieldsExtensionFilterByDateOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestTransientFieldsExtensionFilterByDateOperatorEnum.equal: 'equal',
    TestTransientFieldsExtensionFilterByDateOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestTransientFieldsExtensionFilterByDateOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTransientFieldsExtensionFilterByDateOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTransientFieldsExtensionFilterByDateOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTransientFieldsExtensionFilterByDateOperatorEnum copyWith(TestTransientFieldsExtensionFilterByDateOperatorEnum instance) => instance;
}

class TestTransientFieldsExtensionFilterByString extends RestSerializable {
  String value;

  TestTransientFieldsExtensionFilterByStringOperatorEnum operator_;
  TestTransientFieldsExtensionFilterByString();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : TestTransientFieldsExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestTransientFieldsExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestTransientFieldsExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionFilterByString>[]
        : json.map((value) => TestTransientFieldsExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionFilterByString && runtimeType == other.runtimeType) {
      return value == other.value && operator_ == other.operator_;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (value != null) {
      hashCode = hashCode * 31 + value.hashCode;
    }

    if (operator_ != null) {
      hashCode = hashCode * 31 + operator_.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionFilterByString copyWith({
    String value,
    TestTransientFieldsExtensionFilterByStringOperatorEnum operator_,
  }) {
    TestTransientFieldsExtensionFilterByString copy = TestTransientFieldsExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestTransientFieldsExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension TestTransientFieldsExtensionFilterByStringOperatorEnumExtension on TestTransientFieldsExtensionFilterByStringOperatorEnum {
  static Map<String, TestTransientFieldsExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': TestTransientFieldsExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': TestTransientFieldsExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': TestTransientFieldsExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestTransientFieldsExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': TestTransientFieldsExtensionFilterByStringOperatorEnum.equal,
    'notEqual': TestTransientFieldsExtensionFilterByStringOperatorEnum.notEqual,
    'matches': TestTransientFieldsExtensionFilterByStringOperatorEnum.matches,
    'like': TestTransientFieldsExtensionFilterByStringOperatorEnum.like,
  };
  static Map<TestTransientFieldsExtensionFilterByStringOperatorEnum, String> toMap = {
    TestTransientFieldsExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.equal: 'equal',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.matches: 'matches',
    TestTransientFieldsExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static TestTransientFieldsExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTransientFieldsExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTransientFieldsExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTransientFieldsExtensionFilterByStringOperatorEnum copyWith(TestTransientFieldsExtensionFilterByStringOperatorEnum instance) => instance;
}

/// Enums

/// RangeInputs
class TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests extends RestSerializable {
  dynamic owner;

  TestTransientFieldsExtensionQueryCustomizerConfirmationRequest queryCustomizer;
  TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer =
        (json[r'queryCustomizer'] == null) ? null : TestTransientFieldsExtensionQueryCustomizerConfirmationRequest.fromJson(json[r'queryCustomizer']);
  }

  TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests>[]
        : json.map((value) => TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests && runtimeType == other.runtimeType) {
      return owner == other.owner && queryCustomizer == other.queryCustomizer;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (owner != null) {
      hashCode = hashCode * 31 + owner.hashCode;
    }

    if (queryCustomizer != null) {
      hashCode = hashCode * 31 + queryCustomizer.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests copyWith({
    dynamic owner,
    TestTransientFieldsExtensionQueryCustomizerConfirmationRequest queryCustomizer,
  }) {
    TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests copy =
        TestTransientFieldsExtensionnullGetRangeInputCampaignConfirmationRequests();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager extends RestSerializable {
  dynamic owner;

  TestTransientFieldsExtensionQueryCustomizerManager queryCustomizer;
  TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager();

  @override
  String toString() {
    return 'TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestTransientFieldsExtensionQueryCustomizerManager.fromJson(json[r'queryCustomizer']);
  }

  TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager>[]
        : json.map((value) => TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager && runtimeType == other.runtimeType) {
      return owner == other.owner && queryCustomizer == other.queryCustomizer;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (owner != null) {
      hashCode = hashCode * 31 + owner.hashCode;
    }

    if (queryCustomizer != null) {
      hashCode = hashCode * 31 + queryCustomizer.hashCode;
    }

    return hashCode;
  }

  TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager copyWith({
    dynamic owner,
    TestTransientFieldsExtensionQueryCustomizerManager queryCustomizer,
  }) {
    TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager copy = TestTransientFieldsExtensionnullGetRangeInputConfirmationRequestManager();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

/// Extra
class SingleReference extends RestSerializable {
  /* Signed ID of referenced instance */
  String internal__signedIdentifier;
  SingleReference();

  @override
  String toString() {
    return 'SingleReference[internal__signedIdentifier=$internal__signedIdentifier, ]';
  }

  fromJson(dynamic json) {
    if (json == null) return;

    internal__signedIdentifier = (json[r'__signedIdentifier'] == null) ? null : (json[r'__signedIdentifier'] as String);
  }

  SingleReference.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    if (internal__signedIdentifier != null) {
      json[r'__signedIdentifier'] = internal__signedIdentifier;
    } else {
      json[r'__signedIdentifier'] = null;
    }
    return json;
  }

  static List<SingleReference> listFromJson(List<dynamic> json) {
    return json == null ? <SingleReference>[] : json.map((value) => SingleReference.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is SingleReference && runtimeType == other.runtimeType) {
      return internal__signedIdentifier == other.internal__signedIdentifier;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (internal__signedIdentifier != null) {
      hashCode = hashCode * 31 + internal__signedIdentifier.hashCode;
    }

    return hashCode;
  }

  SingleReference copyWith({
    String internal__signedIdentifier,
  }) {
    SingleReference copy = SingleReference();
    internal__signedIdentifier ??= this.internal__signedIdentifier;

    copy.internal__signedIdentifier = internal__signedIdentifier;

    return copy;
  }
}

class TestTransientFieldsIdentifier {}
