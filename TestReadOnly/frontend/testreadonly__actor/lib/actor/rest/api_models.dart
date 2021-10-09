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
class TestReadOnlyExtensionQueryCustomizerColourInfo extends RestSerializable {
  String mask;
  TestReadOnlyExtensionSeekColourInfo seek;
  List<TestReadOnlyExtensionOrderingTypeColourInfo> orderBy = [];
  List<TestReadOnlyExtensionFilterByInteger> blue = [];
  List<TestReadOnlyExtensionFilterByInteger> green = [];
  List<TestReadOnlyExtensionFilterByString> name = [];
  List<TestReadOnlyExtensionFilterByInteger> red = [];

  TestReadOnlyExtensionQueryCustomizerColourInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionQueryCustomizerColourInfo[mask=$mask,seek=$seek,orderBy=$orderBy,blue=$blue,green=$green,name=$name,red=$red]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestReadOnlyExtensionSeekColourInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestReadOnlyExtensionOrderingTypeColourInfo.listFromJson(json[r'_orderBy']);
    blue = json[r'blue'] == null ? null : TestReadOnlyExtensionFilterByInteger.listFromJson(json[r'blue']);
    green = json[r'green'] == null ? null : TestReadOnlyExtensionFilterByInteger.listFromJson(json[r'green']);
    name = json[r'name'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'name']);
    red = json[r'red'] == null ? null : TestReadOnlyExtensionFilterByInteger.listFromJson(json[r'red']);
  }

  TestReadOnlyExtensionQueryCustomizerColourInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'blue'] = blue != null ? blue.map((v) => v.toJson()).toList() : null;
    json[r'green'] = green != null ? green.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;
    json[r'red'] = red != null ? red.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestReadOnlyExtensionQueryCustomizerColourInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionQueryCustomizerColourInfo>[]
        : json.map((value) => TestReadOnlyExtensionQueryCustomizerColourInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionQueryCustomizerColourInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(blue, other.blue) &&
          const ListEquality().equals(green, other.green) &&
          const ListEquality().equals(name, other.name) &&
          const ListEquality().equals(red, other.red);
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
    if (blue != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(blue);
    }
    if (green != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(green);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }
    if (red != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(red);
    }

    return hashCode;
  }

  TestReadOnlyExtensionQueryCustomizerColourInfo copyWith({
    String mask,
    TestReadOnlyExtensionSeekColourInfo seek,
    List<TestReadOnlyExtensionOrderingTypeColourInfo> orderBy,
    List<TestReadOnlyExtensionFilterByInteger> blue,
    List<TestReadOnlyExtensionFilterByInteger> green,
    List<TestReadOnlyExtensionFilterByString> name,
    List<TestReadOnlyExtensionFilterByInteger> red,
  }) {
    TestReadOnlyExtensionQueryCustomizerColourInfo copy = TestReadOnlyExtensionQueryCustomizerColourInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    blue ??= this.blue;
    green ??= this.green;
    name ??= this.name;
    red ??= this.red;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionOrderingTypeColourInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.blue = (blue == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(blue));
    copy.green = (green == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(green));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));
    copy.red = (red == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(red));

    return copy;
  }
}

class TestReadOnlyExtensionSeekColourInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestReadOnlyExtensionSeekColourInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionSeekColourInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestReadOnlyExtensionSeekColourInfo.fromJson(dynamic json) {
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

  static List<TestReadOnlyExtensionSeekColourInfo> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionSeekColourInfo>[] : json.map((value) => TestReadOnlyExtensionSeekColourInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionSeekColourInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionSeekColourInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestReadOnlyExtensionSeekColourInfo copy = TestReadOnlyExtensionSeekColourInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestReadOnlyExtensionOrderingTypeColourInfo extends RestSerializable {
  TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum attribute;
  bool descending;

  TestReadOnlyExtensionOrderingTypeColourInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionOrderingTypeColourInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestReadOnlyExtensionOrderingTypeColourInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestReadOnlyExtensionOrderingTypeColourInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionOrderingTypeColourInfo>[]
        : json.map((value) => TestReadOnlyExtensionOrderingTypeColourInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionOrderingTypeColourInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionOrderingTypeColourInfo copyWith({
    TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestReadOnlyExtensionOrderingTypeColourInfo copy = TestReadOnlyExtensionOrderingTypeColourInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum {
  blue,
  green,
  name,
  red,
}

extension TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnumExtension on TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum {
  static Map<String, TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum> fromMap = {
    'blue': TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.blue,
    'green': TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.green,
    'name': TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.name,
    'red': TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.red,
  };
  static Map<TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum, String> toMap = {
    TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.blue: 'blue',
    TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.green: 'green',
    TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.name: 'name',
    TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.red: 'red',
  };

  String toJson() => toMap[this];

  static TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum copyWith(TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum instance) => instance;
}

class TestReadOnlyExtensionQueryCustomizerDoorInfo extends RestSerializable {
  String mask;
  TestReadOnlyExtensionSeekDoorInfo seek;
  List<TestReadOnlyExtensionOrderingTypeDoorInfo> orderBy = [];
  List<TestReadOnlyExtensionFilterByMaterial> material = [];
  List<TestReadOnlyExtensionFilterByBoolean> selectMaterial = [];
  List<TestReadOnlyExtensionFilterByString> sign = [];

  TestReadOnlyExtensionQueryCustomizerDoorInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionQueryCustomizerDoorInfo[mask=$mask,seek=$seek,orderBy=$orderBy,material=$material,selectMaterial=$selectMaterial,sign=$sign]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestReadOnlyExtensionSeekDoorInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestReadOnlyExtensionOrderingTypeDoorInfo.listFromJson(json[r'_orderBy']);
    material = json[r'material'] == null ? null : TestReadOnlyExtensionFilterByMaterial.listFromJson(json[r'material']);
    selectMaterial = json[r'selectMaterial'] == null ? null : TestReadOnlyExtensionFilterByBoolean.listFromJson(json[r'selectMaterial']);
    sign = json[r'sign'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'sign']);
  }

  TestReadOnlyExtensionQueryCustomizerDoorInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'material'] = material != null ? material.map((v) => v.toJson()).toList() : null;
    json[r'selectMaterial'] = selectMaterial != null ? selectMaterial.map((v) => v.toJson()).toList() : null;
    json[r'sign'] = sign != null ? sign.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestReadOnlyExtensionQueryCustomizerDoorInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionQueryCustomizerDoorInfo>[]
        : json.map((value) => TestReadOnlyExtensionQueryCustomizerDoorInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionQueryCustomizerDoorInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(material, other.material) &&
          const ListEquality().equals(selectMaterial, other.selectMaterial) &&
          const ListEquality().equals(sign, other.sign);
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
    if (material != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(material);
    }
    if (selectMaterial != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(selectMaterial);
    }
    if (sign != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(sign);
    }

    return hashCode;
  }

  TestReadOnlyExtensionQueryCustomizerDoorInfo copyWith({
    String mask,
    TestReadOnlyExtensionSeekDoorInfo seek,
    List<TestReadOnlyExtensionOrderingTypeDoorInfo> orderBy,
    List<TestReadOnlyExtensionFilterByMaterial> material,
    List<TestReadOnlyExtensionFilterByBoolean> selectMaterial,
    List<TestReadOnlyExtensionFilterByString> sign,
  }) {
    TestReadOnlyExtensionQueryCustomizerDoorInfo copy = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    material ??= this.material;
    selectMaterial ??= this.selectMaterial;
    sign ??= this.sign;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionOrderingTypeDoorInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.material = (material == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByMaterial>).map((data) => data.copyWith()).toList();
          }(material));
    copy.selectMaterial = (selectMaterial == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(selectMaterial));
    copy.sign = (sign == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(sign));

    return copy;
  }
}

class TestReadOnlyExtensionSeekDoorInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestReadOnlyExtensionSeekDoorInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionSeekDoorInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestReadOnlyExtensionSeekDoorInfo.fromJson(dynamic json) {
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

