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
class TestTemplateRefactorExtensionQueryCustomizerDentist extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionSeekDentist seek;
  List<TestTemplateRefactorExtensionOrderingTypeDentist> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionQueryCustomizerDentist();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionQueryCustomizerDentist[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionSeekDentist.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeDentist.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionQueryCustomizerDentist.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionQueryCustomizerDentist> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionQueryCustomizerDentist>[]
        : json.map((value) => TestTemplateRefactorExtensionQueryCustomizerDentist.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionQueryCustomizerDentist && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionQueryCustomizerDentist copyWith({
    String mask,
    TestTemplateRefactorExtensionSeekDentist seek,
    List<TestTemplateRefactorExtensionOrderingTypeDentist> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionQueryCustomizerDentist copy = TestTemplateRefactorExtensionQueryCustomizerDentist();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionOrderingTypeDentist>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionSeekDentist extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionSeekDentist();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionSeekDentist[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionSeekDentist.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionSeekDentist> listFromJson(List<dynamic> json) {
    return json == null ? <TestTemplateRefactorExtensionSeekDentist>[] : json.map((value) => TestTemplateRefactorExtensionSeekDentist.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionSeekDentist && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionSeekDentist copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionSeekDentist copy = TestTemplateRefactorExtensionSeekDentist();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionOrderingTypeDentist extends RestSerializable {
  TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionOrderingTypeDentist();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionOrderingTypeDentist[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionOrderingTypeDentist.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionOrderingTypeDentist> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionOrderingTypeDentist>[]
        : json.map((value) => TestTemplateRefactorExtensionOrderingTypeDentist.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionOrderingTypeDentist && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionOrderingTypeDentist copyWith({
    TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionOrderingTypeDentist copy = TestTemplateRefactorExtensionOrderingTypeDentist();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnumExtension on TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum copyWith(TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionQueryCustomizerFarmer extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionSeekFarmer seek;
  List<TestTemplateRefactorExtensionOrderingTypeFarmer> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionQueryCustomizerFarmer();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionQueryCustomizerFarmer[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionSeekFarmer.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeFarmer.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionQueryCustomizerFarmer.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionQueryCustomizerFarmer> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionQueryCustomizerFarmer>[]
        : json.map((value) => TestTemplateRefactorExtensionQueryCustomizerFarmer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionQueryCustomizerFarmer && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionQueryCustomizerFarmer copyWith({
    String mask,
    TestTemplateRefactorExtensionSeekFarmer seek,
    List<TestTemplateRefactorExtensionOrderingTypeFarmer> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionQueryCustomizerFarmer copy = TestTemplateRefactorExtensionQueryCustomizerFarmer();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionOrderingTypeFarmer>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionSeekFarmer extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionSeekFarmer();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionSeekFarmer[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionSeekFarmer.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionSeekFarmer> listFromJson(List<dynamic> json) {
    return json == null ? <TestTemplateRefactorExtensionSeekFarmer>[] : json.map((value) => TestTemplateRefactorExtensionSeekFarmer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionSeekFarmer && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionSeekFarmer copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionSeekFarmer copy = TestTemplateRefactorExtensionSeekFarmer();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionOrderingTypeFarmer extends RestSerializable {
  TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionOrderingTypeFarmer();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionOrderingTypeFarmer[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionOrderingTypeFarmer.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionOrderingTypeFarmer> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionOrderingTypeFarmer>[]
        : json.map((value) => TestTemplateRefactorExtensionOrderingTypeFarmer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionOrderingTypeFarmer && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionOrderingTypeFarmer copyWith({
    TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionOrderingTypeFarmer copy = TestTemplateRefactorExtensionOrderingTypeFarmer();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnumExtension on TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum copyWith(TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionQueryCustomizerHairDresser extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionSeekHairDresser seek;
  List<TestTemplateRefactorExtensionOrderingTypeHairDresser> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionQueryCustomizerHairDresser();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionQueryCustomizerHairDresser[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionSeekHairDresser.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeHairDresser.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionQueryCustomizerHairDresser.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionQueryCustomizerHairDresser> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionQueryCustomizerHairDresser>[]
        : json.map((value) => TestTemplateRefactorExtensionQueryCustomizerHairDresser.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionQueryCustomizerHairDresser && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionQueryCustomizerHairDresser copyWith({
    String mask,
    TestTemplateRefactorExtensionSeekHairDresser seek,
    List<TestTemplateRefactorExtensionOrderingTypeHairDresser> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionQueryCustomizerHairDresser copy = TestTemplateRefactorExtensionQueryCustomizerHairDresser();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionOrderingTypeHairDresser>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionSeekHairDresser extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionSeekHairDresser();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionSeekHairDresser[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionSeekHairDresser.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionSeekHairDresser> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionSeekHairDresser>[]
        : json.map((value) => TestTemplateRefactorExtensionSeekHairDresser.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionSeekHairDresser && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionSeekHairDresser copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionSeekHairDresser copy = TestTemplateRefactorExtensionSeekHairDresser();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionOrderingTypeHairDresser extends RestSerializable {
  TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionOrderingTypeHairDresser();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionOrderingTypeHairDresser[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionOrderingTypeHairDresser.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionOrderingTypeHairDresser> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionOrderingTypeHairDresser>[]
        : json.map((value) => TestTemplateRefactorExtensionOrderingTypeHairDresser.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionOrderingTypeHairDresser && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionOrderingTypeHairDresser copyWith({
    TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionOrderingTypeHairDresser copy = TestTemplateRefactorExtensionOrderingTypeHairDresser();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnumExtension on TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum copyWith(
          TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionQueryCustomizerOwnerInfo extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionSeekOwnerInfo seek;
  List<TestTemplateRefactorExtensionOrderingTypeOwnerInfo> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionQueryCustomizerOwnerInfo();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionQueryCustomizerOwnerInfo[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionSeekOwnerInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeOwnerInfo.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionQueryCustomizerOwnerInfo.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionQueryCustomizerOwnerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionQueryCustomizerOwnerInfo>[]
        : json.map((value) => TestTemplateRefactorExtensionQueryCustomizerOwnerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionQueryCustomizerOwnerInfo && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionQueryCustomizerOwnerInfo copyWith({
    String mask,
    TestTemplateRefactorExtensionSeekOwnerInfo seek,
    List<TestTemplateRefactorExtensionOrderingTypeOwnerInfo> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionQueryCustomizerOwnerInfo copy = TestTemplateRefactorExtensionQueryCustomizerOwnerInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionOrderingTypeOwnerInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionSeekOwnerInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionSeekOwnerInfo();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionSeekOwnerInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionSeekOwnerInfo.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionSeekOwnerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionSeekOwnerInfo>[]
        : json.map((value) => TestTemplateRefactorExtensionSeekOwnerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionSeekOwnerInfo && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionSeekOwnerInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionSeekOwnerInfo copy = TestTemplateRefactorExtensionSeekOwnerInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionOrderingTypeOwnerInfo extends RestSerializable {
  TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionOrderingTypeOwnerInfo();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionOrderingTypeOwnerInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionOrderingTypeOwnerInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionOrderingTypeOwnerInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionOrderingTypeOwnerInfo>[]
        : json.map((value) => TestTemplateRefactorExtensionOrderingTypeOwnerInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionOrderingTypeOwnerInfo && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionOrderingTypeOwnerInfo copyWith({
    TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionOrderingTypeOwnerInfo copy = TestTemplateRefactorExtensionOrderingTypeOwnerInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnumExtension on TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum copyWith(TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop seek;
  List<TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop copyWith({
    String mask,
    TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop seek,
    List<TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop copy = TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop extends RestSerializable {
  TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop copyWith({
    TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop copy = TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnumExtension
    on TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum copyWith(
          TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket seek;
  List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket> listFromJson(
      List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket>[]
        : json
            .map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket.fromJson(value))
            .toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket &&
        runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket copyWith({
    String mask,
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket seek,
    List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket>)
                .map((data) => data.copyWith())
                .toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket extends RestSerializable {
  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnumExtension.fromJson(
            json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket> listFromJson(
      List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket>[]
        : json
            .map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket.fromJson(value))
            .toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket &&
        runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket copyWith({
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnumExtension
    on TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum fromJson(String key) =>
      key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum> listFromJson(
          List<dynamic> json) =>
      json == null
          ? <TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum>[]
          : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum copyWith(
          TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon seek;
  List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon.fromJson(json[r'_seek']);
    orderBy =
        (json[r'_orderBy'] == null) ? null : TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon copyWith({
    String mask,
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon seek,
    List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon extends RestSerializable {
  TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon copyWith({
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnumExtension
    on TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum fromJson(String key) =>
      key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum> listFromJson(List<dynamic> json) => json == null
      ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum>[]
      : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum copyWith(
          TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic seek;
  List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek =
        (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic copyWith({
    String mask,
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic seek,
    List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic>)
                .map((data) => data.copyWith())
                .toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic extends RestSerializable {
  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnumExtension.fromJson(
            json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic copyWith({
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnumExtension
    on TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum fromJson(String key) =>
      key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum> listFromJson(
          List<dynamic> json) =>
      json == null
          ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum>[]
          : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum copyWith(
          TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum instance) =>
      instance;
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket extends RestSerializable {
  String mask;
  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket seek;
  List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket> orderBy = [];
  List<TestTemplateRefactorExtensionFilterByString> name = [];

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek =
        (json[r'_seek'] == null) ? null : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket.listFromJson(json[r'_orderBy']);
    name = json[r'name'] == null ? null : TestTemplateRefactorExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket copyWith({
    String mask,
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket seek,
    List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket> orderBy,
    List<TestTemplateRefactorExtensionFilterByString> name,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket>)
                .map((data) => data.copyWith())
                .toList();
          }(orderBy));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestTemplateRefactorExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket.fromJson(dynamic json) {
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

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket extends RestSerializable {
  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum attribute;
  bool descending;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnumExtension.fromJson(
            json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket>[]
        : json.map((value) => TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket copyWith({
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum attribute,
    bool descending,
  }) {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket copy =
        TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum {
  name,
}

extension TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnumExtension
    on TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum {
  static Map<String, TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum> fromMap = {
    'name': TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum.name,
  };
  static Map<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum, String> toMap = {
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum fromJson(String key) =>
      key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum> listFromJson(
          List<dynamic> json) =>
      json == null
          ? <TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum>[]
          : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum copyWith(
          TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum instance) =>
      instance;
}

/// Filters
class TestTemplateRefactorExtensionFilterByString extends RestSerializable {
  String value;

  TestTemplateRefactorExtensionFilterByStringOperatorEnum operator_;
  TestTemplateRefactorExtensionFilterByString();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : TestTemplateRefactorExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestTemplateRefactorExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestTemplateRefactorExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionFilterByString>[]
        : json.map((value) => TestTemplateRefactorExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionFilterByString && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionFilterByString copyWith({
    String value,
    TestTemplateRefactorExtensionFilterByStringOperatorEnum operator_,
  }) {
    TestTemplateRefactorExtensionFilterByString copy = TestTemplateRefactorExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestTemplateRefactorExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension TestTemplateRefactorExtensionFilterByStringOperatorEnumExtension on TestTemplateRefactorExtensionFilterByStringOperatorEnum {
  static Map<String, TestTemplateRefactorExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': TestTemplateRefactorExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': TestTemplateRefactorExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': TestTemplateRefactorExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestTemplateRefactorExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': TestTemplateRefactorExtensionFilterByStringOperatorEnum.equal,
    'notEqual': TestTemplateRefactorExtensionFilterByStringOperatorEnum.notEqual,
    'matches': TestTemplateRefactorExtensionFilterByStringOperatorEnum.matches,
    'like': TestTemplateRefactorExtensionFilterByStringOperatorEnum.like,
  };
  static Map<TestTemplateRefactorExtensionFilterByStringOperatorEnum, String> toMap = {
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.equal: 'equal',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.matches: 'matches',
    TestTemplateRefactorExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static TestTemplateRefactorExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestTemplateRefactorExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestTemplateRefactorExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestTemplateRefactorExtensionFilterByStringOperatorEnum copyWith(TestTemplateRefactorExtensionFilterByStringOperatorEnum instance) => instance;
}

/// Enums

/// RangeInputs
class TestTemplateRefactorExtensionnullGetRangeInputDentistShops extends RestSerializable {
  dynamic owner;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic queryCustomizer;
  TestTemplateRefactorExtensionnullGetRangeInputDentistShops();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionnullGetRangeInputDentistShops[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic.fromJson(json[r'queryCustomizer']);
  }

  TestTemplateRefactorExtensionnullGetRangeInputDentistShops.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTemplateRefactorExtensionnullGetRangeInputDentistShops> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionnullGetRangeInputDentistShops>[]
        : json.map((value) => TestTemplateRefactorExtensionnullGetRangeInputDentistShops.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionnullGetRangeInputDentistShops && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionnullGetRangeInputDentistShops copyWith({
    dynamic owner,
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic queryCustomizer,
  }) {
    TestTemplateRefactorExtensionnullGetRangeInputDentistShops copy = TestTemplateRefactorExtensionnullGetRangeInputDentistShops();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation extends RestSerializable {
  dynamic owner;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket queryCustomizer;
  TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket.fromJson(json[r'queryCustomizer']);
  }

  TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation>[]
        : json.map((value) => TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation copyWith({
    dynamic owner,
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket queryCustomizer,
  }) {
    TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation copy =
        TestTemplateRefactorExtensionnullGetRangeInputDentistShopsStrangeNameRelation();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestTemplateRefactorExtensionnullGetRangeInputFarmerShops extends RestSerializable {
  dynamic owner;

  TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket queryCustomizer;
  TestTemplateRefactorExtensionnullGetRangeInputFarmerShops();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionnullGetRangeInputFarmerShops[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket.fromJson(json[r'queryCustomizer']);
  }

  TestTemplateRefactorExtensionnullGetRangeInputFarmerShops.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTemplateRefactorExtensionnullGetRangeInputFarmerShops> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionnullGetRangeInputFarmerShops>[]
        : json.map((value) => TestTemplateRefactorExtensionnullGetRangeInputFarmerShops.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionnullGetRangeInputFarmerShops && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionnullGetRangeInputFarmerShops copyWith({
    dynamic owner,
    TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket queryCustomizer,
  }) {
    TestTemplateRefactorExtensionnullGetRangeInputFarmerShops copy = TestTemplateRefactorExtensionnullGetRangeInputFarmerShops();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops extends RestSerializable {
  dynamic owner;

  TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon queryCustomizer;
  TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon.fromJson(json[r'queryCustomizer']);
  }

  TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops>[]
        : json.map((value) => TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops copyWith({
    dynamic owner,
    TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon queryCustomizer,
  }) {
    TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops copy = TestTemplateRefactorExtensionnullGetRangeInputHairDresserShops();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops extends RestSerializable {
  dynamic owner;

  TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop queryCustomizer;
  TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops();

  @override
  String toString() {
    return 'TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null)
        ? null
        : TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop.fromJson(json[r'queryCustomizer']);
  }

  TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops>[]
        : json.map((value) => TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops && runtimeType == other.runtimeType) {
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

  TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops copyWith({
    dynamic owner,
    TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop queryCustomizer,
  }) {
    TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops copy = TestTemplateRefactorExtensionnullGetRangeInputOwnerInfoShops();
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

class TestTemplateRefactorIdentifier {}
