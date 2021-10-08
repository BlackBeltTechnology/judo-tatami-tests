part of testActor.rest;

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
class FormsTestExtensionTestQueryCustomizerActionInput extends RestSerializable {
  String mask;
  FormsTestExtensionTestSeekActionInput seek;

  FormsTestExtensionTestQueryCustomizerActionInput();

  @override
  String toString() {
    return 'FormsTestExtensionTestQueryCustomizerActionInput[mask=$mask,seek=$seek,,]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : FormsTestExtensionTestSeekActionInput.fromJson(json[r'_seek']);
  }

  FormsTestExtensionTestQueryCustomizerActionInput.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;

    return json;
  }

  static List<FormsTestExtensionTestQueryCustomizerActionInput> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestQueryCustomizerActionInput>[]
        : json.map((value) => FormsTestExtensionTestQueryCustomizerActionInput.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestQueryCustomizerActionInput && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestQueryCustomizerActionInput copyWith({
    String mask,
    FormsTestExtensionTestSeekActionInput seek,
  }) {
    FormsTestExtensionTestQueryCustomizerActionInput copy = FormsTestExtensionTestQueryCustomizerActionInput();
    seek ??= this.seek;
    mask ??= this.mask;

    copy.mask = mask;
    copy.seek = seek?.copyWith();

    return copy;
  }
}

