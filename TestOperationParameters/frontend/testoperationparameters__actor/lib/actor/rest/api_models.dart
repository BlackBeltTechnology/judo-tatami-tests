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
class TestOperationParametersExtensionQueryCustomizerBouquet extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekBouquet seek;
  List<TestOperationParametersExtensionFilterByBoolean> pretty = [];

  TestOperationParametersExtensionQueryCustomizerBouquet();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerBouquet[mask=$mask,seek=$seek,pretty=$pretty]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekBouquet.fromJson(json[r'_seek']);
    pretty = json[r'pretty'] == null ? null : TestOperationParametersExtensionFilterByBoolean.listFromJson(json[r'pretty']);
  }

  TestOperationParametersExtensionQueryCustomizerBouquet.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'pretty'] = pretty != null ? pretty.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerBouquet> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerBouquet>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerBouquet.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerBouquet && runtimeType == other.runtimeType) {
      return mask == other.mask && seek == other.seek && const ListEquality().equals(pretty, other.pretty);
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
    if (pretty != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(pretty);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerBouquet copyWith({
    String mask,
    TestOperationParametersExtensionSeekBouquet seek,
    List<TestOperationParametersExtensionFilterByBoolean> pretty,
  }) {
    TestOperationParametersExtensionQueryCustomizerBouquet copy = TestOperationParametersExtensionQueryCustomizerBouquet();
    seek ??= this.seek;
    mask ??= this.mask;
    pretty ??= this.pretty;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.pretty = (pretty == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(pretty));

    return copy;
  }
}

class TestOperationParametersExtensionSeekBouquet extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekBouquet();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekBouquet[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekBouquet.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekBouquet> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekBouquet>[]
        : json.map((value) => TestOperationParametersExtensionSeekBouquet.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekBouquet && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekBouquet copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekBouquet copy = TestOperationParametersExtensionSeekBouquet();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionQueryCustomizerBouquetPlan extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekBouquetPlan seek;

  TestOperationParametersExtensionQueryCustomizerBouquetPlan();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerBouquetPlan[mask=$mask,seek=$seek,]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekBouquetPlan.fromJson(json[r'_seek']);
  }

  TestOperationParametersExtensionQueryCustomizerBouquetPlan.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerBouquetPlan> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerBouquetPlan>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerBouquetPlan.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerBouquetPlan && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionQueryCustomizerBouquetPlan copyWith({
    String mask,
    TestOperationParametersExtensionSeekBouquetPlan seek,
  }) {
    TestOperationParametersExtensionQueryCustomizerBouquetPlan copy = TestOperationParametersExtensionQueryCustomizerBouquetPlan();
    seek ??= this.seek;
    mask ??= this.mask;

    copy.mask = mask;
    copy.seek = seek?.copyWith();

    return copy;
  }
}

class TestOperationParametersExtensionSeekBouquetPlan extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekBouquetPlan();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekBouquetPlan[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekBouquetPlan.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekBouquetPlan> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekBouquetPlan>[]
        : json.map((value) => TestOperationParametersExtensionSeekBouquetPlan.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekBouquetPlan && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekBouquetPlan copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekBouquetPlan copy = TestOperationParametersExtensionSeekBouquetPlan();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionQueryCustomizerDecoration extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekDecoration seek;
  List<TestOperationParametersExtensionOrderingTypeDecoration> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> name = [];

  TestOperationParametersExtensionQueryCustomizerDecoration();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerDecoration[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekDecoration.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeDecoration.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestOperationParametersExtensionQueryCustomizerDecoration.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerDecoration> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerDecoration>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerDecoration.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerDecoration && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask && seek == other.seek && const ListEquality().equals(name, other.name);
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
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerDecoration copyWith({
    String mask,
    TestOperationParametersExtensionSeekDecoration seek,
    List<TestOperationParametersExtensionOrderingTypeDecoration> orderBy,
    List<TestOperationParametersExtensionFilterByString> name,
  }) {
    TestOperationParametersExtensionQueryCustomizerDecoration copy = TestOperationParametersExtensionQueryCustomizerDecoration();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeDecoration>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestOperationParametersExtensionSeekDecoration extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekDecoration();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekDecoration[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekDecoration.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekDecoration> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekDecoration>[]
        : json.map((value) => TestOperationParametersExtensionSeekDecoration.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekDecoration && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekDecoration copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekDecoration copy = TestOperationParametersExtensionSeekDecoration();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeDecoration extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeDecoration();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeDecoration[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeDecorationAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeDecoration.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeDecoration> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeDecoration>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeDecoration.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeDecoration && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeDecoration copyWith({
    TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeDecoration copy = TestOperationParametersExtensionOrderingTypeDecoration();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum {
  name,
}

extension TestOperationParametersExtensionOrderingTypeDecorationAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum> fromMap = {
    'name': TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum.name,
  };
  static Map<TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeDecorationAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerEquipment extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekEquipment seek;
  List<TestOperationParametersExtensionOrderingTypeEquipment> orderBy = [];
  List<TestOperationParametersExtensionFilterByBoolean> damaged = [];
  List<TestOperationParametersExtensionFilterByInteger> idNumber = [];
  List<TestOperationParametersExtensionFilterByString> name = [];

  TestOperationParametersExtensionQueryCustomizerEquipment();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerEquipment[mask=$mask,seek=$seek,orderBy=$orderBy,damaged=$damaged,idNumber=$idNumber,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekEquipment.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeEquipment.listFromJson(json[r'_orderBy']);
    damaged = json[r'damaged'] == null ? null : TestOperationParametersExtensionFilterByBoolean.listFromJson(json[r'damaged']);
    idNumber = json[r'idNumber'] == null ? null : TestOperationParametersExtensionFilterByInteger.listFromJson(json[r'idNumber']);
    name = json[r'name'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestOperationParametersExtensionQueryCustomizerEquipment.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'damaged'] = damaged != null ? damaged.map((v) => v.toJson()).toList() : null;
    json[r'idNumber'] = idNumber != null ? idNumber.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerEquipment> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerEquipment>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerEquipment.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerEquipment && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(damaged, other.damaged) &&
          const ListEquality().equals(idNumber, other.idNumber) &&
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
    if (damaged != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(damaged);
    }
    if (idNumber != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(idNumber);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerEquipment copyWith({
    String mask,
    TestOperationParametersExtensionSeekEquipment seek,
    List<TestOperationParametersExtensionOrderingTypeEquipment> orderBy,
    List<TestOperationParametersExtensionFilterByBoolean> damaged,
    List<TestOperationParametersExtensionFilterByInteger> idNumber,
    List<TestOperationParametersExtensionFilterByString> name,
  }) {
    TestOperationParametersExtensionQueryCustomizerEquipment copy = TestOperationParametersExtensionQueryCustomizerEquipment();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    damaged ??= this.damaged;
    idNumber ??= this.idNumber;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeEquipment>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.damaged = (damaged == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(damaged));
    copy.idNumber = (idNumber == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(idNumber));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestOperationParametersExtensionSeekEquipment extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekEquipment();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekEquipment[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekEquipment.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekEquipment> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekEquipment>[]
        : json.map((value) => TestOperationParametersExtensionSeekEquipment.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekEquipment && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekEquipment copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekEquipment copy = TestOperationParametersExtensionSeekEquipment();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeEquipment extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeEquipment();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeEquipment[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeEquipment.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeEquipment> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeEquipment>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeEquipment.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeEquipment && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeEquipment copyWith({
    TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeEquipment copy = TestOperationParametersExtensionOrderingTypeEquipment();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum {
  damaged,
  idNumber,
  name,
}

extension TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum> fromMap = {
    'damaged': TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.damaged,
    'idNumber': TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.idNumber,
    'name': TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.name,
  };
  static Map<TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.damaged: 'damaged',
    TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.idNumber: 'idNumber',
    TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerFloristInfo extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekFloristInfo seek;
  List<TestOperationParametersExtensionOrderingTypeFloristInfo> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> name = [];

  TestOperationParametersExtensionQueryCustomizerFloristInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerFloristInfo[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekFloristInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeFloristInfo.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestOperationParametersExtensionQueryCustomizerFloristInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerFloristInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerFloristInfo>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerFloristInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerFloristInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask && seek == other.seek && const ListEquality().equals(name, other.name);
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
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerFloristInfo copyWith({
    String mask,
    TestOperationParametersExtensionSeekFloristInfo seek,
    List<TestOperationParametersExtensionOrderingTypeFloristInfo> orderBy,
    List<TestOperationParametersExtensionFilterByString> name,
  }) {
    TestOperationParametersExtensionQueryCustomizerFloristInfo copy = TestOperationParametersExtensionQueryCustomizerFloristInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeFloristInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestOperationParametersExtensionSeekFloristInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekFloristInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekFloristInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekFloristInfo.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekFloristInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekFloristInfo>[]
        : json.map((value) => TestOperationParametersExtensionSeekFloristInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekFloristInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekFloristInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekFloristInfo copy = TestOperationParametersExtensionSeekFloristInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeFloristInfo extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeFloristInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeFloristInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute =
        (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeFloristInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeFloristInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeFloristInfo>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeFloristInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeFloristInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeFloristInfo copyWith({
    TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeFloristInfo copy = TestOperationParametersExtensionOrderingTypeFloristInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum {
  name,
}

extension TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnumExtension
    on TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum> fromMap = {
    'name': TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum.name,
  };
  static Map<TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerFlower extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekFlower seek;
  List<TestOperationParametersExtensionOrderingTypeFlower> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> colour = [];
  List<TestOperationParametersExtensionFilterByFlowerType> type = [];

  TestOperationParametersExtensionQueryCustomizerFlower();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerFlower[mask=$mask,seek=$seek,orderBy=$orderBy,colour=$colour,type=$type]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekFlower.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeFlower.listFromJson(json[r'_orderBy']);
    colour = json[r'colour'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'colour']);
    type = json[r'type'] == null ? null : TestOperationParametersExtensionFilterByFlowerType.listFromJson(json[r'type']);
  }

  TestOperationParametersExtensionQueryCustomizerFlower.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'colour'] = colour != null ? colour.map((v) => v.toJson()).toList() : null;
    json[r'type'] = type != null ? type.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerFlower> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerFlower>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerFlower.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerFlower && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(colour, other.colour) &&
          const ListEquality().equals(type, other.type);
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
    if (colour != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(colour);
    }
    if (type != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(type);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerFlower copyWith({
    String mask,
    TestOperationParametersExtensionSeekFlower seek,
    List<TestOperationParametersExtensionOrderingTypeFlower> orderBy,
    List<TestOperationParametersExtensionFilterByString> colour,
    List<TestOperationParametersExtensionFilterByFlowerType> type,
  }) {
    TestOperationParametersExtensionQueryCustomizerFlower copy = TestOperationParametersExtensionQueryCustomizerFlower();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    colour ??= this.colour;
    type ??= this.type;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeFlower>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.colour = (colour == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(colour));
    copy.type = (type == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByFlowerType>).map((data) => data.copyWith()).toList();
          }(type));

    return copy;
  }
}

class TestOperationParametersExtensionSeekFlower extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekFlower();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekFlower[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekFlower.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekFlower> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekFlower>[]
        : json.map((value) => TestOperationParametersExtensionSeekFlower.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekFlower && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekFlower copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekFlower copy = TestOperationParametersExtensionSeekFlower();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeFlower extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeFlower();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeFlower[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeFlowerAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeFlower.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeFlower> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeFlower>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeFlower.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeFlower && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeFlower copyWith({
    TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeFlower copy = TestOperationParametersExtensionOrderingTypeFlower();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum {
  colour,
  type,
}

extension TestOperationParametersExtensionOrderingTypeFlowerAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum> fromMap = {
    'colour': TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum.colour,
    'type': TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum.type,
  };
  static Map<TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum.colour: 'colour',
    TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum.type: 'type',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum copyWith(TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerFlowerGarden extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekFlowerGarden seek;
  List<TestOperationParametersExtensionFilterByString> address = [];
  List<TestOperationParametersExtensionFilterByInteger> id = [];
  List<TestOperationParametersExtensionFilterByDate> lastMowingDate = [];
  List<TestOperationParametersExtensionFilterByBoolean> pretty = [];
  List<TestOperationParametersExtensionFilterByGardenType> type = [];

  TestOperationParametersExtensionQueryCustomizerFlowerGarden();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerFlowerGarden[mask=$mask,seek=$seek,address=$address,id=$id,lastMowingDate=$lastMowingDate,pretty=$pretty,type=$type]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekFlowerGarden.fromJson(json[r'_seek']);
    address = json[r'address'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'address']);
    id = json[r'id'] == null ? null : TestOperationParametersExtensionFilterByInteger.listFromJson(json[r'id']);
    lastMowingDate = json[r'lastMowingDate'] == null ? null : TestOperationParametersExtensionFilterByDate.listFromJson(json[r'lastMowingDate']);
    pretty = json[r'pretty'] == null ? null : TestOperationParametersExtensionFilterByBoolean.listFromJson(json[r'pretty']);
    type = json[r'type'] == null ? null : TestOperationParametersExtensionFilterByGardenType.listFromJson(json[r'type']);
  }

  TestOperationParametersExtensionQueryCustomizerFlowerGarden.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'id'] = id != null ? id.map((v) => v.toJson()).toList() : null;
    json[r'lastMowingDate'] = lastMowingDate != null ? lastMowingDate.map((v) => v.toJson()).toList() : null;
    json[r'pretty'] = pretty != null ? pretty.map((v) => v.toJson()).toList() : null;
    json[r'type'] = type != null ? type.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerFlowerGarden> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerFlowerGarden>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerFlowerGarden.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerFlowerGarden && runtimeType == other.runtimeType) {
      return mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
          const ListEquality().equals(id, other.id) &&
          const ListEquality().equals(lastMowingDate, other.lastMowingDate) &&
          const ListEquality().equals(pretty, other.pretty) &&
          const ListEquality().equals(type, other.type);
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
    if (address != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(address);
    }
    if (id != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(id);
    }
    if (lastMowingDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(lastMowingDate);
    }
    if (pretty != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(pretty);
    }
    if (type != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(type);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerFlowerGarden copyWith({
    String mask,
    TestOperationParametersExtensionSeekFlowerGarden seek,
    List<TestOperationParametersExtensionFilterByString> address,
    List<TestOperationParametersExtensionFilterByInteger> id,
    List<TestOperationParametersExtensionFilterByDate> lastMowingDate,
    List<TestOperationParametersExtensionFilterByBoolean> pretty,
    List<TestOperationParametersExtensionFilterByGardenType> type,
  }) {
    TestOperationParametersExtensionQueryCustomizerFlowerGarden copy = TestOperationParametersExtensionQueryCustomizerFlowerGarden();
    seek ??= this.seek;
    mask ??= this.mask;
    address ??= this.address;
    id ??= this.id;
    lastMowingDate ??= this.lastMowingDate;
    pretty ??= this.pretty;
    type ??= this.type;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.id = (id == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(id));
    copy.lastMowingDate = (lastMowingDate == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(lastMowingDate));
    copy.pretty = (pretty == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(pretty));
    copy.type = (type == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByGardenType>).map((data) => data.copyWith()).toList();
          }(type));

    return copy;
  }
}

class TestOperationParametersExtensionSeekFlowerGarden extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekFlowerGarden();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekFlowerGarden[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekFlowerGarden.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekFlowerGarden> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekFlowerGarden>[]
        : json.map((value) => TestOperationParametersExtensionSeekFlowerGarden.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekFlowerGarden && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekFlowerGarden copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekFlowerGarden copy = TestOperationParametersExtensionSeekFlowerGarden();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionQueryCustomizerFlowerInfo extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekFlowerInfo seek;
  List<TestOperationParametersExtensionOrderingTypeFlowerInfo> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> colour = [];
  List<TestOperationParametersExtensionFilterByFlowerType> type = [];

  TestOperationParametersExtensionQueryCustomizerFlowerInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerFlowerInfo[mask=$mask,seek=$seek,orderBy=$orderBy,colour=$colour,type=$type]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekFlowerInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeFlowerInfo.listFromJson(json[r'_orderBy']);
    colour = json[r'colour'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'colour']);
    type = json[r'type'] == null ? null : TestOperationParametersExtensionFilterByFlowerType.listFromJson(json[r'type']);
  }

  TestOperationParametersExtensionQueryCustomizerFlowerInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'colour'] = colour != null ? colour.map((v) => v.toJson()).toList() : null;
    json[r'type'] = type != null ? type.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerFlowerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerFlowerInfo>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerFlowerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerFlowerInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(colour, other.colour) &&
          const ListEquality().equals(type, other.type);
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
    if (colour != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(colour);
    }
    if (type != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(type);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerFlowerInfo copyWith({
    String mask,
    TestOperationParametersExtensionSeekFlowerInfo seek,
    List<TestOperationParametersExtensionOrderingTypeFlowerInfo> orderBy,
    List<TestOperationParametersExtensionFilterByString> colour,
    List<TestOperationParametersExtensionFilterByFlowerType> type,
  }) {
    TestOperationParametersExtensionQueryCustomizerFlowerInfo copy = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    colour ??= this.colour;
    type ??= this.type;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeFlowerInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.colour = (colour == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(colour));
    copy.type = (type == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByFlowerType>).map((data) => data.copyWith()).toList();
          }(type));

    return copy;
  }
}

class TestOperationParametersExtensionSeekFlowerInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekFlowerInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekFlowerInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekFlowerInfo.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekFlowerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekFlowerInfo>[]
        : json.map((value) => TestOperationParametersExtensionSeekFlowerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekFlowerInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekFlowerInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekFlowerInfo copy = TestOperationParametersExtensionSeekFlowerInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeFlowerInfo extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeFlowerInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeFlowerInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeFlowerInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeFlowerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeFlowerInfo>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeFlowerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeFlowerInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeFlowerInfo copyWith({
    TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeFlowerInfo copy = TestOperationParametersExtensionOrderingTypeFlowerInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum {
  colour,
  type,
}

extension TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum> fromMap = {
    'colour': TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.colour,
    'type': TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.type,
  };
  static Map<TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.colour: 'colour',
    TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.type: 'type',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerGarden extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekGarden seek;
  List<TestOperationParametersExtensionOrderingTypeGarden> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> address = [];
  List<TestOperationParametersExtensionFilterByInteger> id = [];
  List<TestOperationParametersExtensionFilterByDate> lastMowingDate = [];
  List<TestOperationParametersExtensionFilterByBoolean> pretty = [];
  List<TestOperationParametersExtensionFilterByGardenType> type = [];

  TestOperationParametersExtensionQueryCustomizerGarden();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerGarden[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,id=$id,lastMowingDate=$lastMowingDate,pretty=$pretty,type=$type]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekGarden.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeGarden.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'address']);
    id = json[r'id'] == null ? null : TestOperationParametersExtensionFilterByInteger.listFromJson(json[r'id']);
    lastMowingDate = json[r'lastMowingDate'] == null ? null : TestOperationParametersExtensionFilterByDate.listFromJson(json[r'lastMowingDate']);
    pretty = json[r'pretty'] == null ? null : TestOperationParametersExtensionFilterByBoolean.listFromJson(json[r'pretty']);
    type = json[r'type'] == null ? null : TestOperationParametersExtensionFilterByGardenType.listFromJson(json[r'type']);
  }

  TestOperationParametersExtensionQueryCustomizerGarden.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'id'] = id != null ? id.map((v) => v.toJson()).toList() : null;
    json[r'lastMowingDate'] = lastMowingDate != null ? lastMowingDate.map((v) => v.toJson()).toList() : null;
    json[r'pretty'] = pretty != null ? pretty.map((v) => v.toJson()).toList() : null;
    json[r'type'] = type != null ? type.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerGarden> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerGarden>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerGarden.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerGarden && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
          const ListEquality().equals(id, other.id) &&
          const ListEquality().equals(lastMowingDate, other.lastMowingDate) &&
          const ListEquality().equals(pretty, other.pretty) &&
          const ListEquality().equals(type, other.type);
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
    if (address != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(address);
    }
    if (id != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(id);
    }
    if (lastMowingDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(lastMowingDate);
    }
    if (pretty != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(pretty);
    }
    if (type != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(type);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerGarden copyWith({
    String mask,
    TestOperationParametersExtensionSeekGarden seek,
    List<TestOperationParametersExtensionOrderingTypeGarden> orderBy,
    List<TestOperationParametersExtensionFilterByString> address,
    List<TestOperationParametersExtensionFilterByInteger> id,
    List<TestOperationParametersExtensionFilterByDate> lastMowingDate,
    List<TestOperationParametersExtensionFilterByBoolean> pretty,
    List<TestOperationParametersExtensionFilterByGardenType> type,
  }) {
    TestOperationParametersExtensionQueryCustomizerGarden copy = TestOperationParametersExtensionQueryCustomizerGarden();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    id ??= this.id;
    lastMowingDate ??= this.lastMowingDate;
    pretty ??= this.pretty;
    type ??= this.type;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeGarden>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.id = (id == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(id));
    copy.lastMowingDate = (lastMowingDate == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(lastMowingDate));
    copy.pretty = (pretty == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(pretty));
    copy.type = (type == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByGardenType>).map((data) => data.copyWith()).toList();
          }(type));

    return copy;
  }
}

class TestOperationParametersExtensionSeekGarden extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekGarden();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekGarden[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekGarden.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekGarden> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekGarden>[]
        : json.map((value) => TestOperationParametersExtensionSeekGarden.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekGarden && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekGarden copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekGarden copy = TestOperationParametersExtensionSeekGarden();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeGarden extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeGardenAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeGarden();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeGarden[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeGardenAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeGarden.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeGarden> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeGarden>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeGarden.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeGarden && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeGarden copyWith({
    TestOperationParametersExtensionOrderingTypeGardenAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeGarden copy = TestOperationParametersExtensionOrderingTypeGarden();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeGardenAttributeEnum {
  address,
  id,
  lastMowingDate,
  pretty,
  type,
}

extension TestOperationParametersExtensionOrderingTypeGardenAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeGardenAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeGardenAttributeEnum> fromMap = {
    'address': TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.address,
    'id': TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.id,
    'lastMowingDate': TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.lastMowingDate,
    'pretty': TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.pretty,
    'type': TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.type,
  };
  static Map<TestOperationParametersExtensionOrderingTypeGardenAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.address: 'address',
    TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.id: 'id',
    TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.lastMowingDate: 'lastMowingDate',
    TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.pretty: 'pretty',
    TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.type: 'type',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeGardenAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeGardenAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeGardenAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeGardenAttributeEnum copyWith(TestOperationParametersExtensionOrderingTypeGardenAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerGardenInfo extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekGardenInfo seek;
  List<TestOperationParametersExtensionOrderingTypeGardenInfo> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> address = [];
  List<TestOperationParametersExtensionFilterByInteger> id = [];
  List<TestOperationParametersExtensionFilterByDate> lastMowingDate = [];
  List<TestOperationParametersExtensionFilterByBoolean> pretty = [];
  List<TestOperationParametersExtensionFilterByGardenType> type = [];

  TestOperationParametersExtensionQueryCustomizerGardenInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerGardenInfo[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,,id=$id,lastMowingDate=$lastMowingDate,pretty=$pretty,type=$type]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekGardenInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeGardenInfo.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'address']);
    id = json[r'id'] == null ? null : TestOperationParametersExtensionFilterByInteger.listFromJson(json[r'id']);
    lastMowingDate = json[r'lastMowingDate'] == null ? null : TestOperationParametersExtensionFilterByDate.listFromJson(json[r'lastMowingDate']);
    pretty = json[r'pretty'] == null ? null : TestOperationParametersExtensionFilterByBoolean.listFromJson(json[r'pretty']);
    type = json[r'type'] == null ? null : TestOperationParametersExtensionFilterByGardenType.listFromJson(json[r'type']);
  }

  TestOperationParametersExtensionQueryCustomizerGardenInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'id'] = id != null ? id.map((v) => v.toJson()).toList() : null;
    json[r'lastMowingDate'] = lastMowingDate != null ? lastMowingDate.map((v) => v.toJson()).toList() : null;
    json[r'pretty'] = pretty != null ? pretty.map((v) => v.toJson()).toList() : null;
    json[r'type'] = type != null ? type.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerGardenInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerGardenInfo>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerGardenInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerGardenInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
          const ListEquality().equals(id, other.id) &&
          const ListEquality().equals(lastMowingDate, other.lastMowingDate) &&
          const ListEquality().equals(pretty, other.pretty) &&
          const ListEquality().equals(type, other.type);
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
    if (address != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(address);
    }
    if (id != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(id);
    }
    if (lastMowingDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(lastMowingDate);
    }
    if (pretty != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(pretty);
    }
    if (type != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(type);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerGardenInfo copyWith({
    String mask,
    TestOperationParametersExtensionSeekGardenInfo seek,
    List<TestOperationParametersExtensionOrderingTypeGardenInfo> orderBy,
    List<TestOperationParametersExtensionFilterByString> address,
    List<TestOperationParametersExtensionFilterByInteger> id,
    List<TestOperationParametersExtensionFilterByDate> lastMowingDate,
    List<TestOperationParametersExtensionFilterByBoolean> pretty,
    List<TestOperationParametersExtensionFilterByGardenType> type,
  }) {
    TestOperationParametersExtensionQueryCustomizerGardenInfo copy = TestOperationParametersExtensionQueryCustomizerGardenInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    id ??= this.id;
    lastMowingDate ??= this.lastMowingDate;
    pretty ??= this.pretty;
    type ??= this.type;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeGardenInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.id = (id == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(id));
    copy.lastMowingDate = (lastMowingDate == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(lastMowingDate));
    copy.pretty = (pretty == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(pretty));
    copy.type = (type == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByGardenType>).map((data) => data.copyWith()).toList();
          }(type));

    return copy;
  }
}

class TestOperationParametersExtensionSeekGardenInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekGardenInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekGardenInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekGardenInfo.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekGardenInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekGardenInfo>[]
        : json.map((value) => TestOperationParametersExtensionSeekGardenInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekGardenInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekGardenInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekGardenInfo copy = TestOperationParametersExtensionSeekGardenInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeGardenInfo extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeGardenInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeGardenInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeGardenInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeGardenInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeGardenInfo>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeGardenInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeGardenInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeGardenInfo copyWith({
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeGardenInfo copy = TestOperationParametersExtensionOrderingTypeGardenInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum {
  address,
  desiredType,
  id,
  lastMowingDate,
  pretty,
  type,
}

extension TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum> fromMap = {
    'address': TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.address,
    'desiredType': TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.desiredType,
    'id': TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.id,
    'lastMowingDate': TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.lastMowingDate,
    'pretty': TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.pretty,
    'type': TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.type,
  };
  static Map<TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.address: 'address',
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.desiredType: 'desiredType',
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.id: 'id',
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.lastMowingDate: 'lastMowingDate',
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.pretty: 'pretty',
    TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.type: 'type',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerGardenPlan extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekGardenPlan seek;

  TestOperationParametersExtensionQueryCustomizerGardenPlan();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerGardenPlan[mask=$mask,seek=$seek,,,,,]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekGardenPlan.fromJson(json[r'_seek']);
  }

  TestOperationParametersExtensionQueryCustomizerGardenPlan.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerGardenPlan> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerGardenPlan>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerGardenPlan.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerGardenPlan && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionQueryCustomizerGardenPlan copyWith({
    String mask,
    TestOperationParametersExtensionSeekGardenPlan seek,
  }) {
    TestOperationParametersExtensionQueryCustomizerGardenPlan copy = TestOperationParametersExtensionQueryCustomizerGardenPlan();
    seek ??= this.seek;
    mask ??= this.mask;

    copy.mask = mask;
    copy.seek = seek?.copyWith();

    return copy;
  }
}

class TestOperationParametersExtensionSeekGardenPlan extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekGardenPlan();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekGardenPlan[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekGardenPlan.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekGardenPlan> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekGardenPlan>[]
        : json.map((value) => TestOperationParametersExtensionSeekGardenPlan.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekGardenPlan && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekGardenPlan copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekGardenPlan copy = TestOperationParametersExtensionSeekGardenPlan();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionQueryCustomizerGardenerInfo extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekGardenerInfo seek;
  List<TestOperationParametersExtensionOrderingTypeGardenerInfo> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> name = [];
  List<TestOperationParametersExtensionFilterByBoolean> nameStartsWithJ = [];

  TestOperationParametersExtensionQueryCustomizerGardenerInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerGardenerInfo[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name,nameStartsWithJ=$nameStartsWithJ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekGardenerInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeGardenerInfo.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'name']);
    nameStartsWithJ = json[r'nameStartsWithJ'] == null ? null : TestOperationParametersExtensionFilterByBoolean.listFromJson(json[r'nameStartsWithJ']);
  }

  TestOperationParametersExtensionQueryCustomizerGardenerInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;
    json[r'nameStartsWithJ'] = nameStartsWithJ != null ? nameStartsWithJ.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerGardenerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerGardenerInfo>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerGardenerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerGardenerInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(name, other.name) &&
          const ListEquality().equals(nameStartsWithJ, other.nameStartsWithJ);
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
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }
    if (nameStartsWithJ != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(nameStartsWithJ);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerGardenerInfo copyWith({
    String mask,
    TestOperationParametersExtensionSeekGardenerInfo seek,
    List<TestOperationParametersExtensionOrderingTypeGardenerInfo> orderBy,
    List<TestOperationParametersExtensionFilterByString> name,
    List<TestOperationParametersExtensionFilterByBoolean> nameStartsWithJ,
  }) {
    TestOperationParametersExtensionQueryCustomizerGardenerInfo copy = TestOperationParametersExtensionQueryCustomizerGardenerInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;
    nameStartsWithJ ??= this.nameStartsWithJ;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeGardenerInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));
    copy.nameStartsWithJ = (nameStartsWithJ == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(nameStartsWithJ));

    return copy;
  }
}

class TestOperationParametersExtensionSeekGardenerInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekGardenerInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekGardenerInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekGardenerInfo.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekGardenerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekGardenerInfo>[]
        : json.map((value) => TestOperationParametersExtensionSeekGardenerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekGardenerInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekGardenerInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekGardenerInfo copy = TestOperationParametersExtensionSeekGardenerInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeGardenerInfo extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeGardenerInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeGardenerInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute =
        (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeGardenerInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeGardenerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeGardenerInfo>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeGardenerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeGardenerInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeGardenerInfo copyWith({
    TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeGardenerInfo copy = TestOperationParametersExtensionOrderingTypeGardenerInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum {
  name,
  nameStartsWithJ,
}

extension TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnumExtension
    on TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum> fromMap = {
    'name': TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum.name,
    'nameStartsWithJ': TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum.nameStartsWithJ,
  };
  static Map<TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum.name: 'name',
    TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum.nameStartsWithJ: 'nameStartsWithJ',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerGnome extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekGnome seek;
  List<TestOperationParametersExtensionOrderingTypeGnome> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> hatColour = [];

  TestOperationParametersExtensionQueryCustomizerGnome();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerGnome[mask=$mask,seek=$seek,orderBy=$orderBy,hatColour=$hatColour]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekGnome.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeGnome.listFromJson(json[r'_orderBy']);
    hatColour = json[r'hatColour'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'hatColour']);
  }

  TestOperationParametersExtensionQueryCustomizerGnome.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'hatColour'] = hatColour != null ? hatColour.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerGnome> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerGnome>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerGnome.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerGnome && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(hatColour, other.hatColour);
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
    if (hatColour != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(hatColour);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerGnome copyWith({
    String mask,
    TestOperationParametersExtensionSeekGnome seek,
    List<TestOperationParametersExtensionOrderingTypeGnome> orderBy,
    List<TestOperationParametersExtensionFilterByString> hatColour,
  }) {
    TestOperationParametersExtensionQueryCustomizerGnome copy = TestOperationParametersExtensionQueryCustomizerGnome();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    hatColour ??= this.hatColour;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeGnome>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.hatColour = (hatColour == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(hatColour));

    return copy;
  }
}

class TestOperationParametersExtensionSeekGnome extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekGnome();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekGnome[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekGnome.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekGnome> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekGnome>[]
        : json.map((value) => TestOperationParametersExtensionSeekGnome.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekGnome && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekGnome copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekGnome copy = TestOperationParametersExtensionSeekGnome();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeGnome extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeGnome();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeGnome[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeGnomeAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeGnome.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeGnome> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeGnome>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeGnome.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeGnome && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeGnome copyWith({
    TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeGnome copy = TestOperationParametersExtensionOrderingTypeGnome();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum {
  hatColour,
}

extension TestOperationParametersExtensionOrderingTypeGnomeAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum> fromMap = {
    'hatColour': TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum.hatColour,
  };
  static Map<TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum.hatColour: 'hatColour',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum copyWith(TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerGnomeInfo extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekGnomeInfo seek;
  List<TestOperationParametersExtensionOrderingTypeGnomeInfo> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> hatColour = [];

  TestOperationParametersExtensionQueryCustomizerGnomeInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerGnomeInfo[mask=$mask,seek=$seek,orderBy=$orderBy,hatColour=$hatColour]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekGnomeInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeGnomeInfo.listFromJson(json[r'_orderBy']);
    hatColour = json[r'hatColour'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'hatColour']);
  }

  TestOperationParametersExtensionQueryCustomizerGnomeInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'hatColour'] = hatColour != null ? hatColour.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerGnomeInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerGnomeInfo>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerGnomeInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerGnomeInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(hatColour, other.hatColour);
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
    if (hatColour != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(hatColour);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerGnomeInfo copyWith({
    String mask,
    TestOperationParametersExtensionSeekGnomeInfo seek,
    List<TestOperationParametersExtensionOrderingTypeGnomeInfo> orderBy,
    List<TestOperationParametersExtensionFilterByString> hatColour,
  }) {
    TestOperationParametersExtensionQueryCustomizerGnomeInfo copy = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    hatColour ??= this.hatColour;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeGnomeInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.hatColour = (hatColour == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(hatColour));

    return copy;
  }
}

class TestOperationParametersExtensionSeekGnomeInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekGnomeInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekGnomeInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekGnomeInfo.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekGnomeInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionSeekGnomeInfo>[]
        : json.map((value) => TestOperationParametersExtensionSeekGnomeInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekGnomeInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekGnomeInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekGnomeInfo copy = TestOperationParametersExtensionSeekGnomeInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeGnomeInfo extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeGnomeInfo();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeGnomeInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeGnomeInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeGnomeInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeGnomeInfo>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeGnomeInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeGnomeInfo && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeGnomeInfo copyWith({
    TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeGnomeInfo copy = TestOperationParametersExtensionOrderingTypeGnomeInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum {
  hatColour,
}

extension TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum> fromMap = {
    'hatColour': TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum.hatColour,
  };
  static Map<TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum.hatColour: 'hatColour',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum copyWith(
          TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum instance) =>
      instance;
}

class TestOperationParametersExtensionQueryCustomizerLawn extends RestSerializable {
  String mask;
  TestOperationParametersExtensionSeekLawn seek;
  List<TestOperationParametersExtensionOrderingTypeLawn> orderBy = [];
  List<TestOperationParametersExtensionFilterByString> address = [];
  List<TestOperationParametersExtensionFilterByInteger> id = [];
  List<TestOperationParametersExtensionFilterByDate> lastMowingDate = [];
  List<TestOperationParametersExtensionFilterByPurpose> purpose = [];

  TestOperationParametersExtensionQueryCustomizerLawn();

  @override
  String toString() {
    return 'TestOperationParametersExtensionQueryCustomizerLawn[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,id=$id,lastMowingDate=$lastMowingDate,purpose=$purpose]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOperationParametersExtensionSeekLawn.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOperationParametersExtensionOrderingTypeLawn.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOperationParametersExtensionFilterByString.listFromJson(json[r'address']);
    id = json[r'id'] == null ? null : TestOperationParametersExtensionFilterByInteger.listFromJson(json[r'id']);
    lastMowingDate = json[r'lastMowingDate'] == null ? null : TestOperationParametersExtensionFilterByDate.listFromJson(json[r'lastMowingDate']);
    purpose = json[r'purpose'] == null ? null : TestOperationParametersExtensionFilterByPurpose.listFromJson(json[r'purpose']);
  }

  TestOperationParametersExtensionQueryCustomizerLawn.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'id'] = id != null ? id.map((v) => v.toJson()).toList() : null;
    json[r'lastMowingDate'] = lastMowingDate != null ? lastMowingDate.map((v) => v.toJson()).toList() : null;
    json[r'purpose'] = purpose != null ? purpose.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOperationParametersExtensionQueryCustomizerLawn> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionQueryCustomizerLawn>[]
        : json.map((value) => TestOperationParametersExtensionQueryCustomizerLawn.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionQueryCustomizerLawn && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
          const ListEquality().equals(id, other.id) &&
          const ListEquality().equals(lastMowingDate, other.lastMowingDate) &&
          const ListEquality().equals(purpose, other.purpose);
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
    if (address != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(address);
    }
    if (id != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(id);
    }
    if (lastMowingDate != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(lastMowingDate);
    }
    if (purpose != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(purpose);
    }

    return hashCode;
  }

  TestOperationParametersExtensionQueryCustomizerLawn copyWith({
    String mask,
    TestOperationParametersExtensionSeekLawn seek,
    List<TestOperationParametersExtensionOrderingTypeLawn> orderBy,
    List<TestOperationParametersExtensionFilterByString> address,
    List<TestOperationParametersExtensionFilterByInteger> id,
    List<TestOperationParametersExtensionFilterByDate> lastMowingDate,
    List<TestOperationParametersExtensionFilterByPurpose> purpose,
  }) {
    TestOperationParametersExtensionQueryCustomizerLawn copy = TestOperationParametersExtensionQueryCustomizerLawn();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    id ??= this.id;
    lastMowingDate ??= this.lastMowingDate;
    purpose ??= this.purpose;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionOrderingTypeLawn>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.id = (id == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(id));
    copy.lastMowingDate = (lastMowingDate == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(lastMowingDate));
    copy.purpose = (purpose == null)
        ? null
        : ((data) {
            return (data as List<TestOperationParametersExtensionFilterByPurpose>).map((data) => data.copyWith()).toList();
          }(purpose));

    return copy;
  }
}

class TestOperationParametersExtensionSeekLawn extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOperationParametersExtensionSeekLawn();

  @override
  String toString() {
    return 'TestOperationParametersExtensionSeekLawn[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOperationParametersExtensionSeekLawn.fromJson(dynamic json) {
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

  static List<TestOperationParametersExtensionSeekLawn> listFromJson(List<dynamic> json) {
    return json == null ? <TestOperationParametersExtensionSeekLawn>[] : json.map((value) => TestOperationParametersExtensionSeekLawn.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionSeekLawn && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionSeekLawn copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOperationParametersExtensionSeekLawn copy = TestOperationParametersExtensionSeekLawn();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOperationParametersExtensionOrderingTypeLawn extends RestSerializable {
  TestOperationParametersExtensionOrderingTypeLawnAttributeEnum attribute;
  bool descending;

  TestOperationParametersExtensionOrderingTypeLawn();

  @override
  String toString() {
    return 'TestOperationParametersExtensionOrderingTypeLawn[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOperationParametersExtensionOrderingTypeLawnAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOperationParametersExtensionOrderingTypeLawn.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOperationParametersExtensionOrderingTypeLawn> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionOrderingTypeLawn>[]
        : json.map((value) => TestOperationParametersExtensionOrderingTypeLawn.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionOrderingTypeLawn && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionOrderingTypeLawn copyWith({
    TestOperationParametersExtensionOrderingTypeLawnAttributeEnum attribute,
    bool descending,
  }) {
    TestOperationParametersExtensionOrderingTypeLawn copy = TestOperationParametersExtensionOrderingTypeLawn();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOperationParametersExtensionOrderingTypeLawnAttributeEnum {
  address,
  id,
  lastMowingDate,
  purpose,
}

extension TestOperationParametersExtensionOrderingTypeLawnAttributeEnumExtension on TestOperationParametersExtensionOrderingTypeLawnAttributeEnum {
  static Map<String, TestOperationParametersExtensionOrderingTypeLawnAttributeEnum> fromMap = {
    'address': TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.address,
    'id': TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.id,
    'lastMowingDate': TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.lastMowingDate,
    'purpose': TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.purpose,
  };
  static Map<TestOperationParametersExtensionOrderingTypeLawnAttributeEnum, String> toMap = {
    TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.address: 'address',
    TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.id: 'id',
    TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.lastMowingDate: 'lastMowingDate',
    TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.purpose: 'purpose',
  };

  String toJson() => toMap[this];

  static TestOperationParametersExtensionOrderingTypeLawnAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionOrderingTypeLawnAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionOrderingTypeLawnAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionOrderingTypeLawnAttributeEnum copyWith(TestOperationParametersExtensionOrderingTypeLawnAttributeEnum instance) =>
      instance;
}

/// Filters
class TestOperationParametersExtensionFilterByBoolean extends RestSerializable {
  bool value;

  TestOperationParametersExtensionFilterByBooleanOperatorEnum operator_;
  TestOperationParametersExtensionFilterByBoolean();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByBoolean[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as bool);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByBooleanOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByBoolean.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByBoolean> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByBoolean>[]
        : json.map((value) => TestOperationParametersExtensionFilterByBoolean.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByBoolean && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByBoolean copyWith({
    bool value,
    TestOperationParametersExtensionFilterByBooleanOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByBoolean copy = TestOperationParametersExtensionFilterByBoolean();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByBooleanOperatorEnum {
  equals,
}

extension TestOperationParametersExtensionFilterByBooleanOperatorEnumExtension on TestOperationParametersExtensionFilterByBooleanOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByBooleanOperatorEnum> fromMap = {
    'equals': TestOperationParametersExtensionFilterByBooleanOperatorEnum.equals,
  };
  static Map<TestOperationParametersExtensionFilterByBooleanOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByBooleanOperatorEnum.equals: 'equals',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByBooleanOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByBooleanOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByBooleanOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByBooleanOperatorEnum copyWith(TestOperationParametersExtensionFilterByBooleanOperatorEnum instance) => instance;
}

class TestOperationParametersExtensionFilterByString extends RestSerializable {
  String value;

  TestOperationParametersExtensionFilterByStringOperatorEnum operator_;
  TestOperationParametersExtensionFilterByString();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByString>[]
        : json.map((value) => TestOperationParametersExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByString && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByString copyWith({
    String value,
    TestOperationParametersExtensionFilterByStringOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByString copy = TestOperationParametersExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension TestOperationParametersExtensionFilterByStringOperatorEnumExtension on TestOperationParametersExtensionFilterByStringOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': TestOperationParametersExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': TestOperationParametersExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': TestOperationParametersExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestOperationParametersExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': TestOperationParametersExtensionFilterByStringOperatorEnum.equal,
    'notEqual': TestOperationParametersExtensionFilterByStringOperatorEnum.notEqual,
    'matches': TestOperationParametersExtensionFilterByStringOperatorEnum.matches,
    'like': TestOperationParametersExtensionFilterByStringOperatorEnum.like,
  };
  static Map<TestOperationParametersExtensionFilterByStringOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    TestOperationParametersExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    TestOperationParametersExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestOperationParametersExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestOperationParametersExtensionFilterByStringOperatorEnum.equal: 'equal',
    TestOperationParametersExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    TestOperationParametersExtensionFilterByStringOperatorEnum.matches: 'matches',
    TestOperationParametersExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByStringOperatorEnum copyWith(TestOperationParametersExtensionFilterByStringOperatorEnum instance) => instance;
}

class TestOperationParametersExtensionFilterByInteger extends RestSerializable {
  int value;

  TestOperationParametersExtensionFilterByIntegerOperatorEnum operator_;
  TestOperationParametersExtensionFilterByInteger();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByInteger[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as int);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByIntegerOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByInteger.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByInteger> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByInteger>[]
        : json.map((value) => TestOperationParametersExtensionFilterByInteger.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByInteger && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByInteger copyWith({
    int value,
    TestOperationParametersExtensionFilterByIntegerOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByInteger copy = TestOperationParametersExtensionFilterByInteger();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByIntegerOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestOperationParametersExtensionFilterByIntegerOperatorEnumExtension on TestOperationParametersExtensionFilterByIntegerOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByIntegerOperatorEnum> fromMap = {
    'lessThan': TestOperationParametersExtensionFilterByIntegerOperatorEnum.lessThan,
    'greaterThan': TestOperationParametersExtensionFilterByIntegerOperatorEnum.greaterThan,
    'lessOrEqual': TestOperationParametersExtensionFilterByIntegerOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestOperationParametersExtensionFilterByIntegerOperatorEnum.greaterOrEqual,
    'equal': TestOperationParametersExtensionFilterByIntegerOperatorEnum.equal,
    'notEqual': TestOperationParametersExtensionFilterByIntegerOperatorEnum.notEqual,
  };
  static Map<TestOperationParametersExtensionFilterByIntegerOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByIntegerOperatorEnum.lessThan: 'lessThan',
    TestOperationParametersExtensionFilterByIntegerOperatorEnum.greaterThan: 'greaterThan',
    TestOperationParametersExtensionFilterByIntegerOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestOperationParametersExtensionFilterByIntegerOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestOperationParametersExtensionFilterByIntegerOperatorEnum.equal: 'equal',
    TestOperationParametersExtensionFilterByIntegerOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByIntegerOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByIntegerOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByIntegerOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByIntegerOperatorEnum copyWith(TestOperationParametersExtensionFilterByIntegerOperatorEnum instance) => instance;
}

class TestOperationParametersExtensionFilterByFlowerType extends RestSerializable {
  TestOperationParametersExtensionFilterByFlowerTypeValueEnum value;

  TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum operator_;
  TestOperationParametersExtensionFilterByFlowerType();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByFlowerType[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : TestOperationParametersExtensionFilterByFlowerTypeValueEnumExtension.fromJson(json[r'value']);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByFlowerTypeOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByFlowerType.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByFlowerType> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByFlowerType>[]
        : json.map((value) => TestOperationParametersExtensionFilterByFlowerType.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByFlowerType && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByFlowerType copyWith({
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum value,
    TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByFlowerType copy = TestOperationParametersExtensionFilterByFlowerType();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByFlowerTypeValueEnum {
  Rose,
  Orchid,
  Daisy,
  Calendula,
  Tulip,
  Dandelion,
}

extension TestOperationParametersExtensionFilterByFlowerTypeValueEnumExtension on TestOperationParametersExtensionFilterByFlowerTypeValueEnum {
  static Map<String, TestOperationParametersExtensionFilterByFlowerTypeValueEnum> fromMap = {
    'Rose': TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Rose,
    'Orchid': TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Orchid,
    'Daisy': TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Daisy,
    'Calendula': TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Calendula,
    'Tulip': TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Tulip,
    'Dandelion': TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Dandelion,
  };
  static Map<TestOperationParametersExtensionFilterByFlowerTypeValueEnum, String> toMap = {
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Rose: 'Rose',
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Orchid: 'Orchid',
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Daisy: 'Daisy',
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Calendula: 'Calendula',
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Tulip: 'Tulip',
    TestOperationParametersExtensionFilterByFlowerTypeValueEnum.Dandelion: 'Dandelion',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByFlowerTypeValueEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByFlowerTypeValueEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByFlowerTypeValueEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByFlowerTypeValueEnum copyWith(TestOperationParametersExtensionFilterByFlowerTypeValueEnum instance) => instance;
}

enum TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum {
  equals,
  notEquals,
}

extension TestOperationParametersExtensionFilterByFlowerTypeOperatorEnumExtension on TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum> fromMap = {
    'equals': TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum.equals,
    'notEquals': TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum.notEquals,
  };
  static Map<TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum.equals: 'equals',
    TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum.notEquals: 'notEquals',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum copyWith(TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum instance) =>
      instance;
}

class TestOperationParametersExtensionFilterByDate extends RestSerializable {
  DateTime value;

  TestOperationParametersExtensionFilterByDateOperatorEnum operator_;
  TestOperationParametersExtensionFilterByDate();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByDate[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as DateTime);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByDateOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByDate.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByDate> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByDate>[]
        : json.map((value) => TestOperationParametersExtensionFilterByDate.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByDate && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByDate copyWith({
    DateTime value,
    TestOperationParametersExtensionFilterByDateOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByDate copy = TestOperationParametersExtensionFilterByDate();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByDateOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestOperationParametersExtensionFilterByDateOperatorEnumExtension on TestOperationParametersExtensionFilterByDateOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByDateOperatorEnum> fromMap = {
    'lessThan': TestOperationParametersExtensionFilterByDateOperatorEnum.lessThan,
    'greaterThan': TestOperationParametersExtensionFilterByDateOperatorEnum.greaterThan,
    'lessOrEqual': TestOperationParametersExtensionFilterByDateOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestOperationParametersExtensionFilterByDateOperatorEnum.greaterOrEqual,
    'equal': TestOperationParametersExtensionFilterByDateOperatorEnum.equal,
    'notEqual': TestOperationParametersExtensionFilterByDateOperatorEnum.notEqual,
  };
  static Map<TestOperationParametersExtensionFilterByDateOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByDateOperatorEnum.lessThan: 'lessThan',
    TestOperationParametersExtensionFilterByDateOperatorEnum.greaterThan: 'greaterThan',
    TestOperationParametersExtensionFilterByDateOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestOperationParametersExtensionFilterByDateOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestOperationParametersExtensionFilterByDateOperatorEnum.equal: 'equal',
    TestOperationParametersExtensionFilterByDateOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByDateOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByDateOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByDateOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByDateOperatorEnum copyWith(TestOperationParametersExtensionFilterByDateOperatorEnum instance) => instance;
}

class TestOperationParametersExtensionFilterByGardenType extends RestSerializable {
  TestOperationParametersExtensionFilterByGardenTypeValueEnum value;

  TestOperationParametersExtensionFilterByGardenTypeOperatorEnum operator_;
  TestOperationParametersExtensionFilterByGardenType();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByGardenType[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : TestOperationParametersExtensionFilterByGardenTypeValueEnumExtension.fromJson(json[r'value']);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByGardenTypeOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByGardenType.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByGardenType> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByGardenType>[]
        : json.map((value) => TestOperationParametersExtensionFilterByGardenType.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByGardenType && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByGardenType copyWith({
    TestOperationParametersExtensionFilterByGardenTypeValueEnum value,
    TestOperationParametersExtensionFilterByGardenTypeOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByGardenType copy = TestOperationParametersExtensionFilterByGardenType();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByGardenTypeValueEnum {
  japanese,
  english,
}

extension TestOperationParametersExtensionFilterByGardenTypeValueEnumExtension on TestOperationParametersExtensionFilterByGardenTypeValueEnum {
  static Map<String, TestOperationParametersExtensionFilterByGardenTypeValueEnum> fromMap = {
    'japanese': TestOperationParametersExtensionFilterByGardenTypeValueEnum.japanese,
    'english': TestOperationParametersExtensionFilterByGardenTypeValueEnum.english,
  };
  static Map<TestOperationParametersExtensionFilterByGardenTypeValueEnum, String> toMap = {
    TestOperationParametersExtensionFilterByGardenTypeValueEnum.japanese: 'japanese',
    TestOperationParametersExtensionFilterByGardenTypeValueEnum.english: 'english',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByGardenTypeValueEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByGardenTypeValueEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByGardenTypeValueEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByGardenTypeValueEnum copyWith(TestOperationParametersExtensionFilterByGardenTypeValueEnum instance) => instance;
}

enum TestOperationParametersExtensionFilterByGardenTypeOperatorEnum {
  equals,
  notEquals,
}

extension TestOperationParametersExtensionFilterByGardenTypeOperatorEnumExtension on TestOperationParametersExtensionFilterByGardenTypeOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByGardenTypeOperatorEnum> fromMap = {
    'equals': TestOperationParametersExtensionFilterByGardenTypeOperatorEnum.equals,
    'notEquals': TestOperationParametersExtensionFilterByGardenTypeOperatorEnum.notEquals,
  };
  static Map<TestOperationParametersExtensionFilterByGardenTypeOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByGardenTypeOperatorEnum.equals: 'equals',
    TestOperationParametersExtensionFilterByGardenTypeOperatorEnum.notEquals: 'notEquals',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByGardenTypeOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByGardenTypeOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByGardenTypeOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByGardenTypeOperatorEnum copyWith(TestOperationParametersExtensionFilterByGardenTypeOperatorEnum instance) =>
      instance;
}

class TestOperationParametersExtensionFilterByPurpose extends RestSerializable {
  TestOperationParametersExtensionFilterByPurposeValueEnum value;

  TestOperationParametersExtensionFilterByPurposeOperatorEnum operator_;
  TestOperationParametersExtensionFilterByPurpose();

  @override
  String toString() {
    return 'TestOperationParametersExtensionFilterByPurpose[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : TestOperationParametersExtensionFilterByPurposeValueEnumExtension.fromJson(json[r'value']);
    operator_ = (json[r'operator'] == null) ? null : TestOperationParametersExtensionFilterByPurposeOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOperationParametersExtensionFilterByPurpose.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOperationParametersExtensionFilterByPurpose> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionFilterByPurpose>[]
        : json.map((value) => TestOperationParametersExtensionFilterByPurpose.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionFilterByPurpose && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionFilterByPurpose copyWith({
    TestOperationParametersExtensionFilterByPurposeValueEnum value,
    TestOperationParametersExtensionFilterByPurposeOperatorEnum operator_,
  }) {
    TestOperationParametersExtensionFilterByPurpose copy = TestOperationParametersExtensionFilterByPurpose();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOperationParametersExtensionFilterByPurposeValueEnum {
  football,
  payground,
  picnic,
}

extension TestOperationParametersExtensionFilterByPurposeValueEnumExtension on TestOperationParametersExtensionFilterByPurposeValueEnum {
  static Map<String, TestOperationParametersExtensionFilterByPurposeValueEnum> fromMap = {
    'football': TestOperationParametersExtensionFilterByPurposeValueEnum.football,
    'payground': TestOperationParametersExtensionFilterByPurposeValueEnum.payground,
    'picnic': TestOperationParametersExtensionFilterByPurposeValueEnum.picnic,
  };
  static Map<TestOperationParametersExtensionFilterByPurposeValueEnum, String> toMap = {
    TestOperationParametersExtensionFilterByPurposeValueEnum.football: 'football',
    TestOperationParametersExtensionFilterByPurposeValueEnum.payground: 'payground',
    TestOperationParametersExtensionFilterByPurposeValueEnum.picnic: 'picnic',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByPurposeValueEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByPurposeValueEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByPurposeValueEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByPurposeValueEnum copyWith(TestOperationParametersExtensionFilterByPurposeValueEnum instance) => instance;
}

enum TestOperationParametersExtensionFilterByPurposeOperatorEnum {
  equals,
  notEquals,
}

extension TestOperationParametersExtensionFilterByPurposeOperatorEnumExtension on TestOperationParametersExtensionFilterByPurposeOperatorEnum {
  static Map<String, TestOperationParametersExtensionFilterByPurposeOperatorEnum> fromMap = {
    'equals': TestOperationParametersExtensionFilterByPurposeOperatorEnum.equals,
    'notEquals': TestOperationParametersExtensionFilterByPurposeOperatorEnum.notEquals,
  };
  static Map<TestOperationParametersExtensionFilterByPurposeOperatorEnum, String> toMap = {
    TestOperationParametersExtensionFilterByPurposeOperatorEnum.equals: 'equals',
    TestOperationParametersExtensionFilterByPurposeOperatorEnum.notEquals: 'notEquals',
  };

  String toJson() => toMap[this];
  static TestOperationParametersExtensionFilterByPurposeOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOperationParametersExtensionFilterByPurposeOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOperationParametersExtensionFilterByPurposeOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOperationParametersExtensionFilterByPurposeOperatorEnum copyWith(TestOperationParametersExtensionFilterByPurposeOperatorEnum instance) => instance;
}

/// Enums
enum TypesGardenTypeRestEnum {
  japanese,
  english,
}

extension TypesGardenTypeRestEnumExtension on TypesGardenTypeRestEnum {
  static Map<String, TypesGardenTypeRestEnum> fromMap = {
    'japanese': TypesGardenTypeRestEnum.japanese,
    'english': TypesGardenTypeRestEnum.english,
  };
  static Map<TypesGardenTypeRestEnum, String> toMap = {
    TypesGardenTypeRestEnum.japanese: 'japanese',
    TypesGardenTypeRestEnum.english: 'english',
  };

  String toJson() => toMap[this];

  static TypesGardenTypeRestEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TypesGardenTypeRestEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TypesGardenTypeRestEnum>[] : json.map((value) => fromJson(value)).toList();

  static TypesGardenTypeRestEnum copyWith(TypesGardenTypeRestEnum instance) => instance;
}

enum TypesFlowerTypeRestEnum {
  Rose,
  Orchid,
  Daisy,
  Calendula,
  Tulip,
  Dandelion,
}

extension TypesFlowerTypeRestEnumExtension on TypesFlowerTypeRestEnum {
  static Map<String, TypesFlowerTypeRestEnum> fromMap = {
    'Rose': TypesFlowerTypeRestEnum.Rose,
    'Orchid': TypesFlowerTypeRestEnum.Orchid,
    'Daisy': TypesFlowerTypeRestEnum.Daisy,
    'Calendula': TypesFlowerTypeRestEnum.Calendula,
    'Tulip': TypesFlowerTypeRestEnum.Tulip,
    'Dandelion': TypesFlowerTypeRestEnum.Dandelion,
  };
  static Map<TypesFlowerTypeRestEnum, String> toMap = {
    TypesFlowerTypeRestEnum.Rose: 'Rose',
    TypesFlowerTypeRestEnum.Orchid: 'Orchid',
    TypesFlowerTypeRestEnum.Daisy: 'Daisy',
    TypesFlowerTypeRestEnum.Calendula: 'Calendula',
    TypesFlowerTypeRestEnum.Tulip: 'Tulip',
    TypesFlowerTypeRestEnum.Dandelion: 'Dandelion',
  };

  String toJson() => toMap[this];

  static TypesFlowerTypeRestEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TypesFlowerTypeRestEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TypesFlowerTypeRestEnum>[] : json.map((value) => fromJson(value)).toList();

  static TypesFlowerTypeRestEnum copyWith(TypesFlowerTypeRestEnum instance) => instance;
}

enum TypesPurposeRestEnum {
  football,
  payground,
  picnic,
}

extension TypesPurposeRestEnumExtension on TypesPurposeRestEnum {
  static Map<String, TypesPurposeRestEnum> fromMap = {
    'football': TypesPurposeRestEnum.football,
    'payground': TypesPurposeRestEnum.payground,
    'picnic': TypesPurposeRestEnum.picnic,
  };
  static Map<TypesPurposeRestEnum, String> toMap = {
    TypesPurposeRestEnum.football: 'football',
    TypesPurposeRestEnum.payground: 'payground',
    TypesPurposeRestEnum.picnic: 'picnic',
  };

  String toJson() => toMap[this];

  static TypesPurposeRestEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TypesPurposeRestEnum> listFromJson(List<dynamic> json) => json == null ? <TypesPurposeRestEnum>[] : json.map((value) => fromJson(value)).toList();

  static TypesPurposeRestEnum copyWith(TypesPurposeRestEnum instance) => instance;
}

/// RangeInputs
class TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers extends RestSerializable {
  dynamic owner;

  TestOperationParametersExtensionQueryCustomizerFlowerInfo queryCustomizer;
  TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers();

  @override
  String toString() {
    return 'TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOperationParametersExtensionQueryCustomizerFlowerInfo.fromJson(json[r'queryCustomizer']);
  }

  TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers>[]
        : json.map((value) => TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers copyWith({
    dynamic owner,
    TestOperationParametersExtensionQueryCustomizerFlowerInfo queryCustomizer,
  }) {
    TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers copy =
        TestOperationParametersExtensionnullGetRangeInputGardenInfoDelicateFlowers();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment extends RestSerializable {
  dynamic owner;

  TestOperationParametersExtensionQueryCustomizerEquipment queryCustomizer;
  TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment();

  @override
  String toString() {
    return 'TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOperationParametersExtensionQueryCustomizerEquipment.fromJson(json[r'queryCustomizer']);
  }

  TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment>[]
        : json.map((value) => TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment copyWith({
    dynamic owner,
    TestOperationParametersExtensionQueryCustomizerEquipment queryCustomizer,
  }) {
    TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment copy = TestOperationParametersExtensionnullGetRangeInputGardenInfoEquipment();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome extends RestSerializable {
  dynamic owner;

  TestOperationParametersExtensionQueryCustomizerGnomeInfo queryCustomizer;
  TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome();

  @override
  String toString() {
    return 'TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOperationParametersExtensionQueryCustomizerGnomeInfo.fromJson(json[r'queryCustomizer']);
  }

  TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome>[]
        : json.map((value) => TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome copyWith({
    dynamic owner,
    TestOperationParametersExtensionQueryCustomizerGnomeInfo queryCustomizer,
  }) {
    TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome copy = TestOperationParametersExtensionnullGetRangeInputGardenInfoExtraGnome();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn extends RestSerializable {
  dynamic owner;

  TestOperationParametersExtensionQueryCustomizerLawn queryCustomizer;
  TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn();

  @override
  String toString() {
    return 'TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOperationParametersExtensionQueryCustomizerLawn.fromJson(json[r'queryCustomizer']);
  }

  TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn>[]
        : json.map((value) => TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn copyWith({
    dynamic owner,
    TestOperationParametersExtensionQueryCustomizerLawn queryCustomizer,
  }) {
    TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn copy = TestOperationParametersExtensionnullGetRangeInputGardenInfoLawn();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome extends RestSerializable {
  dynamic owner;

  TestOperationParametersExtensionQueryCustomizerGnome queryCustomizer;
  TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome();

  @override
  String toString() {
    return 'TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOperationParametersExtensionQueryCustomizerGnome.fromJson(json[r'queryCustomizer']);
  }

  TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome>[]
        : json.map((value) => TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome && runtimeType == other.runtimeType) {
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

  TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome copyWith({
    dynamic owner,
    TestOperationParametersExtensionQueryCustomizerGnome queryCustomizer,
  }) {
    TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome copy = TestOperationParametersExtensionnullGetRangeInputLawnExtraGnome();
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

class TestOperationParametersIdentifier {}
