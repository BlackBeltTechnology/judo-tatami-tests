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
class ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer extends RestSerializable {
  String mask;
  ParameterizedQueryTestExtensionSeekMappedQueryContainer seek;
  List<ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer> orderBy = [];
  List<ParameterizedQueryTestExtensionFilterByString> attribute = [];

  ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer[mask=$mask,seek=$seek,orderBy=$orderBy,attribute=$attribute]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : ParameterizedQueryTestExtensionSeekMappedQueryContainer.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer.listFromJson(json[r'_orderBy']);
    attribute = json[r'attribute'] == null ? null : ParameterizedQueryTestExtensionFilterByString.listFromJson(json[r'attribute']);
  }

  ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'attribute'] = attribute != null ? attribute.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer>[]
        : json.map((value) => ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(attribute, other.attribute);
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
    if (attribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(attribute);
    }

    return hashCode;
  }

  ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer copyWith({
    String mask,
    ParameterizedQueryTestExtensionSeekMappedQueryContainer seek,
    List<ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer> orderBy,
    List<ParameterizedQueryTestExtensionFilterByString> attribute,
  }) {
    ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer copy = ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    attribute ??= this.attribute;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.attribute = (attribute == null)
        ? null
        : ((data) {
            return (data as List<ParameterizedQueryTestExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(attribute));

    return copy;
  }
}

class ParameterizedQueryTestExtensionSeekMappedQueryContainer extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  ParameterizedQueryTestExtensionSeekMappedQueryContainer();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionSeekMappedQueryContainer[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  ParameterizedQueryTestExtensionSeekMappedQueryContainer.fromJson(dynamic json) {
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

  static List<ParameterizedQueryTestExtensionSeekMappedQueryContainer> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionSeekMappedQueryContainer>[]
        : json.map((value) => ParameterizedQueryTestExtensionSeekMappedQueryContainer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionSeekMappedQueryContainer && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionSeekMappedQueryContainer copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    ParameterizedQueryTestExtensionSeekMappedQueryContainer copy = ParameterizedQueryTestExtensionSeekMappedQueryContainer();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer extends RestSerializable {
  ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum attribute;
  bool descending;

  ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null)
        ? null
        : ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer>[]
        : json.map((value) => ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer copyWith({
    ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum attribute,
    bool descending,
  }) {
    ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer copy = ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainer();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum {
  attribute,
}

extension ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnumExtension
    on ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum {
  static Map<String, ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum> fromMap = {
    'attribute': ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum.attribute,
  };
  static Map<ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum, String> toMap = {
    ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum.attribute: 'attribute',
  };

  String toJson() => toMap[this];

  static ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum copyWith(
          ParameterizedQueryTestExtensionOrderingTypeMappedQueryContainerAttributeEnum instance) =>
      instance;
}

class ParameterizedQueryTestExtensionQueryCustomizerQueryContainer extends RestSerializable {
  String mask;
  ParameterizedQueryTestExtensionSeekQueryContainer seek;
  List<ParameterizedQueryTestExtensionOrderingTypeQueryContainer> orderBy = [];
  List<ParameterizedQueryTestExtensionFilterByString> attribute = [];

  ParameterizedQueryTestExtensionQueryCustomizerQueryContainer();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionQueryCustomizerQueryContainer[mask=$mask,seek=$seek,orderBy=$orderBy,attribute=$attribute]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : ParameterizedQueryTestExtensionSeekQueryContainer.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : ParameterizedQueryTestExtensionOrderingTypeQueryContainer.listFromJson(json[r'_orderBy']);
    attribute = json[r'attribute'] == null ? null : ParameterizedQueryTestExtensionFilterByString.listFromJson(json[r'attribute']);
  }

  ParameterizedQueryTestExtensionQueryCustomizerQueryContainer.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'attribute'] = attribute != null ? attribute.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<ParameterizedQueryTestExtensionQueryCustomizerQueryContainer> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionQueryCustomizerQueryContainer>[]
        : json.map((value) => ParameterizedQueryTestExtensionQueryCustomizerQueryContainer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionQueryCustomizerQueryContainer && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(attribute, other.attribute);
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
    if (attribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(attribute);
    }

    return hashCode;
  }

  ParameterizedQueryTestExtensionQueryCustomizerQueryContainer copyWith({
    String mask,
    ParameterizedQueryTestExtensionSeekQueryContainer seek,
    List<ParameterizedQueryTestExtensionOrderingTypeQueryContainer> orderBy,
    List<ParameterizedQueryTestExtensionFilterByString> attribute,
  }) {
    ParameterizedQueryTestExtensionQueryCustomizerQueryContainer copy = ParameterizedQueryTestExtensionQueryCustomizerQueryContainer();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    attribute ??= this.attribute;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<ParameterizedQueryTestExtensionOrderingTypeQueryContainer>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.attribute = (attribute == null)
        ? null
        : ((data) {
            return (data as List<ParameterizedQueryTestExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(attribute));

    return copy;
  }
}

class ParameterizedQueryTestExtensionSeekQueryContainer extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  ParameterizedQueryTestExtensionSeekQueryContainer();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionSeekQueryContainer[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  ParameterizedQueryTestExtensionSeekQueryContainer.fromJson(dynamic json) {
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

  static List<ParameterizedQueryTestExtensionSeekQueryContainer> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionSeekQueryContainer>[]
        : json.map((value) => ParameterizedQueryTestExtensionSeekQueryContainer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionSeekQueryContainer && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionSeekQueryContainer copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    ParameterizedQueryTestExtensionSeekQueryContainer copy = ParameterizedQueryTestExtensionSeekQueryContainer();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class ParameterizedQueryTestExtensionOrderingTypeQueryContainer extends RestSerializable {
  ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum attribute;
  bool descending;

  ParameterizedQueryTestExtensionOrderingTypeQueryContainer();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionOrderingTypeQueryContainer[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute =
        (json[r'attribute'] == null) ? null : ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  ParameterizedQueryTestExtensionOrderingTypeQueryContainer.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<ParameterizedQueryTestExtensionOrderingTypeQueryContainer> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionOrderingTypeQueryContainer>[]
        : json.map((value) => ParameterizedQueryTestExtensionOrderingTypeQueryContainer.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionOrderingTypeQueryContainer && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionOrderingTypeQueryContainer copyWith({
    ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum attribute,
    bool descending,
  }) {
    ParameterizedQueryTestExtensionOrderingTypeQueryContainer copy = ParameterizedQueryTestExtensionOrderingTypeQueryContainer();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum {
  attribute,
}

extension ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnumExtension
    on ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum {
  static Map<String, ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum> fromMap = {
    'attribute': ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum.attribute,
  };
  static Map<ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum, String> toMap = {
    ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum.attribute: 'attribute',
  };

  String toJson() => toMap[this];

  static ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum copyWith(
          ParameterizedQueryTestExtensionOrderingTypeQueryContainerAttributeEnum instance) =>
      instance;
}

class ParameterizedQueryTestExtensionQueryCustomizerQueryResult extends RestSerializable {
  String mask;
  ParameterizedQueryTestExtensionSeekQueryResult seek;

  ParameterizedQueryTestExtensionQueryCustomizerQueryResult();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionQueryCustomizerQueryResult[mask=$mask,seek=$seek,,,]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : ParameterizedQueryTestExtensionSeekQueryResult.fromJson(json[r'_seek']);
  }

  ParameterizedQueryTestExtensionQueryCustomizerQueryResult.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;

    return json;
  }

  static List<ParameterizedQueryTestExtensionQueryCustomizerQueryResult> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionQueryCustomizerQueryResult>[]
        : json.map((value) => ParameterizedQueryTestExtensionQueryCustomizerQueryResult.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionQueryCustomizerQueryResult && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionQueryCustomizerQueryResult copyWith({
    String mask,
    ParameterizedQueryTestExtensionSeekQueryResult seek,
  }) {
    ParameterizedQueryTestExtensionQueryCustomizerQueryResult copy = ParameterizedQueryTestExtensionQueryCustomizerQueryResult();
    seek ??= this.seek;
    mask ??= this.mask;

    copy.mask = mask;
    copy.seek = seek?.copyWith();

    return copy;
  }
}

class ParameterizedQueryTestExtensionSeekQueryResult extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  ParameterizedQueryTestExtensionSeekQueryResult();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionSeekQueryResult[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  ParameterizedQueryTestExtensionSeekQueryResult.fromJson(dynamic json) {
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

  static List<ParameterizedQueryTestExtensionSeekQueryResult> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionSeekQueryResult>[]
        : json.map((value) => ParameterizedQueryTestExtensionSeekQueryResult.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionSeekQueryResult && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionSeekQueryResult copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    ParameterizedQueryTestExtensionSeekQueryResult copy = ParameterizedQueryTestExtensionSeekQueryResult();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class ParameterizedQueryTestExtensionQueryCustomizerTester extends RestSerializable {
  String mask;
  ParameterizedQueryTestExtensionSeekTester seek;
  List<ParameterizedQueryTestExtensionOrderingTypeTester> orderBy = [];
  List<ParameterizedQueryTestExtensionFilterByString> attribute = [];

  ParameterizedQueryTestExtensionQueryCustomizerTester();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionQueryCustomizerTester[mask=$mask,seek=$seek,orderBy=$orderBy,attribute=$attribute]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : ParameterizedQueryTestExtensionSeekTester.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : ParameterizedQueryTestExtensionOrderingTypeTester.listFromJson(json[r'_orderBy']);
    attribute = json[r'attribute'] == null ? null : ParameterizedQueryTestExtensionFilterByString.listFromJson(json[r'attribute']);
  }

  ParameterizedQueryTestExtensionQueryCustomizerTester.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'attribute'] = attribute != null ? attribute.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<ParameterizedQueryTestExtensionQueryCustomizerTester> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionQueryCustomizerTester>[]
        : json.map((value) => ParameterizedQueryTestExtensionQueryCustomizerTester.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionQueryCustomizerTester && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(attribute, other.attribute);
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
    if (attribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(attribute);
    }

    return hashCode;
  }

  ParameterizedQueryTestExtensionQueryCustomizerTester copyWith({
    String mask,
    ParameterizedQueryTestExtensionSeekTester seek,
    List<ParameterizedQueryTestExtensionOrderingTypeTester> orderBy,
    List<ParameterizedQueryTestExtensionFilterByString> attribute,
  }) {
    ParameterizedQueryTestExtensionQueryCustomizerTester copy = ParameterizedQueryTestExtensionQueryCustomizerTester();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    attribute ??= this.attribute;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<ParameterizedQueryTestExtensionOrderingTypeTester>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.attribute = (attribute == null)
        ? null
        : ((data) {
            return (data as List<ParameterizedQueryTestExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(attribute));

    return copy;
  }
}

class ParameterizedQueryTestExtensionSeekTester extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  ParameterizedQueryTestExtensionSeekTester();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionSeekTester[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  ParameterizedQueryTestExtensionSeekTester.fromJson(dynamic json) {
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

  static List<ParameterizedQueryTestExtensionSeekTester> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionSeekTester>[]
        : json.map((value) => ParameterizedQueryTestExtensionSeekTester.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionSeekTester && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionSeekTester copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    ParameterizedQueryTestExtensionSeekTester copy = ParameterizedQueryTestExtensionSeekTester();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class ParameterizedQueryTestExtensionOrderingTypeTester extends RestSerializable {
  ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum attribute;
  bool descending;

  ParameterizedQueryTestExtensionOrderingTypeTester();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionOrderingTypeTester[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  ParameterizedQueryTestExtensionOrderingTypeTester.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<ParameterizedQueryTestExtensionOrderingTypeTester> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionOrderingTypeTester>[]
        : json.map((value) => ParameterizedQueryTestExtensionOrderingTypeTester.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionOrderingTypeTester && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionOrderingTypeTester copyWith({
    ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum attribute,
    bool descending,
  }) {
    ParameterizedQueryTestExtensionOrderingTypeTester copy = ParameterizedQueryTestExtensionOrderingTypeTester();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum {
  attribute,
}

extension ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnumExtension on ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum {
  static Map<String, ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum> fromMap = {
    'attribute': ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum.attribute,
  };
  static Map<ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum, String> toMap = {
    ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum.attribute: 'attribute',
  };

  String toJson() => toMap[this];

  static ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum copyWith(ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum instance) =>
      instance;
}

/// Filters
class ParameterizedQueryTestExtensionFilterByString extends RestSerializable {
  String value;

  ParameterizedQueryTestExtensionFilterByStringOperatorEnum operator_;
  ParameterizedQueryTestExtensionFilterByString();

  @override
  String toString() {
    return 'ParameterizedQueryTestExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : ParameterizedQueryTestExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  ParameterizedQueryTestExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_?.toJson();
    return json;
  }

  static List<ParameterizedQueryTestExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null
        ? <ParameterizedQueryTestExtensionFilterByString>[]
        : json.map((value) => ParameterizedQueryTestExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is ParameterizedQueryTestExtensionFilterByString && runtimeType == other.runtimeType) {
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

  ParameterizedQueryTestExtensionFilterByString copyWith({
    String value,
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum operator_,
  }) {
    ParameterizedQueryTestExtensionFilterByString copy = ParameterizedQueryTestExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum ParameterizedQueryTestExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension ParameterizedQueryTestExtensionFilterByStringOperatorEnumExtension on ParameterizedQueryTestExtensionFilterByStringOperatorEnum {
  static Map<String, ParameterizedQueryTestExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.equal,
    'notEqual': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.notEqual,
    'matches': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.matches,
    'like': ParameterizedQueryTestExtensionFilterByStringOperatorEnum.like,
  };
  static Map<ParameterizedQueryTestExtensionFilterByStringOperatorEnum, String> toMap = {
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.equal: 'equal',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.matches: 'matches',
    ParameterizedQueryTestExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static ParameterizedQueryTestExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<ParameterizedQueryTestExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <ParameterizedQueryTestExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static ParameterizedQueryTestExtensionFilterByStringOperatorEnum copyWith(ParameterizedQueryTestExtensionFilterByStringOperatorEnum instance) => instance;
}

/// Enums

/// RangeInputs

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

class JudoToken extends RestSerializable {
  String token;

  JudoToken();

  @override
  String toString() {
    return 'JudoToken[token=$token, ]';
  }

  fromJson(dynamic json) {
    if (json == null) return;

    token = (json[r'token'] == null) ? null : (json[r'token'] as String);
  }

  JudoToken.fromJson(dynamic json) {
    fromJson(json);
  }

  dynamic toJson() {
    final json = <String, dynamic>{};
    if (token != null) {
      json[r'token'] = token;
    } else {
      json[r'token'] = null;
    }
    return json;
  }

  static List<JudoToken> listFromJson(List<dynamic> json) {
    return json == null ? <JudoToken>[] : json.map((value) => JudoToken.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is JudoToken && runtimeType == other.runtimeType) {
      return token == other.token;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (token != null) {
      hashCode = hashCode * 31 + token.hashCode;
    }

    return hashCode;
  }

  JudoToken copyWith({
    String token,
  }) {
    JudoToken copy = JudoToken();
    token ??= this.token;

    copy.token = token;

    return copy;
  }
}

class JudoUploadFile extends RestSerializable {
  String cType;

  String field;

  String id;

  String name;

  int size;

  String token;

  String url;

  JudoUploadFile();

  @override
  String toString() {
    return 'JudoUploadFile[cType=$cType, field=$field, id=$id, name=$name, size=$size, token=$token, url=$url,]';
  }

  fromJson(dynamic json) async {
    if (json == null) return;
    cType = (json[r'cType'] == null) ? null : (json[r'cType'] as String);
    field = (json[r'field'] == null) ? null : (json[r'field'] as String);
    id = (json[r'id'] == null) ? null : (json[r'id'] as String);
    name = (json[r'name'] == null) ? null : (json[r'name'] as String);
    size = (json[r'size'] == null) ? null : (json[r'size'] as int);
    token = (json[r'token'] == null) ? null : (json[r'token'] as String);
    url = (json[r'url'] == null) ? null : (json[r'url'] as String);
  }

  JudoUploadFile.fromJson(Map<String, dynamic> json) {
    fromJson(json);
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'cType'] = cType != null ? cType : null;
    json[r'field'] = field != null ? field : null;
    json[r'id'] = id != null ? id : null;
    json[r'name'] = name != null ? name : null;
    json[r'size'] = size != null ? size : null;
    json[r'token'] = token != null ? token : null;
    json[r'url'] = url != null ? url : null;
    return json;
  }

  static List<JudoUploadFile> listFromJson(List<dynamic> json) {
    return json == null ? <JudoUploadFile>[] : json.map((value) => JudoUploadFile.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is JudoUploadFile && runtimeType == other.runtimeType) {
      return cType == other.cType &&
          field == other.field &&
          id == other.id &&
          name == other.name &&
          size == other.size &&
          token == other.token &&
          url == other.url;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (cType != null) {
      hashCode = hashCode * 31 + cType.hashCode;
    }

    if (field != null) {
      hashCode = hashCode * 31 + field.hashCode;
    }

    if (id != null) {
      hashCode = hashCode * 31 + id.hashCode;
    }

    if (name != null) {
      hashCode = hashCode * 31 + name.hashCode;
    }

    if (size != null) {
      hashCode = hashCode * 31 + size.hashCode;
    }

    if (token != null) {
      hashCode = hashCode * 31 + token.hashCode;
    }

    if (url != null) {
      hashCode = hashCode * 31 + url.hashCode;
    }

    return hashCode;
  }

  JudoUploadFile copyWith({
    String cType,
    String field,
    String id,
    String name,
    int size,
    String token,
    String url,
  }) {
    JudoUploadFile copy = JudoUploadFile();
    cType ??= this.cType;
    field ??= this.field;
    id ??= this.id;
    name ??= this.name;
    size ??= this.size;
    token ??= this.token;
    url ??= this.url;

    copy.cType = cType;
    copy.field = field;
    copy.id = id;
    copy.name = name;
    copy.size = size;
    copy.token = token;
    copy.url = url;

    return copy;
  }
}

class JudoUploadData extends RestSerializable {
  List<JudoUploadFile> files = [];
  String finished;

  JudoUploadData();

  @override
  String toString() {
    return 'JudoUploadData[files=$files, finished=$finished, ]';
  }

  fromJson(dynamic json) {
    if (json == null) return;

    {
      finished = (json[r'finished'] == null) ? null : (json[r'finished'] as String);
      final _jsonData = json[r'files'];
      files = (_jsonData == null)
          ? null
          : ((dynamic data) {
              return JudoUploadFile.listFromJson(data);
            }(_jsonData));
    }
  }

  JudoUploadData.fromJson(Map<String, dynamic> json) {
    fromJson(json);
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (files != null) {
      json[r'files'] = files.map((v) => v.toJson()).toList();
    } else {
      json[r'files'] = null;
    }
    if (finished != null) {
      json[r'finished'] = finished;
    } else {
      json[r'finished'] = null;
    }
    return json;
  }

  static List<JudoUploadData> listFromJson(List<dynamic> json) {
    return json == null ? <JudoUploadData>[] : json.map((value) => JudoUploadData.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is JudoUploadData && runtimeType == other.runtimeType) {
      return const ListEquality().equals(files, other.files) && finished == other.finished;
    }

    return false;
  }

  @override
  int get hashCode {
    var hashCode = runtimeType.hashCode;

    if (files != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(files);
    }

    if (finished != null) {
      hashCode = hashCode * 31 + finished.hashCode;
    }

    return hashCode;
  }

  JudoUploadData copyWith({String finished, List<JudoUploadFile> files}) {
    JudoUploadData copy = JudoUploadData();
    files ??= this.files;
    finished ??= this.finished;

    copy.files = (files == null)
        ? null
        : ((data) {
            return (data as List<JudoUploadFile>).map((data) => data.copyWith()).toList();
          }(files));
    copy.finished = finished;

    return copy;
  }
}

class JudoDownloadFile {
  Blob file;
  String filename;

  JudoDownloadFile(this.file, this.filename);
}

class ParameterizedQueryTestIdentifier {}