class FormsTestExtensionTestSeekActionInput extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  FormsTestExtensionTestSeekActionInput();

  @override
  String toString() {
    return 'FormsTestExtensionTestSeekActionInput[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  FormsTestExtensionTestSeekActionInput.fromJson(dynamic json) {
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

  static List<FormsTestExtensionTestSeekActionInput> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionTestSeekActionInput>[] : json.map((value) => FormsTestExtensionTestSeekActionInput.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestSeekActionInput && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestSeekActionInput copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    FormsTestExtensionTestSeekActionInput copy = FormsTestExtensionTestSeekActionInput();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class FormsTestExtensionTestQueryCustomizerOtherAssocTO extends RestSerializable {
  String mask;
  FormsTestExtensionTestSeekOtherAssocTO seek;
  List<FormsTestExtensionTestOrderingTypeOtherAssocTO> orderBy = [];
  List<FormsTestExtensionFilterByString> attributeeeeee = [];
  List<FormsTestExtensionFilterByInteger> integeeeeer = [];

  FormsTestExtensionTestQueryCustomizerOtherAssocTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestQueryCustomizerOtherAssocTO[mask=$mask,seek=$seek,orderBy=$orderBy,attributeeeeee=$attributeeeeee,integeeeeer=$integeeeeer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : FormsTestExtensionTestSeekOtherAssocTO.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : FormsTestExtensionTestOrderingTypeOtherAssocTO.listFromJson(json[r'_orderBy']);
    attributeeeeee = json[r'attributeeeeee'] == null ? null : FormsTestExtensionFilterByString.listFromJson(json[r'attributeeeeee']);
    integeeeeer = json[r'integeeeeer'] == null ? null : FormsTestExtensionFilterByInteger.listFromJson(json[r'integeeeeer']);
  }

  FormsTestExtensionTestQueryCustomizerOtherAssocTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'attributeeeeee'] = attributeeeeee != null ? attributeeeeee.map((v) => v.toJson()).toList() : null;
    json[r'integeeeeer'] = integeeeeer != null ? integeeeeer.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<FormsTestExtensionTestQueryCustomizerOtherAssocTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestQueryCustomizerOtherAssocTO>[]
        : json.map((value) => FormsTestExtensionTestQueryCustomizerOtherAssocTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestQueryCustomizerOtherAssocTO && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(attributeeeeee, other.attributeeeeee) &&
          const ListEquality().equals(integeeeeer, other.integeeeeer);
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
    if (attributeeeeee != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(attributeeeeee);
    }
    if (integeeeeer != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(integeeeeer);
    }

    return hashCode;
  }

  FormsTestExtensionTestQueryCustomizerOtherAssocTO copyWith({
    String mask,
    FormsTestExtensionTestSeekOtherAssocTO seek,
    List<FormsTestExtensionTestOrderingTypeOtherAssocTO> orderBy,
    List<FormsTestExtensionFilterByString> attributeeeeee,
    List<FormsTestExtensionFilterByInteger> integeeeeer,
  }) {
    FormsTestExtensionTestQueryCustomizerOtherAssocTO copy = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    attributeeeeee ??= this.attributeeeeee;
    integeeeeer ??= this.integeeeeer;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionTestOrderingTypeOtherAssocTO>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.attributeeeeee = (attributeeeeee == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(attributeeeeee));
    copy.integeeeeer = (integeeeeer == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(integeeeeer));

    return copy;
  }
}

class FormsTestExtensionTestSeekOtherAssocTO extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  FormsTestExtensionTestSeekOtherAssocTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestSeekOtherAssocTO[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  FormsTestExtensionTestSeekOtherAssocTO.fromJson(dynamic json) {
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

  static List<FormsTestExtensionTestSeekOtherAssocTO> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionTestSeekOtherAssocTO>[] : json.map((value) => FormsTestExtensionTestSeekOtherAssocTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestSeekOtherAssocTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestSeekOtherAssocTO copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    FormsTestExtensionTestSeekOtherAssocTO copy = FormsTestExtensionTestSeekOtherAssocTO();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class FormsTestExtensionTestOrderingTypeOtherAssocTO extends RestSerializable {
  FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum attribute;
  bool descending;

  FormsTestExtensionTestOrderingTypeOtherAssocTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestOrderingTypeOtherAssocTO[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  FormsTestExtensionTestOrderingTypeOtherAssocTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<FormsTestExtensionTestOrderingTypeOtherAssocTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestOrderingTypeOtherAssocTO>[]
        : json.map((value) => FormsTestExtensionTestOrderingTypeOtherAssocTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestOrderingTypeOtherAssocTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestOrderingTypeOtherAssocTO copyWith({
    FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum attribute,
    bool descending,
  }) {
    FormsTestExtensionTestOrderingTypeOtherAssocTO copy = FormsTestExtensionTestOrderingTypeOtherAssocTO();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum {
  attributeeeeee,
  integeeeeer,
}

extension FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnumExtension on FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum {
  static Map<String, FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum> fromMap = {
    'attributeeeeee': FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.attributeeeeee,
    'integeeeeer': FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.integeeeeer,
  };
  static Map<FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum, String> toMap = {
    FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.attributeeeeee: 'attributeeeeee',
    FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.integeeeeer: 'integeeeeer',
  };

  String toJson() => toMap[this];

  static FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum copyWith(FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum instance) => instance;
}

class FormsTestExtensionTestQueryCustomizerOtherTO extends RestSerializable {
  String mask;
  FormsTestExtensionTestSeekOtherTO seek;
  List<FormsTestExtensionTestOrderingTypeOtherTO> orderBy = [];
  List<FormsTestExtensionFilterByString> attr1 = [];
  List<FormsTestExtensionFilterByInteger> attr2 = [];

  FormsTestExtensionTestQueryCustomizerOtherTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestQueryCustomizerOtherTO[mask=$mask,seek=$seek,orderBy=$orderBy,attr1=$attr1,attr2=$attr2]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : FormsTestExtensionTestSeekOtherTO.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : FormsTestExtensionTestOrderingTypeOtherTO.listFromJson(json[r'_orderBy']);
    attr1 = json[r'attr1'] == null ? null : FormsTestExtensionFilterByString.listFromJson(json[r'attr1']);
    attr2 = json[r'attr2'] == null ? null : FormsTestExtensionFilterByInteger.listFromJson(json[r'attr2']);
  }

  FormsTestExtensionTestQueryCustomizerOtherTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'attr1'] = attr1 != null ? attr1.map((v) => v.toJson()).toList() : null;
    json[r'attr2'] = attr2 != null ? attr2.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<FormsTestExtensionTestQueryCustomizerOtherTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestQueryCustomizerOtherTO>[]
        : json.map((value) => FormsTestExtensionTestQueryCustomizerOtherTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestQueryCustomizerOtherTO && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(attr1, other.attr1) &&
          const ListEquality().equals(attr2, other.attr2);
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
    if (attr1 != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(attr1);
    }
    if (attr2 != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(attr2);
    }

    return hashCode;
  }

  FormsTestExtensionTestQueryCustomizerOtherTO copyWith({
    String mask,
    FormsTestExtensionTestSeekOtherTO seek,
    List<FormsTestExtensionTestOrderingTypeOtherTO> orderBy,
    List<FormsTestExtensionFilterByString> attr1,
    List<FormsTestExtensionFilterByInteger> attr2,
  }) {
    FormsTestExtensionTestQueryCustomizerOtherTO copy = FormsTestExtensionTestQueryCustomizerOtherTO();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    attr1 ??= this.attr1;
    attr2 ??= this.attr2;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionTestOrderingTypeOtherTO>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.attr1 = (attr1 == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(attr1));
    copy.attr2 = (attr2 == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(attr2));

    return copy;
  }
}

class FormsTestExtensionTestSeekOtherTO extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  FormsTestExtensionTestSeekOtherTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestSeekOtherTO[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  FormsTestExtensionTestSeekOtherTO.fromJson(dynamic json) {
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

  static List<FormsTestExtensionTestSeekOtherTO> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionTestSeekOtherTO>[] : json.map((value) => FormsTestExtensionTestSeekOtherTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestSeekOtherTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestSeekOtherTO copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    FormsTestExtensionTestSeekOtherTO copy = FormsTestExtensionTestSeekOtherTO();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class FormsTestExtensionTestOrderingTypeOtherTO extends RestSerializable {
  FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum attribute;
  bool descending;

  FormsTestExtensionTestOrderingTypeOtherTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestOrderingTypeOtherTO[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : FormsTestExtensionTestOrderingTypeOtherTOAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  FormsTestExtensionTestOrderingTypeOtherTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<FormsTestExtensionTestOrderingTypeOtherTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestOrderingTypeOtherTO>[]
        : json.map((value) => FormsTestExtensionTestOrderingTypeOtherTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestOrderingTypeOtherTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestOrderingTypeOtherTO copyWith({
    FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum attribute,
    bool descending,
  }) {
    FormsTestExtensionTestOrderingTypeOtherTO copy = FormsTestExtensionTestOrderingTypeOtherTO();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum {
  attr1,
  attr2,
}

extension FormsTestExtensionTestOrderingTypeOtherTOAttributeEnumExtension on FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum {
  static Map<String, FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum> fromMap = {
    'attr1': FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum.attr1,
    'attr2': FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum.attr2,
  };
  static Map<FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum, String> toMap = {
    FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum.attr1: 'attr1',
    FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum.attr2: 'attr2',
  };

  String toJson() => toMap[this];

  static FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum copyWith(FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum instance) => instance;
}

class FormsTestExtensionTestQueryCustomizerTestFormTO extends RestSerializable {
  String mask;
  FormsTestExtensionTestSeekTestFormTO seek;
  List<FormsTestExtensionTestOrderingTypeTestFormTO> orderBy = [];
  List<FormsTestExtensionFilterByBoolean> booleanAttribute = [];
  List<FormsTestExtensionFilterByDate> dateAttribute = [];
  List<FormsTestExtensionFilterByInteger> integerAttribute = [];
  List<FormsTestExtensionFilterByBoolean> integerEnabler = [];
  List<FormsTestExtensionFilterByString> stringAttribute = [];
  List<FormsTestExtensionFilterByText> textAttribute = [];
  List<FormsTestExtensionFilterByBoolean> timeStampEnabler = [];
  List<FormsTestExtensionFilterByTimestamp> timestampAttribute = [];

  FormsTestExtensionTestQueryCustomizerTestFormTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestQueryCustomizerTestFormTO[mask=$mask,seek=$seek,orderBy=$orderBy,booleanAttribute=$booleanAttribute,dateAttribute=$dateAttribute,integerAttribute=$integerAttribute,integerEnabler=$integerEnabler,stringAttribute=$stringAttribute,,textAttribute=$textAttribute,timeStampEnabler=$timeStampEnabler,timestampAttribute=$timestampAttribute]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : FormsTestExtensionTestSeekTestFormTO.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : FormsTestExtensionTestOrderingTypeTestFormTO.listFromJson(json[r'_orderBy']);
    booleanAttribute = json[r'booleanAttribute'] == null ? null : FormsTestExtensionFilterByBoolean.listFromJson(json[r'booleanAttribute']);
    dateAttribute = json[r'dateAttribute'] == null ? null : FormsTestExtensionFilterByDate.listFromJson(json[r'dateAttribute']);
    integerAttribute = json[r'integerAttribute'] == null ? null : FormsTestExtensionFilterByInteger.listFromJson(json[r'integerAttribute']);
    integerEnabler = json[r'integerEnabler'] == null ? null : FormsTestExtensionFilterByBoolean.listFromJson(json[r'integerEnabler']);
    stringAttribute = json[r'stringAttribute'] == null ? null : FormsTestExtensionFilterByString.listFromJson(json[r'stringAttribute']);
    textAttribute = json[r'textAttribute'] == null ? null : FormsTestExtensionFilterByText.listFromJson(json[r'textAttribute']);
    timeStampEnabler = json[r'timeStampEnabler'] == null ? null : FormsTestExtensionFilterByBoolean.listFromJson(json[r'timeStampEnabler']);
    timestampAttribute = json[r'timestampAttribute'] == null ? null : FormsTestExtensionFilterByTimestamp.listFromJson(json[r'timestampAttribute']);
  }

  FormsTestExtensionTestQueryCustomizerTestFormTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'booleanAttribute'] = booleanAttribute != null ? booleanAttribute.map((v) => v.toJson()).toList() : null;
    json[r'dateAttribute'] = dateAttribute != null ? dateAttribute.map((v) => v.toJson()).toList() : null;
    json[r'integerAttribute'] = integerAttribute != null ? integerAttribute.map((v) => v.toJson()).toList() : null;
    json[r'integerEnabler'] = integerEnabler != null ? integerEnabler.map((v) => v.toJson()).toList() : null;
    json[r'stringAttribute'] = stringAttribute != null ? stringAttribute.map((v) => v.toJson()).toList() : null;
    json[r'textAttribute'] = textAttribute != null ? textAttribute.map((v) => v.toJson()).toList() : null;
    json[r'timeStampEnabler'] = timeStampEnabler != null ? timeStampEnabler.map((v) => v.toJson()).toList() : null;
    json[r'timestampAttribute'] = timestampAttribute != null ? timestampAttribute.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<FormsTestExtensionTestQueryCustomizerTestFormTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestQueryCustomizerTestFormTO>[]
        : json.map((value) => FormsTestExtensionTestQueryCustomizerTestFormTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestQueryCustomizerTestFormTO && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(booleanAttribute, other.booleanAttribute) &&
          const ListEquality().equals(dateAttribute, other.dateAttribute) &&
          const ListEquality().equals(integerAttribute, other.integerAttribute) &&
          const ListEquality().equals(integerEnabler, other.integerEnabler) &&
          const ListEquality().equals(stringAttribute, other.stringAttribute) &&
          const ListEquality().equals(textAttribute, other.textAttribute) &&
          const ListEquality().equals(timeStampEnabler, other.timeStampEnabler) &&
          const ListEquality().equals(timestampAttribute, other.timestampAttribute);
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
    if (booleanAttribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(booleanAttribute);
    }
    if (dateAttribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(dateAttribute);
    }
    if (integerAttribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(integerAttribute);
    }
    if (integerEnabler != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(integerEnabler);
    }
    if (stringAttribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(stringAttribute);
    }
    if (textAttribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(textAttribute);
    }
    if (timeStampEnabler != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(timeStampEnabler);
    }
    if (timestampAttribute != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(timestampAttribute);
    }

    return hashCode;
  }

  FormsTestExtensionTestQueryCustomizerTestFormTO copyWith({
    String mask,
    FormsTestExtensionTestSeekTestFormTO seek,
    List<FormsTestExtensionTestOrderingTypeTestFormTO> orderBy,
    List<FormsTestExtensionFilterByBoolean> booleanAttribute,
    List<FormsTestExtensionFilterByDate> dateAttribute,
    List<FormsTestExtensionFilterByInteger> integerAttribute,
    List<FormsTestExtensionFilterByBoolean> integerEnabler,
    List<FormsTestExtensionFilterByString> stringAttribute,
    List<FormsTestExtensionFilterByText> textAttribute,
    List<FormsTestExtensionFilterByBoolean> timeStampEnabler,
    List<FormsTestExtensionFilterByTimestamp> timestampAttribute,
  }) {
    FormsTestExtensionTestQueryCustomizerTestFormTO copy = FormsTestExtensionTestQueryCustomizerTestFormTO();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    booleanAttribute ??= this.booleanAttribute;
    dateAttribute ??= this.dateAttribute;
    integerAttribute ??= this.integerAttribute;
    integerEnabler ??= this.integerEnabler;
    stringAttribute ??= this.stringAttribute;
    textAttribute ??= this.textAttribute;
    timeStampEnabler ??= this.timeStampEnabler;
    timestampAttribute ??= this.timestampAttribute;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionTestOrderingTypeTestFormTO>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.booleanAttribute = (booleanAttribute == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(booleanAttribute));
    copy.dateAttribute = (dateAttribute == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(dateAttribute));
    copy.integerAttribute = (integerAttribute == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(integerAttribute));
    copy.integerEnabler = (integerEnabler == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(integerEnabler));
    copy.stringAttribute = (stringAttribute == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(stringAttribute));
    copy.textAttribute = (textAttribute == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByText>).map((data) => data.copyWith()).toList();
          }(textAttribute));
    copy.timeStampEnabler = (timeStampEnabler == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(timeStampEnabler));
    copy.timestampAttribute = (timestampAttribute == null)
        ? null
        : ((data) {
            return (data as List<FormsTestExtensionFilterByTimestamp>).map((data) => data.copyWith()).toList();
          }(timestampAttribute));

    return copy;
  }
}

class FormsTestExtensionTestSeekTestFormTO extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  FormsTestExtensionTestSeekTestFormTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestSeekTestFormTO[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  FormsTestExtensionTestSeekTestFormTO.fromJson(dynamic json) {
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

  static List<FormsTestExtensionTestSeekTestFormTO> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionTestSeekTestFormTO>[] : json.map((value) => FormsTestExtensionTestSeekTestFormTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestSeekTestFormTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestSeekTestFormTO copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    FormsTestExtensionTestSeekTestFormTO copy = FormsTestExtensionTestSeekTestFormTO();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class FormsTestExtensionTestOrderingTypeTestFormTO extends RestSerializable {
  FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum attribute;
  bool descending;

  FormsTestExtensionTestOrderingTypeTestFormTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestOrderingTypeTestFormTO[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  FormsTestExtensionTestOrderingTypeTestFormTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<FormsTestExtensionTestOrderingTypeTestFormTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestOrderingTypeTestFormTO>[]
        : json.map((value) => FormsTestExtensionTestOrderingTypeTestFormTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestOrderingTypeTestFormTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestOrderingTypeTestFormTO copyWith({
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum attribute,
    bool descending,
  }) {
    FormsTestExtensionTestOrderingTypeTestFormTO copy = FormsTestExtensionTestOrderingTypeTestFormTO();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum {
  booleanAttribute,
  dateAttribute,
  integerAttribute,
  integerEnabler,
  stringAttribute,
  testAttribute,
  textAttribute,
  timeStampEnabler,
  timestampAttribute,
}

extension FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnumExtension on FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum {
  static Map<String, FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum> fromMap = {
    'booleanAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.booleanAttribute,
    'dateAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.dateAttribute,
    'integerAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.integerAttribute,
    'integerEnabler': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.integerEnabler,
    'stringAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.stringAttribute,
    'testAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.testAttribute,
    'textAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.textAttribute,
    'timeStampEnabler': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.timeStampEnabler,
    'timestampAttribute': FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.timestampAttribute,
  };
  static Map<FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum, String> toMap = {
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.booleanAttribute: 'booleanAttribute',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.dateAttribute: 'dateAttribute',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.integerAttribute: 'integerAttribute',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.integerEnabler: 'integerEnabler',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.stringAttribute: 'stringAttribute',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.testAttribute: 'testAttribute',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.textAttribute: 'textAttribute',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.timeStampEnabler: 'timeStampEnabler',
    FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.timestampAttribute: 'timestampAttribute',
  };

  String toJson() => toMap[this];

  static FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum copyWith(FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum instance) => instance;
}

/// Filters
class FormsTestExtensionFilterByString extends RestSerializable {
  String value;

  FormsTestExtensionFilterByStringOperatorEnum operator_;
  FormsTestExtensionFilterByString();

  @override
  String toString() {
    return 'FormsTestExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : FormsTestExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  FormsTestExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<FormsTestExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionFilterByString>[] : json.map((value) => FormsTestExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionFilterByString && runtimeType == other.runtimeType) {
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

  FormsTestExtensionFilterByString copyWith({
    String value,
    FormsTestExtensionFilterByStringOperatorEnum operator_,
  }) {
    FormsTestExtensionFilterByString copy = FormsTestExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum FormsTestExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension FormsTestExtensionFilterByStringOperatorEnumExtension on FormsTestExtensionFilterByStringOperatorEnum {
  static Map<String, FormsTestExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': FormsTestExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': FormsTestExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': FormsTestExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': FormsTestExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': FormsTestExtensionFilterByStringOperatorEnum.equal,
    'notEqual': FormsTestExtensionFilterByStringOperatorEnum.notEqual,
    'matches': FormsTestExtensionFilterByStringOperatorEnum.matches,
    'like': FormsTestExtensionFilterByStringOperatorEnum.like,
  };
  static Map<FormsTestExtensionFilterByStringOperatorEnum, String> toMap = {
    FormsTestExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    FormsTestExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    FormsTestExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    FormsTestExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    FormsTestExtensionFilterByStringOperatorEnum.equal: 'equal',
    FormsTestExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    FormsTestExtensionFilterByStringOperatorEnum.matches: 'matches',
    FormsTestExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static FormsTestExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionFilterByStringOperatorEnum copyWith(FormsTestExtensionFilterByStringOperatorEnum instance) => instance;
}

class FormsTestExtensionFilterByInteger extends RestSerializable {
  int value;

  FormsTestExtensionFilterByIntegerOperatorEnum operator_;
  FormsTestExtensionFilterByInteger();

  @override
  String toString() {
    return 'FormsTestExtensionFilterByInteger[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as int);
    operator_ = (json[r'operator'] == null) ? null : FormsTestExtensionFilterByIntegerOperatorEnumExtension.fromJson(json[r'operator']);
  }

  FormsTestExtensionFilterByInteger.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<FormsTestExtensionFilterByInteger> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionFilterByInteger>[] : json.map((value) => FormsTestExtensionFilterByInteger.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionFilterByInteger && runtimeType == other.runtimeType) {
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

  FormsTestExtensionFilterByInteger copyWith({
    int value,
    FormsTestExtensionFilterByIntegerOperatorEnum operator_,
  }) {
    FormsTestExtensionFilterByInteger copy = FormsTestExtensionFilterByInteger();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum FormsTestExtensionFilterByIntegerOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension FormsTestExtensionFilterByIntegerOperatorEnumExtension on FormsTestExtensionFilterByIntegerOperatorEnum {
  static Map<String, FormsTestExtensionFilterByIntegerOperatorEnum> fromMap = {
    'lessThan': FormsTestExtensionFilterByIntegerOperatorEnum.lessThan,
    'greaterThan': FormsTestExtensionFilterByIntegerOperatorEnum.greaterThan,
    'lessOrEqual': FormsTestExtensionFilterByIntegerOperatorEnum.lessOrEqual,
    'greaterOrEqual': FormsTestExtensionFilterByIntegerOperatorEnum.greaterOrEqual,
    'equal': FormsTestExtensionFilterByIntegerOperatorEnum.equal,
    'notEqual': FormsTestExtensionFilterByIntegerOperatorEnum.notEqual,
  };
  static Map<FormsTestExtensionFilterByIntegerOperatorEnum, String> toMap = {
    FormsTestExtensionFilterByIntegerOperatorEnum.lessThan: 'lessThan',
    FormsTestExtensionFilterByIntegerOperatorEnum.greaterThan: 'greaterThan',
    FormsTestExtensionFilterByIntegerOperatorEnum.lessOrEqual: 'lessOrEqual',
    FormsTestExtensionFilterByIntegerOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    FormsTestExtensionFilterByIntegerOperatorEnum.equal: 'equal',
    FormsTestExtensionFilterByIntegerOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static FormsTestExtensionFilterByIntegerOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionFilterByIntegerOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionFilterByIntegerOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionFilterByIntegerOperatorEnum copyWith(FormsTestExtensionFilterByIntegerOperatorEnum instance) => instance;
}

class FormsTestExtensionFilterByBoolean extends RestSerializable {
  bool value;

  FormsTestExtensionFilterByBooleanOperatorEnum operator_;
  FormsTestExtensionFilterByBoolean();

  @override
  String toString() {
    return 'FormsTestExtensionFilterByBoolean[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as bool);
    operator_ = (json[r'operator'] == null) ? null : FormsTestExtensionFilterByBooleanOperatorEnumExtension.fromJson(json[r'operator']);
  }

  FormsTestExtensionFilterByBoolean.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<FormsTestExtensionFilterByBoolean> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionFilterByBoolean>[] : json.map((value) => FormsTestExtensionFilterByBoolean.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionFilterByBoolean && runtimeType == other.runtimeType) {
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

  FormsTestExtensionFilterByBoolean copyWith({
    bool value,
    FormsTestExtensionFilterByBooleanOperatorEnum operator_,
  }) {
    FormsTestExtensionFilterByBoolean copy = FormsTestExtensionFilterByBoolean();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum FormsTestExtensionFilterByBooleanOperatorEnum {
  equals,
}

extension FormsTestExtensionFilterByBooleanOperatorEnumExtension on FormsTestExtensionFilterByBooleanOperatorEnum {
  static Map<String, FormsTestExtensionFilterByBooleanOperatorEnum> fromMap = {
    'equals': FormsTestExtensionFilterByBooleanOperatorEnum.equals,
  };
  static Map<FormsTestExtensionFilterByBooleanOperatorEnum, String> toMap = {
    FormsTestExtensionFilterByBooleanOperatorEnum.equals: 'equals',
  };

  String toJson() => toMap[this];
  static FormsTestExtensionFilterByBooleanOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionFilterByBooleanOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionFilterByBooleanOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionFilterByBooleanOperatorEnum copyWith(FormsTestExtensionFilterByBooleanOperatorEnum instance) => instance;
}

class FormsTestExtensionFilterByDate extends RestSerializable {
  DateTime value;

  FormsTestExtensionFilterByDateOperatorEnum operator_;
  FormsTestExtensionFilterByDate();

  @override
  String toString() {
    return 'FormsTestExtensionFilterByDate[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as DateTime);
    operator_ = (json[r'operator'] == null) ? null : FormsTestExtensionFilterByDateOperatorEnumExtension.fromJson(json[r'operator']);
  }

  FormsTestExtensionFilterByDate.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<FormsTestExtensionFilterByDate> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionFilterByDate>[] : json.map((value) => FormsTestExtensionFilterByDate.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionFilterByDate && runtimeType == other.runtimeType) {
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

  FormsTestExtensionFilterByDate copyWith({
    DateTime value,
    FormsTestExtensionFilterByDateOperatorEnum operator_,
  }) {
    FormsTestExtensionFilterByDate copy = FormsTestExtensionFilterByDate();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum FormsTestExtensionFilterByDateOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension FormsTestExtensionFilterByDateOperatorEnumExtension on FormsTestExtensionFilterByDateOperatorEnum {
  static Map<String, FormsTestExtensionFilterByDateOperatorEnum> fromMap = {
    'lessThan': FormsTestExtensionFilterByDateOperatorEnum.lessThan,
    'greaterThan': FormsTestExtensionFilterByDateOperatorEnum.greaterThan,
    'lessOrEqual': FormsTestExtensionFilterByDateOperatorEnum.lessOrEqual,
    'greaterOrEqual': FormsTestExtensionFilterByDateOperatorEnum.greaterOrEqual,
    'equal': FormsTestExtensionFilterByDateOperatorEnum.equal,
    'notEqual': FormsTestExtensionFilterByDateOperatorEnum.notEqual,
  };
  static Map<FormsTestExtensionFilterByDateOperatorEnum, String> toMap = {
    FormsTestExtensionFilterByDateOperatorEnum.lessThan: 'lessThan',
    FormsTestExtensionFilterByDateOperatorEnum.greaterThan: 'greaterThan',
    FormsTestExtensionFilterByDateOperatorEnum.lessOrEqual: 'lessOrEqual',
    FormsTestExtensionFilterByDateOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    FormsTestExtensionFilterByDateOperatorEnum.equal: 'equal',
    FormsTestExtensionFilterByDateOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static FormsTestExtensionFilterByDateOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionFilterByDateOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionFilterByDateOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionFilterByDateOperatorEnum copyWith(FormsTestExtensionFilterByDateOperatorEnum instance) => instance;
}

class FormsTestExtensionFilterByText extends RestSerializable {
  String value;

  FormsTestExtensionFilterByTextOperatorEnum operator_;
  FormsTestExtensionFilterByText();

  @override
  String toString() {
    return 'FormsTestExtensionFilterByText[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : FormsTestExtensionFilterByTextOperatorEnumExtension.fromJson(json[r'operator']);
  }

  FormsTestExtensionFilterByText.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<FormsTestExtensionFilterByText> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionFilterByText>[] : json.map((value) => FormsTestExtensionFilterByText.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionFilterByText && runtimeType == other.runtimeType) {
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

  FormsTestExtensionFilterByText copyWith({
    String value,
    FormsTestExtensionFilterByTextOperatorEnum operator_,
  }) {
    FormsTestExtensionFilterByText copy = FormsTestExtensionFilterByText();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum FormsTestExtensionFilterByTextOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension FormsTestExtensionFilterByTextOperatorEnumExtension on FormsTestExtensionFilterByTextOperatorEnum {
  static Map<String, FormsTestExtensionFilterByTextOperatorEnum> fromMap = {
    'lessThan': FormsTestExtensionFilterByTextOperatorEnum.lessThan,
    'greaterThan': FormsTestExtensionFilterByTextOperatorEnum.greaterThan,
    'lessOrEqual': FormsTestExtensionFilterByTextOperatorEnum.lessOrEqual,
    'greaterOrEqual': FormsTestExtensionFilterByTextOperatorEnum.greaterOrEqual,
    'equal': FormsTestExtensionFilterByTextOperatorEnum.equal,
    'notEqual': FormsTestExtensionFilterByTextOperatorEnum.notEqual,
    'matches': FormsTestExtensionFilterByTextOperatorEnum.matches,
    'like': FormsTestExtensionFilterByTextOperatorEnum.like,
  };
  static Map<FormsTestExtensionFilterByTextOperatorEnum, String> toMap = {
    FormsTestExtensionFilterByTextOperatorEnum.lessThan: 'lessThan',
    FormsTestExtensionFilterByTextOperatorEnum.greaterThan: 'greaterThan',
    FormsTestExtensionFilterByTextOperatorEnum.lessOrEqual: 'lessOrEqual',
    FormsTestExtensionFilterByTextOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    FormsTestExtensionFilterByTextOperatorEnum.equal: 'equal',
    FormsTestExtensionFilterByTextOperatorEnum.notEqual: 'notEqual',
    FormsTestExtensionFilterByTextOperatorEnum.matches: 'matches',
    FormsTestExtensionFilterByTextOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static FormsTestExtensionFilterByTextOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionFilterByTextOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionFilterByTextOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionFilterByTextOperatorEnum copyWith(FormsTestExtensionFilterByTextOperatorEnum instance) => instance;
}

class FormsTestExtensionFilterByTimestamp extends RestSerializable {
  DateTime value;

  FormsTestExtensionFilterByTimestampOperatorEnum operator_;
  FormsTestExtensionFilterByTimestamp();

  @override
  String toString() {
    return 'FormsTestExtensionFilterByTimestamp[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as DateTime);
    operator_ = (json[r'operator'] == null) ? null : FormsTestExtensionFilterByTimestampOperatorEnumExtension.fromJson(json[r'operator']);
  }

  FormsTestExtensionFilterByTimestamp.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<FormsTestExtensionFilterByTimestamp> listFromJson(List<dynamic> json) {
    return json == null ? <FormsTestExtensionFilterByTimestamp>[] : json.map((value) => FormsTestExtensionFilterByTimestamp.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionFilterByTimestamp && runtimeType == other.runtimeType) {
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

  FormsTestExtensionFilterByTimestamp copyWith({
    DateTime value,
    FormsTestExtensionFilterByTimestampOperatorEnum operator_,
  }) {
    FormsTestExtensionFilterByTimestamp copy = FormsTestExtensionFilterByTimestamp();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum FormsTestExtensionFilterByTimestampOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension FormsTestExtensionFilterByTimestampOperatorEnumExtension on FormsTestExtensionFilterByTimestampOperatorEnum {
  static Map<String, FormsTestExtensionFilterByTimestampOperatorEnum> fromMap = {
    'lessThan': FormsTestExtensionFilterByTimestampOperatorEnum.lessThan,
    'greaterThan': FormsTestExtensionFilterByTimestampOperatorEnum.greaterThan,
    'lessOrEqual': FormsTestExtensionFilterByTimestampOperatorEnum.lessOrEqual,
    'greaterOrEqual': FormsTestExtensionFilterByTimestampOperatorEnum.greaterOrEqual,
    'equal': FormsTestExtensionFilterByTimestampOperatorEnum.equal,
    'notEqual': FormsTestExtensionFilterByTimestampOperatorEnum.notEqual,
  };
  static Map<FormsTestExtensionFilterByTimestampOperatorEnum, String> toMap = {
    FormsTestExtensionFilterByTimestampOperatorEnum.lessThan: 'lessThan',
    FormsTestExtensionFilterByTimestampOperatorEnum.greaterThan: 'greaterThan',
    FormsTestExtensionFilterByTimestampOperatorEnum.lessOrEqual: 'lessOrEqual',
    FormsTestExtensionFilterByTimestampOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    FormsTestExtensionFilterByTimestampOperatorEnum.equal: 'equal',
    FormsTestExtensionFilterByTimestampOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static FormsTestExtensionFilterByTimestampOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<FormsTestExtensionFilterByTimestampOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <FormsTestExtensionFilterByTimestampOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static FormsTestExtensionFilterByTimestampOperatorEnum copyWith(FormsTestExtensionFilterByTimestampOperatorEnum instance) => instance;
}

/// Enums

/// RangeInputs
class FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO extends RestSerializable {
  dynamic owner;

  FormsTestExtensionTestQueryCustomizerOtherAssocTO queryCustomizer;
  FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO();

  @override
  String toString() {
    return 'FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : FormsTestExtensionTestQueryCustomizerOtherAssocTO.fromJson(json[r'queryCustomizer']);
  }

  FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO> listFromJson(List<dynamic> json) {
    return json == null
        ? <FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO>[]
        : json.map((value) => FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO && runtimeType == other.runtimeType) {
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

  FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO copyWith({
    dynamic owner,
    FormsTestExtensionTestQueryCustomizerOtherAssocTO queryCustomizer,
  }) {
    FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO copy = FormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTO();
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

class FormsTestIdentifier {}