  static List<TestReadOnlyExtensionSeekDoorInfo> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionSeekDoorInfo>[] : json.map((value) => TestReadOnlyExtensionSeekDoorInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionSeekDoorInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionSeekDoorInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestReadOnlyExtensionSeekDoorInfo copy = TestReadOnlyExtensionSeekDoorInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestReadOnlyExtensionOrderingTypeDoorInfo extends RestSerializable {
  TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum attribute;
  bool descending;

  TestReadOnlyExtensionOrderingTypeDoorInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionOrderingTypeDoorInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestReadOnlyExtensionOrderingTypeDoorInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestReadOnlyExtensionOrderingTypeDoorInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionOrderingTypeDoorInfo>[]
        : json.map((value) => TestReadOnlyExtensionOrderingTypeDoorInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionOrderingTypeDoorInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionOrderingTypeDoorInfo copyWith({
    TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestReadOnlyExtensionOrderingTypeDoorInfo copy = TestReadOnlyExtensionOrderingTypeDoorInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum {
  material,
  selectMaterial,
  sign,
}

extension TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnumExtension on TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum {
  static Map<String, TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum> fromMap = {
    'material': TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.material,
    'selectMaterial': TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.selectMaterial,
    'sign': TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.sign,
  };
  static Map<TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum, String> toMap = {
    TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.material: 'material',
    TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.selectMaterial: 'selectMaterial',
    TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.sign: 'sign',
  };

  String toJson() => toMap[this];

  static TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum copyWith(TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum instance) => instance;
}

class TestReadOnlyExtensionQueryCustomizerFurnitureInfo extends RestSerializable {
  String mask;
  TestReadOnlyExtensionSeekFurnitureInfo seek;
  List<TestReadOnlyExtensionOrderingTypeFurnitureInfo> orderBy = [];
  List<TestReadOnlyExtensionFilterByMaterial> material = [];
  List<TestReadOnlyExtensionFilterByString> name = [];
  List<TestReadOnlyExtensionFilterByInteger> price = [];
  List<TestReadOnlyExtensionFilterByBoolean> selectMaterial = [];

  TestReadOnlyExtensionQueryCustomizerFurnitureInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionQueryCustomizerFurnitureInfo[mask=$mask,seek=$seek,orderBy=$orderBy,material=$material,name=$name,price=$price,selectMaterial=$selectMaterial]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestReadOnlyExtensionSeekFurnitureInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestReadOnlyExtensionOrderingTypeFurnitureInfo.listFromJson(json[r'_orderBy']);
    material = json[r'material'] == null ? null : TestReadOnlyExtensionFilterByMaterial.listFromJson(json[r'material']);
    name = json[r'name'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'name']);
    price = json[r'price'] == null ? null : TestReadOnlyExtensionFilterByInteger.listFromJson(json[r'price']);
    selectMaterial = json[r'selectMaterial'] == null ? null : TestReadOnlyExtensionFilterByBoolean.listFromJson(json[r'selectMaterial']);
  }

  TestReadOnlyExtensionQueryCustomizerFurnitureInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'material'] = material != null ? material.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;
    json[r'price'] = price != null ? price.map((v) => v.toJson()).toList() : null;
    json[r'selectMaterial'] = selectMaterial != null ? selectMaterial.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestReadOnlyExtensionQueryCustomizerFurnitureInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionQueryCustomizerFurnitureInfo>[]
        : json.map((value) => TestReadOnlyExtensionQueryCustomizerFurnitureInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionQueryCustomizerFurnitureInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(material, other.material) &&
          const ListEquality().equals(name, other.name) &&
          const ListEquality().equals(price, other.price) &&
          const ListEquality().equals(selectMaterial, other.selectMaterial);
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
    if (material != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(material);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }
    if (price != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(price);
    }
    if (selectMaterial != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(selectMaterial);
    }

    return hashCode;
  }

  TestReadOnlyExtensionQueryCustomizerFurnitureInfo copyWith({
    String mask,
    TestReadOnlyExtensionSeekFurnitureInfo seek,
    List<TestReadOnlyExtensionOrderingTypeFurnitureInfo> orderBy,
    List<TestReadOnlyExtensionFilterByMaterial> material,
    List<TestReadOnlyExtensionFilterByString> name,
    List<TestReadOnlyExtensionFilterByInteger> price,
    List<TestReadOnlyExtensionFilterByBoolean> selectMaterial,
  }) {
    TestReadOnlyExtensionQueryCustomizerFurnitureInfo copy = TestReadOnlyExtensionQueryCustomizerFurnitureInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    material ??= this.material;
    name ??= this.name;
    price ??= this.price;
    selectMaterial ??= this.selectMaterial;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionOrderingTypeFurnitureInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.material = (material == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByMaterial>).map((data) => data.copyWith()).toList();
          }(material));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));
    copy.price = (price == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(price));
    copy.selectMaterial = (selectMaterial == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(selectMaterial));

    return copy;
  }
}

class TestReadOnlyExtensionSeekFurnitureInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestReadOnlyExtensionSeekFurnitureInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionSeekFurnitureInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestReadOnlyExtensionSeekFurnitureInfo.fromJson(dynamic json) {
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

  static List<TestReadOnlyExtensionSeekFurnitureInfo> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionSeekFurnitureInfo>[] : json.map((value) => TestReadOnlyExtensionSeekFurnitureInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionSeekFurnitureInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionSeekFurnitureInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestReadOnlyExtensionSeekFurnitureInfo copy = TestReadOnlyExtensionSeekFurnitureInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestReadOnlyExtensionOrderingTypeFurnitureInfo extends RestSerializable {
  TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum attribute;
  bool descending;

  TestReadOnlyExtensionOrderingTypeFurnitureInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionOrderingTypeFurnitureInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestReadOnlyExtensionOrderingTypeFurnitureInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestReadOnlyExtensionOrderingTypeFurnitureInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionOrderingTypeFurnitureInfo>[]
        : json.map((value) => TestReadOnlyExtensionOrderingTypeFurnitureInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionOrderingTypeFurnitureInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionOrderingTypeFurnitureInfo copyWith({
    TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestReadOnlyExtensionOrderingTypeFurnitureInfo copy = TestReadOnlyExtensionOrderingTypeFurnitureInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum {
  material,
  name,
  price,
  selectMaterial,
}

extension TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnumExtension on TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum {
  static Map<String, TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum> fromMap = {
    'material': TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.material,
    'name': TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.name,
    'price': TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.price,
    'selectMaterial': TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.selectMaterial,
  };
  static Map<TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum, String> toMap = {
    TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.material: 'material',
    TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.name: 'name',
    TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.price: 'price',
    TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.selectMaterial: 'selectMaterial',
  };

  String toJson() => toMap[this];

  static TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum copyWith(TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum instance) => instance;
}

class TestReadOnlyExtensionQueryCustomizerRoomInfo extends RestSerializable {
  String mask;
  TestReadOnlyExtensionSeekRoomInfo seek;
  List<TestReadOnlyExtensionOrderingTypeRoomInfo> orderBy = [];
  List<TestReadOnlyExtensionFilterByDouble> area = [];
  List<TestReadOnlyExtensionFilterByTimestamp> built = [];
  List<TestReadOnlyExtensionFilterByBoolean> cozy = [];
  List<TestReadOnlyExtensionFilterByBoolean> feedbackAllowed = [];
  List<TestReadOnlyExtensionFilterByDate> furnished = [];
  List<TestReadOnlyExtensionFilterByString> goodbye = [];
  List<TestReadOnlyExtensionFilterByString> happyFeedback = [];
  List<TestReadOnlyExtensionFilterByString> message = [];
  List<TestReadOnlyExtensionFilterByString> moreInfo = [];
  List<TestReadOnlyExtensionFilterByString> name = [];
  List<TestReadOnlyExtensionFilterByString> sadFeedback = [];
  List<TestReadOnlyExtensionFilterByString> style = [];
  List<TestReadOnlyExtensionFilterByBoolean> uncomfy = [];
  List<TestReadOnlyExtensionFilterByBoolean> updateDoors = [];
  List<TestReadOnlyExtensionFilterByString> welcome = [];

  TestReadOnlyExtensionQueryCustomizerRoomInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionQueryCustomizerRoomInfo[mask=$mask,seek=$seek,orderBy=$orderBy,area=$area,built=$built,cozy=$cozy,feedbackAllowed=$feedbackAllowed,furnished=$furnished,goodbye=$goodbye,happyFeedback=$happyFeedback,message=$message,moreInfo=$moreInfo,name=$name,sadFeedback=$sadFeedback,style=$style,uncomfy=$uncomfy,updateDoors=$updateDoors,welcome=$welcome]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestReadOnlyExtensionSeekRoomInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestReadOnlyExtensionOrderingTypeRoomInfo.listFromJson(json[r'_orderBy']);
    area = json[r'area'] == null ? null : TestReadOnlyExtensionFilterByDouble.listFromJson(json[r'area']);
    built = json[r'built'] == null ? null : TestReadOnlyExtensionFilterByTimestamp.listFromJson(json[r'built']);
    cozy = json[r'cozy'] == null ? null : TestReadOnlyExtensionFilterByBoolean.listFromJson(json[r'cozy']);
    feedbackAllowed = json[r'feedbackAllowed'] == null ? null : TestReadOnlyExtensionFilterByBoolean.listFromJson(json[r'feedbackAllowed']);
    furnished = json[r'furnished'] == null ? null : TestReadOnlyExtensionFilterByDate.listFromJson(json[r'furnished']);
    goodbye = json[r'goodbye'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'goodbye']);
    happyFeedback = json[r'happyFeedback'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'happyFeedback']);
    message = json[r'message'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'message']);
    moreInfo = json[r'moreInfo'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'moreInfo']);
    name = json[r'name'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'name']);
    sadFeedback = json[r'sadFeedback'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'sadFeedback']);
    style = json[r'style'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'style']);
    uncomfy = json[r'uncomfy'] == null ? null : TestReadOnlyExtensionFilterByBoolean.listFromJson(json[r'uncomfy']);
    updateDoors = json[r'updateDoors'] == null ? null : TestReadOnlyExtensionFilterByBoolean.listFromJson(json[r'updateDoors']);
    welcome = json[r'welcome'] == null ? null : TestReadOnlyExtensionFilterByString.listFromJson(json[r'welcome']);
  }

  TestReadOnlyExtensionQueryCustomizerRoomInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'area'] = area != null ? area.map((v) => v.toJson()).toList() : null;
    json[r'built'] = built != null ? built.map((v) => v.toJson()).toList() : null;
    json[r'cozy'] = cozy != null ? cozy.map((v) => v.toJson()).toList() : null;
    json[r'feedbackAllowed'] = feedbackAllowed != null ? feedbackAllowed.map((v) => v.toJson()).toList() : null;
    json[r'furnished'] = furnished != null ? furnished.map((v) => v.toJson()).toList() : null;
    json[r'goodbye'] = goodbye != null ? goodbye.map((v) => v.toJson()).toList() : null;
    json[r'happyFeedback'] = happyFeedback != null ? happyFeedback.map((v) => v.toJson()).toList() : null;
    json[r'message'] = message != null ? message.map((v) => v.toJson()).toList() : null;
    json[r'moreInfo'] = moreInfo != null ? moreInfo.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;
    json[r'sadFeedback'] = sadFeedback != null ? sadFeedback.map((v) => v.toJson()).toList() : null;
    json[r'style'] = style != null ? style.map((v) => v.toJson()).toList() : null;
    json[r'uncomfy'] = uncomfy != null ? uncomfy.map((v) => v.toJson()).toList() : null;
    json[r'updateDoors'] = updateDoors != null ? updateDoors.map((v) => v.toJson()).toList() : null;
    json[r'welcome'] = welcome != null ? welcome.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestReadOnlyExtensionQueryCustomizerRoomInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionQueryCustomizerRoomInfo>[]
        : json.map((value) => TestReadOnlyExtensionQueryCustomizerRoomInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionQueryCustomizerRoomInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(area, other.area) &&
          const ListEquality().equals(built, other.built) &&
          const ListEquality().equals(cozy, other.cozy) &&
          const ListEquality().equals(feedbackAllowed, other.feedbackAllowed) &&
          const ListEquality().equals(furnished, other.furnished) &&
          const ListEquality().equals(goodbye, other.goodbye) &&
          const ListEquality().equals(happyFeedback, other.happyFeedback) &&
          const ListEquality().equals(message, other.message) &&
          const ListEquality().equals(moreInfo, other.moreInfo) &&
          const ListEquality().equals(name, other.name) &&
          const ListEquality().equals(sadFeedback, other.sadFeedback) &&
          const ListEquality().equals(style, other.style) &&
          const ListEquality().equals(uncomfy, other.uncomfy) &&
          const ListEquality().equals(updateDoors, other.updateDoors) &&
          const ListEquality().equals(welcome, other.welcome);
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
    if (area != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(area);
    }
    if (built != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(built);
    }
    if (cozy != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(cozy);
    }
    if (feedbackAllowed != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(feedbackAllowed);
    }
    if (furnished != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(furnished);
    }
    if (goodbye != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(goodbye);
    }
    if (happyFeedback != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(happyFeedback);
    }
    if (message != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(message);
    }
    if (moreInfo != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(moreInfo);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }
    if (sadFeedback != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(sadFeedback);
    }
    if (style != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(style);
    }
    if (uncomfy != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(uncomfy);
    }
    if (updateDoors != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(updateDoors);
    }
    if (welcome != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(welcome);
    }

    return hashCode;
  }

  TestReadOnlyExtensionQueryCustomizerRoomInfo copyWith({
    String mask,
    TestReadOnlyExtensionSeekRoomInfo seek,
    List<TestReadOnlyExtensionOrderingTypeRoomInfo> orderBy,
    List<TestReadOnlyExtensionFilterByDouble> area,
    List<TestReadOnlyExtensionFilterByTimestamp> built,
    List<TestReadOnlyExtensionFilterByBoolean> cozy,
    List<TestReadOnlyExtensionFilterByBoolean> feedbackAllowed,
    List<TestReadOnlyExtensionFilterByDate> furnished,
    List<TestReadOnlyExtensionFilterByString> goodbye,
    List<TestReadOnlyExtensionFilterByString> happyFeedback,
    List<TestReadOnlyExtensionFilterByString> message,
    List<TestReadOnlyExtensionFilterByString> moreInfo,
    List<TestReadOnlyExtensionFilterByString> name,
    List<TestReadOnlyExtensionFilterByString> sadFeedback,
    List<TestReadOnlyExtensionFilterByString> style,
    List<TestReadOnlyExtensionFilterByBoolean> uncomfy,
    List<TestReadOnlyExtensionFilterByBoolean> updateDoors,
    List<TestReadOnlyExtensionFilterByString> welcome,
  }) {
    TestReadOnlyExtensionQueryCustomizerRoomInfo copy = TestReadOnlyExtensionQueryCustomizerRoomInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    area ??= this.area;
    built ??= this.built;
    cozy ??= this.cozy;
    feedbackAllowed ??= this.feedbackAllowed;
    furnished ??= this.furnished;
    goodbye ??= this.goodbye;
    happyFeedback ??= this.happyFeedback;
    message ??= this.message;
    moreInfo ??= this.moreInfo;
    name ??= this.name;
    sadFeedback ??= this.sadFeedback;
    style ??= this.style;
    uncomfy ??= this.uncomfy;
    updateDoors ??= this.updateDoors;
    welcome ??= this.welcome;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionOrderingTypeRoomInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.area = (area == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByDouble>).map((data) => data.copyWith()).toList();
          }(area));
    copy.built = (built == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByTimestamp>).map((data) => data.copyWith()).toList();
          }(built));
    copy.cozy = (cozy == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(cozy));
    copy.feedbackAllowed = (feedbackAllowed == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(feedbackAllowed));
    copy.furnished = (furnished == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByDate>).map((data) => data.copyWith()).toList();
          }(furnished));
    copy.goodbye = (goodbye == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(goodbye));
    copy.happyFeedback = (happyFeedback == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(happyFeedback));
    copy.message = (message == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(message));
    copy.moreInfo = (moreInfo == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(moreInfo));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));
    copy.sadFeedback = (sadFeedback == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(sadFeedback));
    copy.style = (style == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(style));
    copy.uncomfy = (uncomfy == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(uncomfy));
    copy.updateDoors = (updateDoors == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(updateDoors));
    copy.welcome = (welcome == null)
        ? null
        : ((data) {
            return (data as List<TestReadOnlyExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(welcome));

    return copy;
  }
}

class TestReadOnlyExtensionSeekRoomInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestReadOnlyExtensionSeekRoomInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionSeekRoomInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestReadOnlyExtensionSeekRoomInfo.fromJson(dynamic json) {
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

  static List<TestReadOnlyExtensionSeekRoomInfo> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionSeekRoomInfo>[] : json.map((value) => TestReadOnlyExtensionSeekRoomInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionSeekRoomInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionSeekRoomInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestReadOnlyExtensionSeekRoomInfo copy = TestReadOnlyExtensionSeekRoomInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestReadOnlyExtensionOrderingTypeRoomInfo extends RestSerializable {
  TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum attribute;
  bool descending;

  TestReadOnlyExtensionOrderingTypeRoomInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionOrderingTypeRoomInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestReadOnlyExtensionOrderingTypeRoomInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestReadOnlyExtensionOrderingTypeRoomInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionOrderingTypeRoomInfo>[]
        : json.map((value) => TestReadOnlyExtensionOrderingTypeRoomInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionOrderingTypeRoomInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionOrderingTypeRoomInfo copyWith({
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestReadOnlyExtensionOrderingTypeRoomInfo copy = TestReadOnlyExtensionOrderingTypeRoomInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum {
  area,
  built,
  cozy,
  feedbackAllowed,
  furnished,
  goodbye,
  happyFeedback,
  message,
  moreInfo,
  name,
  sadFeedback,
  style,
  uncomfy,
  updateDoors,
  welcome,
}

extension TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnumExtension on TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum {
  static Map<String, TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum> fromMap = {
    'area': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.area,
    'built': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.built,
    'cozy': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.cozy,
    'feedbackAllowed': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.feedbackAllowed,
    'furnished': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.furnished,
    'goodbye': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.goodbye,
    'happyFeedback': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.happyFeedback,
    'message': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.message,
    'moreInfo': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.moreInfo,
    'name': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.name,
    'sadFeedback': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.sadFeedback,
    'style': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.style,
    'uncomfy': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.uncomfy,
    'updateDoors': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.updateDoors,
    'welcome': TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.welcome,
  };
  static Map<TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum, String> toMap = {
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.area: 'area',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.built: 'built',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.cozy: 'cozy',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.feedbackAllowed: 'feedbackAllowed',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.furnished: 'furnished',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.goodbye: 'goodbye',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.happyFeedback: 'happyFeedback',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.message: 'message',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.moreInfo: 'moreInfo',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.name: 'name',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.sadFeedback: 'sadFeedback',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.style: 'style',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.uncomfy: 'uncomfy',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.updateDoors: 'updateDoors',
    TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.welcome: 'welcome',
  };

  String toJson() => toMap[this];

  static TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum copyWith(TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum instance) => instance;
}

/// Filters
class TestReadOnlyExtensionFilterByInteger extends RestSerializable {
  int value;

  TestReadOnlyExtensionFilterByIntegerOperatorEnum operator_;
  TestReadOnlyExtensionFilterByInteger();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByInteger[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as int);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByIntegerOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByInteger.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByInteger> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByInteger>[] : json.map((value) => TestReadOnlyExtensionFilterByInteger.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByInteger && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByInteger copyWith({
    int value,
    TestReadOnlyExtensionFilterByIntegerOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByInteger copy = TestReadOnlyExtensionFilterByInteger();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByIntegerOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestReadOnlyExtensionFilterByIntegerOperatorEnumExtension on TestReadOnlyExtensionFilterByIntegerOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByIntegerOperatorEnum> fromMap = {
    'lessThan': TestReadOnlyExtensionFilterByIntegerOperatorEnum.lessThan,
    'greaterThan': TestReadOnlyExtensionFilterByIntegerOperatorEnum.greaterThan,
    'lessOrEqual': TestReadOnlyExtensionFilterByIntegerOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestReadOnlyExtensionFilterByIntegerOperatorEnum.greaterOrEqual,
    'equal': TestReadOnlyExtensionFilterByIntegerOperatorEnum.equal,
    'notEqual': TestReadOnlyExtensionFilterByIntegerOperatorEnum.notEqual,
  };
  static Map<TestReadOnlyExtensionFilterByIntegerOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByIntegerOperatorEnum.lessThan: 'lessThan',
    TestReadOnlyExtensionFilterByIntegerOperatorEnum.greaterThan: 'greaterThan',
    TestReadOnlyExtensionFilterByIntegerOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestReadOnlyExtensionFilterByIntegerOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestReadOnlyExtensionFilterByIntegerOperatorEnum.equal: 'equal',
    TestReadOnlyExtensionFilterByIntegerOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByIntegerOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByIntegerOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByIntegerOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByIntegerOperatorEnum copyWith(TestReadOnlyExtensionFilterByIntegerOperatorEnum instance) => instance;
}

class TestReadOnlyExtensionFilterByString extends RestSerializable {
  String value;

  TestReadOnlyExtensionFilterByStringOperatorEnum operator_;
  TestReadOnlyExtensionFilterByString();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByString>[] : json.map((value) => TestReadOnlyExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByString && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByString copyWith({
    String value,
    TestReadOnlyExtensionFilterByStringOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByString copy = TestReadOnlyExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension TestReadOnlyExtensionFilterByStringOperatorEnumExtension on TestReadOnlyExtensionFilterByStringOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': TestReadOnlyExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': TestReadOnlyExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': TestReadOnlyExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestReadOnlyExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': TestReadOnlyExtensionFilterByStringOperatorEnum.equal,
    'notEqual': TestReadOnlyExtensionFilterByStringOperatorEnum.notEqual,
    'matches': TestReadOnlyExtensionFilterByStringOperatorEnum.matches,
    'like': TestReadOnlyExtensionFilterByStringOperatorEnum.like,
  };
  static Map<TestReadOnlyExtensionFilterByStringOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    TestReadOnlyExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    TestReadOnlyExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestReadOnlyExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestReadOnlyExtensionFilterByStringOperatorEnum.equal: 'equal',
    TestReadOnlyExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    TestReadOnlyExtensionFilterByStringOperatorEnum.matches: 'matches',
    TestReadOnlyExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByStringOperatorEnum copyWith(TestReadOnlyExtensionFilterByStringOperatorEnum instance) => instance;
}

class TestReadOnlyExtensionFilterByMaterial extends RestSerializable {
  TestReadOnlyExtensionFilterByMaterialValueEnum value;

  TestReadOnlyExtensionFilterByMaterialOperatorEnum operator_;
  TestReadOnlyExtensionFilterByMaterial();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByMaterial[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : TestReadOnlyExtensionFilterByMaterialValueEnumExtension.fromJson(json[r'value']);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByMaterialOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByMaterial.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByMaterial> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByMaterial>[] : json.map((value) => TestReadOnlyExtensionFilterByMaterial.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByMaterial && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByMaterial copyWith({
    TestReadOnlyExtensionFilterByMaterialValueEnum value,
    TestReadOnlyExtensionFilterByMaterialOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByMaterial copy = TestReadOnlyExtensionFilterByMaterial();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByMaterialValueEnum {
  wood,
  plastic,
  fabric,
}

extension TestReadOnlyExtensionFilterByMaterialValueEnumExtension on TestReadOnlyExtensionFilterByMaterialValueEnum {
  static Map<String, TestReadOnlyExtensionFilterByMaterialValueEnum> fromMap = {
    'wood': TestReadOnlyExtensionFilterByMaterialValueEnum.wood,
    'plastic': TestReadOnlyExtensionFilterByMaterialValueEnum.plastic,
    'fabric': TestReadOnlyExtensionFilterByMaterialValueEnum.fabric,
  };
  static Map<TestReadOnlyExtensionFilterByMaterialValueEnum, String> toMap = {
    TestReadOnlyExtensionFilterByMaterialValueEnum.wood: 'wood',
    TestReadOnlyExtensionFilterByMaterialValueEnum.plastic: 'plastic',
    TestReadOnlyExtensionFilterByMaterialValueEnum.fabric: 'fabric',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByMaterialValueEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByMaterialValueEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByMaterialValueEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByMaterialValueEnum copyWith(TestReadOnlyExtensionFilterByMaterialValueEnum instance) => instance;
}

enum TestReadOnlyExtensionFilterByMaterialOperatorEnum {
  equals,
  notEquals,
}

extension TestReadOnlyExtensionFilterByMaterialOperatorEnumExtension on TestReadOnlyExtensionFilterByMaterialOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByMaterialOperatorEnum> fromMap = {
    'equals': TestReadOnlyExtensionFilterByMaterialOperatorEnum.equals,
    'notEquals': TestReadOnlyExtensionFilterByMaterialOperatorEnum.notEquals,
  };
  static Map<TestReadOnlyExtensionFilterByMaterialOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByMaterialOperatorEnum.equals: 'equals',
    TestReadOnlyExtensionFilterByMaterialOperatorEnum.notEquals: 'notEquals',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByMaterialOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByMaterialOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByMaterialOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByMaterialOperatorEnum copyWith(TestReadOnlyExtensionFilterByMaterialOperatorEnum instance) => instance;
}

class TestReadOnlyExtensionFilterByBoolean extends RestSerializable {
  bool value;

  TestReadOnlyExtensionFilterByBooleanOperatorEnum operator_;
  TestReadOnlyExtensionFilterByBoolean();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByBoolean[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as bool);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByBooleanOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByBoolean.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByBoolean> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByBoolean>[] : json.map((value) => TestReadOnlyExtensionFilterByBoolean.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByBoolean && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByBoolean copyWith({
    bool value,
    TestReadOnlyExtensionFilterByBooleanOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByBoolean copy = TestReadOnlyExtensionFilterByBoolean();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByBooleanOperatorEnum {
  equals,
}

extension TestReadOnlyExtensionFilterByBooleanOperatorEnumExtension on TestReadOnlyExtensionFilterByBooleanOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByBooleanOperatorEnum> fromMap = {
    'equals': TestReadOnlyExtensionFilterByBooleanOperatorEnum.equals,
  };
  static Map<TestReadOnlyExtensionFilterByBooleanOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByBooleanOperatorEnum.equals: 'equals',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByBooleanOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByBooleanOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByBooleanOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByBooleanOperatorEnum copyWith(TestReadOnlyExtensionFilterByBooleanOperatorEnum instance) => instance;
}

class TestReadOnlyExtensionFilterByDouble extends RestSerializable {
  double value;

  TestReadOnlyExtensionFilterByDoubleOperatorEnum operator_;
  TestReadOnlyExtensionFilterByDouble();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByDouble[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as double);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByDoubleOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByDouble.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByDouble> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByDouble>[] : json.map((value) => TestReadOnlyExtensionFilterByDouble.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByDouble && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByDouble copyWith({
    double value,
    TestReadOnlyExtensionFilterByDoubleOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByDouble copy = TestReadOnlyExtensionFilterByDouble();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByDoubleOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestReadOnlyExtensionFilterByDoubleOperatorEnumExtension on TestReadOnlyExtensionFilterByDoubleOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByDoubleOperatorEnum> fromMap = {
    'lessThan': TestReadOnlyExtensionFilterByDoubleOperatorEnum.lessThan,
    'greaterThan': TestReadOnlyExtensionFilterByDoubleOperatorEnum.greaterThan,
    'lessOrEqual': TestReadOnlyExtensionFilterByDoubleOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestReadOnlyExtensionFilterByDoubleOperatorEnum.greaterOrEqual,
    'equal': TestReadOnlyExtensionFilterByDoubleOperatorEnum.equal,
    'notEqual': TestReadOnlyExtensionFilterByDoubleOperatorEnum.notEqual,
  };
  static Map<TestReadOnlyExtensionFilterByDoubleOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByDoubleOperatorEnum.lessThan: 'lessThan',
    TestReadOnlyExtensionFilterByDoubleOperatorEnum.greaterThan: 'greaterThan',
    TestReadOnlyExtensionFilterByDoubleOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestReadOnlyExtensionFilterByDoubleOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestReadOnlyExtensionFilterByDoubleOperatorEnum.equal: 'equal',
    TestReadOnlyExtensionFilterByDoubleOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByDoubleOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByDoubleOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByDoubleOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByDoubleOperatorEnum copyWith(TestReadOnlyExtensionFilterByDoubleOperatorEnum instance) => instance;
}

class TestReadOnlyExtensionFilterByTimestamp extends RestSerializable {
  DateTime value;

  TestReadOnlyExtensionFilterByTimestampOperatorEnum operator_;
  TestReadOnlyExtensionFilterByTimestamp();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByTimestamp[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as DateTime);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByTimestampOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByTimestamp.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByTimestamp> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByTimestamp>[] : json.map((value) => TestReadOnlyExtensionFilterByTimestamp.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByTimestamp && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByTimestamp copyWith({
    DateTime value,
    TestReadOnlyExtensionFilterByTimestampOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByTimestamp copy = TestReadOnlyExtensionFilterByTimestamp();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByTimestampOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestReadOnlyExtensionFilterByTimestampOperatorEnumExtension on TestReadOnlyExtensionFilterByTimestampOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByTimestampOperatorEnum> fromMap = {
    'lessThan': TestReadOnlyExtensionFilterByTimestampOperatorEnum.lessThan,
    'greaterThan': TestReadOnlyExtensionFilterByTimestampOperatorEnum.greaterThan,
    'lessOrEqual': TestReadOnlyExtensionFilterByTimestampOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestReadOnlyExtensionFilterByTimestampOperatorEnum.greaterOrEqual,
    'equal': TestReadOnlyExtensionFilterByTimestampOperatorEnum.equal,
    'notEqual': TestReadOnlyExtensionFilterByTimestampOperatorEnum.notEqual,
  };
  static Map<TestReadOnlyExtensionFilterByTimestampOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByTimestampOperatorEnum.lessThan: 'lessThan',
    TestReadOnlyExtensionFilterByTimestampOperatorEnum.greaterThan: 'greaterThan',
    TestReadOnlyExtensionFilterByTimestampOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestReadOnlyExtensionFilterByTimestampOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestReadOnlyExtensionFilterByTimestampOperatorEnum.equal: 'equal',
    TestReadOnlyExtensionFilterByTimestampOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByTimestampOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByTimestampOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByTimestampOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByTimestampOperatorEnum copyWith(TestReadOnlyExtensionFilterByTimestampOperatorEnum instance) => instance;
}

class TestReadOnlyExtensionFilterByDate extends RestSerializable {
  DateTime value;

  TestReadOnlyExtensionFilterByDateOperatorEnum operator_;
  TestReadOnlyExtensionFilterByDate();

  @override
  String toString() {
    return 'TestReadOnlyExtensionFilterByDate[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as DateTime);
    operator_ = (json[r'operator'] == null) ? null : TestReadOnlyExtensionFilterByDateOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestReadOnlyExtensionFilterByDate.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestReadOnlyExtensionFilterByDate> listFromJson(List<dynamic> json) {
    return json == null ? <TestReadOnlyExtensionFilterByDate>[] : json.map((value) => TestReadOnlyExtensionFilterByDate.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionFilterByDate && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionFilterByDate copyWith({
    DateTime value,
    TestReadOnlyExtensionFilterByDateOperatorEnum operator_,
  }) {
    TestReadOnlyExtensionFilterByDate copy = TestReadOnlyExtensionFilterByDate();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestReadOnlyExtensionFilterByDateOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestReadOnlyExtensionFilterByDateOperatorEnumExtension on TestReadOnlyExtensionFilterByDateOperatorEnum {
  static Map<String, TestReadOnlyExtensionFilterByDateOperatorEnum> fromMap = {
    'lessThan': TestReadOnlyExtensionFilterByDateOperatorEnum.lessThan,
    'greaterThan': TestReadOnlyExtensionFilterByDateOperatorEnum.greaterThan,
    'lessOrEqual': TestReadOnlyExtensionFilterByDateOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestReadOnlyExtensionFilterByDateOperatorEnum.greaterOrEqual,
    'equal': TestReadOnlyExtensionFilterByDateOperatorEnum.equal,
    'notEqual': TestReadOnlyExtensionFilterByDateOperatorEnum.notEqual,
  };
  static Map<TestReadOnlyExtensionFilterByDateOperatorEnum, String> toMap = {
    TestReadOnlyExtensionFilterByDateOperatorEnum.lessThan: 'lessThan',
    TestReadOnlyExtensionFilterByDateOperatorEnum.greaterThan: 'greaterThan',
    TestReadOnlyExtensionFilterByDateOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestReadOnlyExtensionFilterByDateOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestReadOnlyExtensionFilterByDateOperatorEnum.equal: 'equal',
    TestReadOnlyExtensionFilterByDateOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestReadOnlyExtensionFilterByDateOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyExtensionFilterByDateOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyExtensionFilterByDateOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyExtensionFilterByDateOperatorEnum copyWith(TestReadOnlyExtensionFilterByDateOperatorEnum instance) => instance;
}

/// Enums
enum TestReadOnlyMaterialRestEnum {
  wood,
  plastic,
  fabric,
}

extension TestReadOnlyMaterialRestEnumExtension on TestReadOnlyMaterialRestEnum {
  static Map<String, TestReadOnlyMaterialRestEnum> fromMap = {
    'wood': TestReadOnlyMaterialRestEnum.wood,
    'plastic': TestReadOnlyMaterialRestEnum.plastic,
    'fabric': TestReadOnlyMaterialRestEnum.fabric,
  };
  static Map<TestReadOnlyMaterialRestEnum, String> toMap = {
    TestReadOnlyMaterialRestEnum.wood: 'wood',
    TestReadOnlyMaterialRestEnum.plastic: 'plastic',
    TestReadOnlyMaterialRestEnum.fabric: 'fabric',
  };

  String toJson() => toMap[this];

  static TestReadOnlyMaterialRestEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestReadOnlyMaterialRestEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestReadOnlyMaterialRestEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestReadOnlyMaterialRestEnum copyWith(TestReadOnlyMaterialRestEnum instance) => instance;
}

/// RangeInputs
class TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo extends RestSerializable {
  dynamic owner;

  TestReadOnlyExtensionQueryCustomizerDoorInfo queryCustomizer;
  TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo();

  @override
  String toString() {
    return 'TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestReadOnlyExtensionQueryCustomizerDoorInfo.fromJson(json[r'queryCustomizer']);
  }

  TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo>[]
        : json.map((value) => TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo copyWith({
    dynamic owner,
    TestReadOnlyExtensionQueryCustomizerDoorInfo queryCustomizer,
  }) {
    TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo copy = TestReadOnlyExtensionnullGetRangeInputColourInfoDoorInfo();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestReadOnlyExtensionnullGetRangeInputRoomInfoColours extends RestSerializable {
  dynamic owner;

  TestReadOnlyExtensionQueryCustomizerColourInfo queryCustomizer;
  TestReadOnlyExtensionnullGetRangeInputRoomInfoColours();

  @override
  String toString() {
    return 'TestReadOnlyExtensionnullGetRangeInputRoomInfoColours[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestReadOnlyExtensionQueryCustomizerColourInfo.fromJson(json[r'queryCustomizer']);
  }

  TestReadOnlyExtensionnullGetRangeInputRoomInfoColours.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestReadOnlyExtensionnullGetRangeInputRoomInfoColours> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionnullGetRangeInputRoomInfoColours>[]
        : json.map((value) => TestReadOnlyExtensionnullGetRangeInputRoomInfoColours.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionnullGetRangeInputRoomInfoColours && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionnullGetRangeInputRoomInfoColours copyWith({
    dynamic owner,
    TestReadOnlyExtensionQueryCustomizerColourInfo queryCustomizer,
  }) {
    TestReadOnlyExtensionnullGetRangeInputRoomInfoColours copy = TestReadOnlyExtensionnullGetRangeInputRoomInfoColours();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures extends RestSerializable {
  dynamic owner;

  TestReadOnlyExtensionQueryCustomizerFurnitureInfo queryCustomizer;
  TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures();

  @override
  String toString() {
    return 'TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestReadOnlyExtensionQueryCustomizerFurnitureInfo.fromJson(json[r'queryCustomizer']);
  }

  TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures>[]
        : json.map((value) => TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures && runtimeType == other.runtimeType) {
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

  TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures copyWith({
    dynamic owner,
    TestReadOnlyExtensionQueryCustomizerFurnitureInfo queryCustomizer,
  }) {
    TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures copy = TestReadOnlyExtensionnullGetRangeInputRoomInfoFurnitures();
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

class TestReadOnlyIdentifier {}
