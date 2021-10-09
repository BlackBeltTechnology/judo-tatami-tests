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
class TestOptionalTypeExtensionQueryCustomizerBank extends RestSerializable {
  String mask;
  TestOptionalTypeExtensionSeekBank seek;
  List<TestOptionalTypeExtensionOrderingTypeBank> orderBy = [];
  List<TestOptionalTypeExtensionFilterByString> address = [];
  List<TestOptionalTypeExtensionFilterByString> name = [];

  TestOptionalTypeExtensionQueryCustomizerBank();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionQueryCustomizerBank[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOptionalTypeExtensionSeekBank.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBank.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'address']);
    name = json[r'name'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestOptionalTypeExtensionQueryCustomizerBank.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionQueryCustomizerBank> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionQueryCustomizerBank>[]
        : json.map((value) => TestOptionalTypeExtensionQueryCustomizerBank.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionQueryCustomizerBank && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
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
    if (address != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(address);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }

    return hashCode;
  }

  TestOptionalTypeExtensionQueryCustomizerBank copyWith({
    String mask,
    TestOptionalTypeExtensionSeekBank seek,
    List<TestOptionalTypeExtensionOrderingTypeBank> orderBy,
    List<TestOptionalTypeExtensionFilterByString> address,
    List<TestOptionalTypeExtensionFilterByString> name,
  }) {
    TestOptionalTypeExtensionQueryCustomizerBank copy = TestOptionalTypeExtensionQueryCustomizerBank();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionOrderingTypeBank>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestOptionalTypeExtensionSeekBank extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOptionalTypeExtensionSeekBank();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionSeekBank[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOptionalTypeExtensionSeekBank.fromJson(dynamic json) {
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

  static List<TestOptionalTypeExtensionSeekBank> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionSeekBank>[] : json.map((value) => TestOptionalTypeExtensionSeekBank.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionSeekBank && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionSeekBank copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOptionalTypeExtensionSeekBank copy = TestOptionalTypeExtensionSeekBank();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOptionalTypeExtensionOrderingTypeBank extends RestSerializable {
  TestOptionalTypeExtensionOrderingTypeBankAttributeEnum attribute;
  bool descending;

  TestOptionalTypeExtensionOrderingTypeBank();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionOrderingTypeBank[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOptionalTypeExtensionOrderingTypeBank.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOptionalTypeExtensionOrderingTypeBank> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionOrderingTypeBank>[]
        : json.map((value) => TestOptionalTypeExtensionOrderingTypeBank.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionOrderingTypeBank && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionOrderingTypeBank copyWith({
    TestOptionalTypeExtensionOrderingTypeBankAttributeEnum attribute,
    bool descending,
  }) {
    TestOptionalTypeExtensionOrderingTypeBank copy = TestOptionalTypeExtensionOrderingTypeBank();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOptionalTypeExtensionOrderingTypeBankAttributeEnum {
  address,
  name,
}

extension TestOptionalTypeExtensionOrderingTypeBankAttributeEnumExtension on TestOptionalTypeExtensionOrderingTypeBankAttributeEnum {
  static Map<String, TestOptionalTypeExtensionOrderingTypeBankAttributeEnum> fromMap = {
    'address': TestOptionalTypeExtensionOrderingTypeBankAttributeEnum.address,
    'name': TestOptionalTypeExtensionOrderingTypeBankAttributeEnum.name,
  };
  static Map<TestOptionalTypeExtensionOrderingTypeBankAttributeEnum, String> toMap = {
    TestOptionalTypeExtensionOrderingTypeBankAttributeEnum.address: 'address',
    TestOptionalTypeExtensionOrderingTypeBankAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestOptionalTypeExtensionOrderingTypeBankAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionOrderingTypeBankAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionOrderingTypeBankAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionOrderingTypeBankAttributeEnum copyWith(TestOptionalTypeExtensionOrderingTypeBankAttributeEnum instance) => instance;
}

class TestOptionalTypeExtensionQueryCustomizerBankAccount extends RestSerializable {
  String mask;
  TestOptionalTypeExtensionSeekBankAccount seek;
  List<TestOptionalTypeExtensionOrderingTypeBankAccount> orderBy = [];
  List<TestOptionalTypeExtensionFilterByString> bankName = [];
  List<TestOptionalTypeExtensionFilterByBoolean> credit = [];
  List<TestOptionalTypeExtensionFilterByInteger> deposit = [];
  List<TestOptionalTypeExtensionFilterByString> number = [];
  List<TestOptionalTypeExtensionFilterByInteger> withdrawal = [];

  TestOptionalTypeExtensionQueryCustomizerBankAccount();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionQueryCustomizerBankAccount[mask=$mask,seek=$seek,orderBy=$orderBy,bankName=$bankName,credit=$credit,deposit=$deposit,number=$number,withdrawal=$withdrawal]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOptionalTypeExtensionSeekBankAccount.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankAccount.listFromJson(json[r'_orderBy']);
    bankName = json[r'bankName'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'bankName']);
    credit = json[r'credit'] == null ? null : TestOptionalTypeExtensionFilterByBoolean.listFromJson(json[r'credit']);
    deposit = json[r'deposit'] == null ? null : TestOptionalTypeExtensionFilterByInteger.listFromJson(json[r'deposit']);
    number = json[r'number'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'number']);
    withdrawal = json[r'withdrawal'] == null ? null : TestOptionalTypeExtensionFilterByInteger.listFromJson(json[r'withdrawal']);
  }

  TestOptionalTypeExtensionQueryCustomizerBankAccount.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'bankName'] = bankName != null ? bankName.map((v) => v.toJson()).toList() : null;
    json[r'credit'] = credit != null ? credit.map((v) => v.toJson()).toList() : null;
    json[r'deposit'] = deposit != null ? deposit.map((v) => v.toJson()).toList() : null;
    json[r'number'] = number != null ? number.map((v) => v.toJson()).toList() : null;
    json[r'withdrawal'] = withdrawal != null ? withdrawal.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionQueryCustomizerBankAccount> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionQueryCustomizerBankAccount>[]
        : json.map((value) => TestOptionalTypeExtensionQueryCustomizerBankAccount.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionQueryCustomizerBankAccount && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(bankName, other.bankName) &&
          const ListEquality().equals(credit, other.credit) &&
          const ListEquality().equals(deposit, other.deposit) &&
          const ListEquality().equals(number, other.number) &&
          const ListEquality().equals(withdrawal, other.withdrawal);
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
    if (bankName != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(bankName);
    }
    if (credit != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(credit);
    }
    if (deposit != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(deposit);
    }
    if (number != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(number);
    }
    if (withdrawal != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(withdrawal);
    }

    return hashCode;
  }

  TestOptionalTypeExtensionQueryCustomizerBankAccount copyWith({
    String mask,
    TestOptionalTypeExtensionSeekBankAccount seek,
    List<TestOptionalTypeExtensionOrderingTypeBankAccount> orderBy,
    List<TestOptionalTypeExtensionFilterByString> bankName,
    List<TestOptionalTypeExtensionFilterByBoolean> credit,
    List<TestOptionalTypeExtensionFilterByInteger> deposit,
    List<TestOptionalTypeExtensionFilterByString> number,
    List<TestOptionalTypeExtensionFilterByInteger> withdrawal,
  }) {
    TestOptionalTypeExtensionQueryCustomizerBankAccount copy = TestOptionalTypeExtensionQueryCustomizerBankAccount();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    bankName ??= this.bankName;
    credit ??= this.credit;
    deposit ??= this.deposit;
    number ??= this.number;
    withdrawal ??= this.withdrawal;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionOrderingTypeBankAccount>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.bankName = (bankName == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(bankName));
    copy.credit = (credit == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(credit));
    copy.deposit = (deposit == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(deposit));
    copy.number = (number == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(number));
    copy.withdrawal = (withdrawal == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(withdrawal));

    return copy;
  }
}

class TestOptionalTypeExtensionSeekBankAccount extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOptionalTypeExtensionSeekBankAccount();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionSeekBankAccount[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOptionalTypeExtensionSeekBankAccount.fromJson(dynamic json) {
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

  static List<TestOptionalTypeExtensionSeekBankAccount> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionSeekBankAccount>[] : json.map((value) => TestOptionalTypeExtensionSeekBankAccount.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionSeekBankAccount && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionSeekBankAccount copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOptionalTypeExtensionSeekBankAccount copy = TestOptionalTypeExtensionSeekBankAccount();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOptionalTypeExtensionOrderingTypeBankAccount extends RestSerializable {
  TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum attribute;
  bool descending;

  TestOptionalTypeExtensionOrderingTypeBankAccount();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionOrderingTypeBankAccount[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOptionalTypeExtensionOrderingTypeBankAccount.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOptionalTypeExtensionOrderingTypeBankAccount> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionOrderingTypeBankAccount>[]
        : json.map((value) => TestOptionalTypeExtensionOrderingTypeBankAccount.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionOrderingTypeBankAccount && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionOrderingTypeBankAccount copyWith({
    TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum attribute,
    bool descending,
  }) {
    TestOptionalTypeExtensionOrderingTypeBankAccount copy = TestOptionalTypeExtensionOrderingTypeBankAccount();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum {
  bankName,
  credit,
  deposit,
  number,
  withdrawal,
}

extension TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnumExtension on TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum {
  static Map<String, TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum> fromMap = {
    'bankName': TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.bankName,
    'credit': TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.credit,
    'deposit': TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.deposit,
    'number': TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.number,
    'withdrawal': TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.withdrawal,
  };
  static Map<TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum, String> toMap = {
    TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.bankName: 'bankName',
    TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.credit: 'credit',
    TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.deposit: 'deposit',
    TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.number: 'number',
    TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum.withdrawal: 'withdrawal',
  };

  String toJson() => toMap[this];

  static TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum copyWith(TestOptionalTypeExtensionOrderingTypeBankAccountAttributeEnum instance) =>
      instance;
}

class TestOptionalTypeExtensionQueryCustomizerBankAccountInfo extends RestSerializable {
  String mask;
  TestOptionalTypeExtensionSeekBankAccountInfo seek;
  List<TestOptionalTypeExtensionOrderingTypeBankAccountInfo> orderBy = [];
  List<TestOptionalTypeExtensionFilterByInteger> balance = [];
  List<TestOptionalTypeExtensionFilterByString> bankName = [];
  List<TestOptionalTypeExtensionFilterByBoolean> credit = [];
  List<TestOptionalTypeExtensionFilterByInteger> deposit = [];
  List<TestOptionalTypeExtensionFilterByString> number = [];
  List<TestOptionalTypeExtensionFilterByInteger> withdrawal = [];

  TestOptionalTypeExtensionQueryCustomizerBankAccountInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionQueryCustomizerBankAccountInfo[mask=$mask,seek=$seek,orderBy=$orderBy,balance=$balance,bankName=$bankName,credit=$credit,deposit=$deposit,number=$number,withdrawal=$withdrawal]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOptionalTypeExtensionSeekBankAccountInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankAccountInfo.listFromJson(json[r'_orderBy']);
    balance = json[r'balance'] == null ? null : TestOptionalTypeExtensionFilterByInteger.listFromJson(json[r'balance']);
    bankName = json[r'bankName'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'bankName']);
    credit = json[r'credit'] == null ? null : TestOptionalTypeExtensionFilterByBoolean.listFromJson(json[r'credit']);
    deposit = json[r'deposit'] == null ? null : TestOptionalTypeExtensionFilterByInteger.listFromJson(json[r'deposit']);
    number = json[r'number'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'number']);
    withdrawal = json[r'withdrawal'] == null ? null : TestOptionalTypeExtensionFilterByInteger.listFromJson(json[r'withdrawal']);
  }

  TestOptionalTypeExtensionQueryCustomizerBankAccountInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'balance'] = balance != null ? balance.map((v) => v.toJson()).toList() : null;
    json[r'bankName'] = bankName != null ? bankName.map((v) => v.toJson()).toList() : null;
    json[r'credit'] = credit != null ? credit.map((v) => v.toJson()).toList() : null;
    json[r'deposit'] = deposit != null ? deposit.map((v) => v.toJson()).toList() : null;
    json[r'number'] = number != null ? number.map((v) => v.toJson()).toList() : null;
    json[r'withdrawal'] = withdrawal != null ? withdrawal.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionQueryCustomizerBankAccountInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionQueryCustomizerBankAccountInfo>[]
        : json.map((value) => TestOptionalTypeExtensionQueryCustomizerBankAccountInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionQueryCustomizerBankAccountInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(balance, other.balance) &&
          const ListEquality().equals(bankName, other.bankName) &&
          const ListEquality().equals(credit, other.credit) &&
          const ListEquality().equals(deposit, other.deposit) &&
          const ListEquality().equals(number, other.number) &&
          const ListEquality().equals(withdrawal, other.withdrawal);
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
    if (balance != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(balance);
    }
    if (bankName != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(bankName);
    }
    if (credit != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(credit);
    }
    if (deposit != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(deposit);
    }
    if (number != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(number);
    }
    if (withdrawal != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(withdrawal);
    }

    return hashCode;
  }

  TestOptionalTypeExtensionQueryCustomizerBankAccountInfo copyWith({
    String mask,
    TestOptionalTypeExtensionSeekBankAccountInfo seek,
    List<TestOptionalTypeExtensionOrderingTypeBankAccountInfo> orderBy,
    List<TestOptionalTypeExtensionFilterByInteger> balance,
    List<TestOptionalTypeExtensionFilterByString> bankName,
    List<TestOptionalTypeExtensionFilterByBoolean> credit,
    List<TestOptionalTypeExtensionFilterByInteger> deposit,
    List<TestOptionalTypeExtensionFilterByString> number,
    List<TestOptionalTypeExtensionFilterByInteger> withdrawal,
  }) {
    TestOptionalTypeExtensionQueryCustomizerBankAccountInfo copy = TestOptionalTypeExtensionQueryCustomizerBankAccountInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    balance ??= this.balance;
    bankName ??= this.bankName;
    credit ??= this.credit;
    deposit ??= this.deposit;
    number ??= this.number;
    withdrawal ??= this.withdrawal;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionOrderingTypeBankAccountInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.balance = (balance == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(balance));
    copy.bankName = (bankName == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(bankName));
    copy.credit = (credit == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByBoolean>).map((data) => data.copyWith()).toList();
          }(credit));
    copy.deposit = (deposit == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(deposit));
    copy.number = (number == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(number));
    copy.withdrawal = (withdrawal == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(withdrawal));

    return copy;
  }
}

class TestOptionalTypeExtensionSeekBankAccountInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOptionalTypeExtensionSeekBankAccountInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionSeekBankAccountInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOptionalTypeExtensionSeekBankAccountInfo.fromJson(dynamic json) {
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

  static List<TestOptionalTypeExtensionSeekBankAccountInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionSeekBankAccountInfo>[]
        : json.map((value) => TestOptionalTypeExtensionSeekBankAccountInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionSeekBankAccountInfo && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionSeekBankAccountInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOptionalTypeExtensionSeekBankAccountInfo copy = TestOptionalTypeExtensionSeekBankAccountInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOptionalTypeExtensionOrderingTypeBankAccountInfo extends RestSerializable {
  TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum attribute;
  bool descending;

  TestOptionalTypeExtensionOrderingTypeBankAccountInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionOrderingTypeBankAccountInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOptionalTypeExtensionOrderingTypeBankAccountInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOptionalTypeExtensionOrderingTypeBankAccountInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionOrderingTypeBankAccountInfo>[]
        : json.map((value) => TestOptionalTypeExtensionOrderingTypeBankAccountInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionOrderingTypeBankAccountInfo && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionOrderingTypeBankAccountInfo copyWith({
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOptionalTypeExtensionOrderingTypeBankAccountInfo copy = TestOptionalTypeExtensionOrderingTypeBankAccountInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum {
  balance,
  bankName,
  credit,
  deposit,
  number,
  withdrawal,
}

extension TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnumExtension on TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum {
  static Map<String, TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum> fromMap = {
    'balance': TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.balance,
    'bankName': TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.bankName,
    'credit': TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.credit,
    'deposit': TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.deposit,
    'number': TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.number,
    'withdrawal': TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.withdrawal,
  };
  static Map<TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum, String> toMap = {
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.balance: 'balance',
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.bankName: 'bankName',
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.credit: 'credit',
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.deposit: 'deposit',
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.number: 'number',
    TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum.withdrawal: 'withdrawal',
  };

  String toJson() => toMap[this];

  static TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum copyWith(
          TestOptionalTypeExtensionOrderingTypeBankAccountInfoAttributeEnum instance) =>
      instance;
}

class TestOptionalTypeExtensionQueryCustomizerBankInfo extends RestSerializable {
  String mask;
  TestOptionalTypeExtensionSeekBankInfo seek;
  List<TestOptionalTypeExtensionOrderingTypeBankInfo> orderBy = [];
  List<TestOptionalTypeExtensionFilterByString> address = [];
  List<TestOptionalTypeExtensionFilterByString> name = [];

  TestOptionalTypeExtensionQueryCustomizerBankInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionQueryCustomizerBankInfo[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,name=$name]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOptionalTypeExtensionSeekBankInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankInfo.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'address']);
    name = json[r'name'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'name']);
  }

  TestOptionalTypeExtensionQueryCustomizerBankInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionQueryCustomizerBankInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionQueryCustomizerBankInfo>[]
        : json.map((value) => TestOptionalTypeExtensionQueryCustomizerBankInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionQueryCustomizerBankInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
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
    if (address != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(address);
    }
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }

    return hashCode;
  }

  TestOptionalTypeExtensionQueryCustomizerBankInfo copyWith({
    String mask,
    TestOptionalTypeExtensionSeekBankInfo seek,
    List<TestOptionalTypeExtensionOrderingTypeBankInfo> orderBy,
    List<TestOptionalTypeExtensionFilterByString> address,
    List<TestOptionalTypeExtensionFilterByString> name,
  }) {
    TestOptionalTypeExtensionQueryCustomizerBankInfo copy = TestOptionalTypeExtensionQueryCustomizerBankInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    name ??= this.name;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionOrderingTypeBankInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));

    return copy;
  }
}

class TestOptionalTypeExtensionSeekBankInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOptionalTypeExtensionSeekBankInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionSeekBankInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOptionalTypeExtensionSeekBankInfo.fromJson(dynamic json) {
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

  static List<TestOptionalTypeExtensionSeekBankInfo> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionSeekBankInfo>[] : json.map((value) => TestOptionalTypeExtensionSeekBankInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionSeekBankInfo && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionSeekBankInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOptionalTypeExtensionSeekBankInfo copy = TestOptionalTypeExtensionSeekBankInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOptionalTypeExtensionOrderingTypeBankInfo extends RestSerializable {
  TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum attribute;
  bool descending;

  TestOptionalTypeExtensionOrderingTypeBankInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionOrderingTypeBankInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOptionalTypeExtensionOrderingTypeBankInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOptionalTypeExtensionOrderingTypeBankInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionOrderingTypeBankInfo>[]
        : json.map((value) => TestOptionalTypeExtensionOrderingTypeBankInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionOrderingTypeBankInfo && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionOrderingTypeBankInfo copyWith({
    TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOptionalTypeExtensionOrderingTypeBankInfo copy = TestOptionalTypeExtensionOrderingTypeBankInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum {
  address,
  name,
}

extension TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnumExtension on TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum {
  static Map<String, TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum> fromMap = {
    'address': TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum.address,
    'name': TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum.name,
  };
  static Map<TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum, String> toMap = {
    TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum.address: 'address',
    TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum.name: 'name',
  };

  String toJson() => toMap[this];

  static TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum copyWith(TestOptionalTypeExtensionOrderingTypeBankInfoAttributeEnum instance) => instance;
}

class TestOptionalTypeExtensionQueryCustomizerCompany extends RestSerializable {
  String mask;
  TestOptionalTypeExtensionSeekCompany seek;
  List<TestOptionalTypeExtensionOrderingTypeCompany> orderBy = [];
  List<TestOptionalTypeExtensionFilterByString> address = [];
  List<TestOptionalTypeExtensionFilterByString> name = [];
  List<TestOptionalTypeExtensionFilterByString> nameAndAddress = [];
  List<TestOptionalTypeExtensionFilterByInteger> regNumber = [];

  TestOptionalTypeExtensionQueryCustomizerCompany();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionQueryCustomizerCompany[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,name=$name,nameAndAddress=$nameAndAddress,regNumber=$regNumber]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOptionalTypeExtensionSeekCompany.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOptionalTypeExtensionOrderingTypeCompany.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'address']);
    name = json[r'name'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'name']);
    nameAndAddress = json[r'nameAndAddress'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'nameAndAddress']);
    regNumber = json[r'regNumber'] == null ? null : TestOptionalTypeExtensionFilterByInteger.listFromJson(json[r'regNumber']);
  }

  TestOptionalTypeExtensionQueryCustomizerCompany.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;
    json[r'nameAndAddress'] = nameAndAddress != null ? nameAndAddress.map((v) => v.toJson()).toList() : null;
    json[r'regNumber'] = regNumber != null ? regNumber.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionQueryCustomizerCompany> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionQueryCustomizerCompany>[]
        : json.map((value) => TestOptionalTypeExtensionQueryCustomizerCompany.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionQueryCustomizerCompany && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
          const ListEquality().equals(name, other.name) &&
          const ListEquality().equals(nameAndAddress, other.nameAndAddress) &&
          const ListEquality().equals(regNumber, other.regNumber);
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
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }
    if (nameAndAddress != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(nameAndAddress);
    }
    if (regNumber != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(regNumber);
    }

    return hashCode;
  }

  TestOptionalTypeExtensionQueryCustomizerCompany copyWith({
    String mask,
    TestOptionalTypeExtensionSeekCompany seek,
    List<TestOptionalTypeExtensionOrderingTypeCompany> orderBy,
    List<TestOptionalTypeExtensionFilterByString> address,
    List<TestOptionalTypeExtensionFilterByString> name,
    List<TestOptionalTypeExtensionFilterByString> nameAndAddress,
    List<TestOptionalTypeExtensionFilterByInteger> regNumber,
  }) {
    TestOptionalTypeExtensionQueryCustomizerCompany copy = TestOptionalTypeExtensionQueryCustomizerCompany();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    name ??= this.name;
    nameAndAddress ??= this.nameAndAddress;
    regNumber ??= this.regNumber;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionOrderingTypeCompany>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));
    copy.nameAndAddress = (nameAndAddress == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(nameAndAddress));
    copy.regNumber = (regNumber == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
          }(regNumber));

    return copy;
  }
}

class TestOptionalTypeExtensionSeekCompany extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOptionalTypeExtensionSeekCompany();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionSeekCompany[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOptionalTypeExtensionSeekCompany.fromJson(dynamic json) {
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

  static List<TestOptionalTypeExtensionSeekCompany> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionSeekCompany>[] : json.map((value) => TestOptionalTypeExtensionSeekCompany.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionSeekCompany && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionSeekCompany copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOptionalTypeExtensionSeekCompany copy = TestOptionalTypeExtensionSeekCompany();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOptionalTypeExtensionOrderingTypeCompany extends RestSerializable {
  TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum attribute;
  bool descending;

  TestOptionalTypeExtensionOrderingTypeCompany();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionOrderingTypeCompany[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOptionalTypeExtensionOrderingTypeCompany.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOptionalTypeExtensionOrderingTypeCompany> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionOrderingTypeCompany>[]
        : json.map((value) => TestOptionalTypeExtensionOrderingTypeCompany.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionOrderingTypeCompany && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionOrderingTypeCompany copyWith({
    TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum attribute,
    bool descending,
  }) {
    TestOptionalTypeExtensionOrderingTypeCompany copy = TestOptionalTypeExtensionOrderingTypeCompany();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum {
  address,
  name,
  nameAndAddress,
  regNumber,
}

extension TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnumExtension on TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum {
  static Map<String, TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum> fromMap = {
    'address': TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.address,
    'name': TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.name,
    'nameAndAddress': TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.nameAndAddress,
    'regNumber': TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.regNumber,
  };
  static Map<TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum, String> toMap = {
    TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.address: 'address',
    TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.name: 'name',
    TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.nameAndAddress: 'nameAndAddress',
    TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum.regNumber: 'regNumber',
  };

  String toJson() => toMap[this];

  static TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum copyWith(TestOptionalTypeExtensionOrderingTypeCompanyAttributeEnum instance) => instance;
}

class TestOptionalTypeExtensionQueryCustomizerCompanyInfo extends RestSerializable {
  String mask;
  TestOptionalTypeExtensionSeekCompanyInfo seek;
  List<TestOptionalTypeExtensionOrderingTypeCompanyInfo> orderBy = [];
  List<TestOptionalTypeExtensionFilterByString> address = [];
  List<TestOptionalTypeExtensionFilterByString> name = [];
  List<TestOptionalTypeExtensionFilterByString> nameAndAddress = [];
  List<TestOptionalTypeExtensionFilterByString> nameAndRegNumber = [];

  TestOptionalTypeExtensionQueryCustomizerCompanyInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionQueryCustomizerCompanyInfo[mask=$mask,seek=$seek,orderBy=$orderBy,address=$address,name=$name,nameAndAddress=$nameAndAddress,nameAndRegNumber=$nameAndRegNumber]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
    seek = (json[r'_seek'] == null) ? null : TestOptionalTypeExtensionSeekCompanyInfo.fromJson(json[r'_seek']);
    orderBy = (json[r'_orderBy'] == null) ? null : TestOptionalTypeExtensionOrderingTypeCompanyInfo.listFromJson(json[r'_orderBy']);
    address = json[r'address'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'address']);
    name = json[r'name'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'name']);
    nameAndAddress = json[r'nameAndAddress'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'nameAndAddress']);
    nameAndRegNumber = json[r'nameAndRegNumber'] == null ? null : TestOptionalTypeExtensionFilterByString.listFromJson(json[r'nameAndRegNumber']);
  }

  TestOptionalTypeExtensionQueryCustomizerCompanyInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};

    json[r'_mask'] = mask;
    json[r'_seek'] = seek != null ? seek.toJson() : null;
    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
    json[r'address'] = address != null ? address.map((v) => v.toJson()).toList() : null;
    json[r'name'] = name != null ? name.map((v) => v.toJson()).toList() : null;
    json[r'nameAndAddress'] = nameAndAddress != null ? nameAndAddress.map((v) => v.toJson()).toList() : null;
    json[r'nameAndRegNumber'] = nameAndRegNumber != null ? nameAndRegNumber.map((v) => v.toJson()).toList() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionQueryCustomizerCompanyInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionQueryCustomizerCompanyInfo>[]
        : json.map((value) => TestOptionalTypeExtensionQueryCustomizerCompanyInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionQueryCustomizerCompanyInfo && runtimeType == other.runtimeType) {
      return const ListEquality().equals(orderBy, other.orderBy) &&
          mask == other.mask &&
          seek == other.seek &&
          const ListEquality().equals(address, other.address) &&
          const ListEquality().equals(name, other.name) &&
          const ListEquality().equals(nameAndAddress, other.nameAndAddress) &&
          const ListEquality().equals(nameAndRegNumber, other.nameAndRegNumber);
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
    if (name != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(name);
    }
    if (nameAndAddress != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(nameAndAddress);
    }
    if (nameAndRegNumber != null) {
      hashCode = hashCode * 31 + const ListEquality().hash(nameAndRegNumber);
    }

    return hashCode;
  }

  TestOptionalTypeExtensionQueryCustomizerCompanyInfo copyWith({
    String mask,
    TestOptionalTypeExtensionSeekCompanyInfo seek,
    List<TestOptionalTypeExtensionOrderingTypeCompanyInfo> orderBy,
    List<TestOptionalTypeExtensionFilterByString> address,
    List<TestOptionalTypeExtensionFilterByString> name,
    List<TestOptionalTypeExtensionFilterByString> nameAndAddress,
    List<TestOptionalTypeExtensionFilterByString> nameAndRegNumber,
  }) {
    TestOptionalTypeExtensionQueryCustomizerCompanyInfo copy = TestOptionalTypeExtensionQueryCustomizerCompanyInfo();
    seek ??= this.seek;
    orderBy ??= this.orderBy;
    mask ??= this.mask;
    address ??= this.address;
    name ??= this.name;
    nameAndAddress ??= this.nameAndAddress;
    nameAndRegNumber ??= this.nameAndRegNumber;

    copy.mask = mask;
    copy.seek = seek?.copyWith();
    copy.orderBy = (orderBy == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionOrderingTypeCompanyInfo>).map((data) => data.copyWith()).toList();
          }(orderBy));
    copy.address = (address == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(address));
    copy.name = (name == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(name));
    copy.nameAndAddress = (nameAndAddress == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(nameAndAddress));
    copy.nameAndRegNumber = (nameAndRegNumber == null)
        ? null
        : ((data) {
            return (data as List<TestOptionalTypeExtensionFilterByString>).map((data) => data.copyWith()).toList();
          }(nameAndRegNumber));

    return copy;
  }
}

class TestOptionalTypeExtensionSeekCompanyInfo extends RestSerializable {
  dynamic lastItem;
  int limit;
  bool reverse;

  TestOptionalTypeExtensionSeekCompanyInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionSeekCompanyInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    lastItem = json[r'lastItem'];
    limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
    reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
  }

  TestOptionalTypeExtensionSeekCompanyInfo.fromJson(dynamic json) {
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

  static List<TestOptionalTypeExtensionSeekCompanyInfo> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionSeekCompanyInfo>[] : json.map((value) => TestOptionalTypeExtensionSeekCompanyInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionSeekCompanyInfo && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionSeekCompanyInfo copyWith({
    dynamic lastItem,
    int limit,
    bool reverse,
  }) {
    TestOptionalTypeExtensionSeekCompanyInfo copy = TestOptionalTypeExtensionSeekCompanyInfo();
    lastItem ??= this.lastItem;
    limit ??= this.limit;
    reverse ??= this.reverse;

    copy.lastItem = lastItem;
    copy.limit = limit;
    copy.reverse = reverse;

    return copy;
  }
}

class TestOptionalTypeExtensionOrderingTypeCompanyInfo extends RestSerializable {
  TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum attribute;
  bool descending;

  TestOptionalTypeExtensionOrderingTypeCompanyInfo();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionOrderingTypeCompanyInfo[attribute=$attribute, descending=$descending, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    attribute = (json[r'attribute'] == null) ? null : TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnumExtension.fromJson(json[r'attribute']);
    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
  }

  TestOptionalTypeExtensionOrderingTypeCompanyInfo.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
    json[r'descending'] = descending;
    return json;
  }

  static List<TestOptionalTypeExtensionOrderingTypeCompanyInfo> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionOrderingTypeCompanyInfo>[]
        : json.map((value) => TestOptionalTypeExtensionOrderingTypeCompanyInfo.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionOrderingTypeCompanyInfo && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionOrderingTypeCompanyInfo copyWith({
    TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum attribute,
    bool descending,
  }) {
    TestOptionalTypeExtensionOrderingTypeCompanyInfo copy = TestOptionalTypeExtensionOrderingTypeCompanyInfo();
    attribute ??= this.attribute;
    descending ??= this.descending;

    copy.attribute = attribute;
    copy.descending = descending;

    return copy;
  }
}

enum TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum {
  address,
  name,
  nameAndAddress,
  nameAndRegNumber,
}

extension TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnumExtension on TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum {
  static Map<String, TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum> fromMap = {
    'address': TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.address,
    'name': TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.name,
    'nameAndAddress': TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.nameAndAddress,
    'nameAndRegNumber': TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.nameAndRegNumber,
  };
  static Map<TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum, String> toMap = {
    TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.address: 'address',
    TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.name: 'name',
    TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.nameAndAddress: 'nameAndAddress',
    TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum.nameAndRegNumber: 'nameAndRegNumber',
  };

  String toJson() => toMap[this];

  static TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum copyWith(TestOptionalTypeExtensionOrderingTypeCompanyInfoAttributeEnum instance) =>
      instance;
}

/// Filters
class TestOptionalTypeExtensionFilterByString extends RestSerializable {
  String value;

  TestOptionalTypeExtensionFilterByStringOperatorEnum operator_;
  TestOptionalTypeExtensionFilterByString();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionFilterByString[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as String);
    operator_ = (json[r'operator'] == null) ? null : TestOptionalTypeExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOptionalTypeExtensionFilterByString.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOptionalTypeExtensionFilterByString> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionFilterByString>[] : json.map((value) => TestOptionalTypeExtensionFilterByString.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionFilterByString && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionFilterByString copyWith({
    String value,
    TestOptionalTypeExtensionFilterByStringOperatorEnum operator_,
  }) {
    TestOptionalTypeExtensionFilterByString copy = TestOptionalTypeExtensionFilterByString();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOptionalTypeExtensionFilterByStringOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  like,
}

extension TestOptionalTypeExtensionFilterByStringOperatorEnumExtension on TestOptionalTypeExtensionFilterByStringOperatorEnum {
  static Map<String, TestOptionalTypeExtensionFilterByStringOperatorEnum> fromMap = {
    'lessThan': TestOptionalTypeExtensionFilterByStringOperatorEnum.lessThan,
    'greaterThan': TestOptionalTypeExtensionFilterByStringOperatorEnum.greaterThan,
    'lessOrEqual': TestOptionalTypeExtensionFilterByStringOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestOptionalTypeExtensionFilterByStringOperatorEnum.greaterOrEqual,
    'equal': TestOptionalTypeExtensionFilterByStringOperatorEnum.equal,
    'notEqual': TestOptionalTypeExtensionFilterByStringOperatorEnum.notEqual,
    'matches': TestOptionalTypeExtensionFilterByStringOperatorEnum.matches,
    'like': TestOptionalTypeExtensionFilterByStringOperatorEnum.like,
  };
  static Map<TestOptionalTypeExtensionFilterByStringOperatorEnum, String> toMap = {
    TestOptionalTypeExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.equal: 'equal',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.matches: 'matches',
    TestOptionalTypeExtensionFilterByStringOperatorEnum.like: 'like',
  };

  String toJson() => toMap[this];
  static TestOptionalTypeExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionFilterByStringOperatorEnum copyWith(TestOptionalTypeExtensionFilterByStringOperatorEnum instance) => instance;
}

class TestOptionalTypeExtensionFilterByBoolean extends RestSerializable {
  bool value;

  TestOptionalTypeExtensionFilterByBooleanOperatorEnum operator_;
  TestOptionalTypeExtensionFilterByBoolean();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionFilterByBoolean[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as bool);
    operator_ = (json[r'operator'] == null) ? null : TestOptionalTypeExtensionFilterByBooleanOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOptionalTypeExtensionFilterByBoolean.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOptionalTypeExtensionFilterByBoolean> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionFilterByBoolean>[] : json.map((value) => TestOptionalTypeExtensionFilterByBoolean.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionFilterByBoolean && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionFilterByBoolean copyWith({
    bool value,
    TestOptionalTypeExtensionFilterByBooleanOperatorEnum operator_,
  }) {
    TestOptionalTypeExtensionFilterByBoolean copy = TestOptionalTypeExtensionFilterByBoolean();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOptionalTypeExtensionFilterByBooleanOperatorEnum {
  equals,
}

extension TestOptionalTypeExtensionFilterByBooleanOperatorEnumExtension on TestOptionalTypeExtensionFilterByBooleanOperatorEnum {
  static Map<String, TestOptionalTypeExtensionFilterByBooleanOperatorEnum> fromMap = {
    'equals': TestOptionalTypeExtensionFilterByBooleanOperatorEnum.equals,
  };
  static Map<TestOptionalTypeExtensionFilterByBooleanOperatorEnum, String> toMap = {
    TestOptionalTypeExtensionFilterByBooleanOperatorEnum.equals: 'equals',
  };

  String toJson() => toMap[this];
  static TestOptionalTypeExtensionFilterByBooleanOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionFilterByBooleanOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionFilterByBooleanOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionFilterByBooleanOperatorEnum copyWith(TestOptionalTypeExtensionFilterByBooleanOperatorEnum instance) => instance;
}

class TestOptionalTypeExtensionFilterByInteger extends RestSerializable {
  int value;

  TestOptionalTypeExtensionFilterByIntegerOperatorEnum operator_;
  TestOptionalTypeExtensionFilterByInteger();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionFilterByInteger[value=$value, operator_=$operator_, ]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    value = (json[r'value'] == null) ? null : (json[r'value'] as int);
    operator_ = (json[r'operator'] == null) ? null : TestOptionalTypeExtensionFilterByIntegerOperatorEnumExtension.fromJson(json[r'operator']);
  }

  TestOptionalTypeExtensionFilterByInteger.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = value;
    json[r'operator'] = operator_ != null ? operator_.toJson() : null;
    return json;
  }

  static List<TestOptionalTypeExtensionFilterByInteger> listFromJson(List<dynamic> json) {
    return json == null ? <TestOptionalTypeExtensionFilterByInteger>[] : json.map((value) => TestOptionalTypeExtensionFilterByInteger.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionFilterByInteger && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionFilterByInteger copyWith({
    int value,
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum operator_,
  }) {
    TestOptionalTypeExtensionFilterByInteger copy = TestOptionalTypeExtensionFilterByInteger();
    value ??= this.value;
    operator_ ??= this.operator_;

    copy.value = value;
    copy.operator_ = operator_;

    return copy;
  }
}

enum TestOptionalTypeExtensionFilterByIntegerOperatorEnum {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}

extension TestOptionalTypeExtensionFilterByIntegerOperatorEnumExtension on TestOptionalTypeExtensionFilterByIntegerOperatorEnum {
  static Map<String, TestOptionalTypeExtensionFilterByIntegerOperatorEnum> fromMap = {
    'lessThan': TestOptionalTypeExtensionFilterByIntegerOperatorEnum.lessThan,
    'greaterThan': TestOptionalTypeExtensionFilterByIntegerOperatorEnum.greaterThan,
    'lessOrEqual': TestOptionalTypeExtensionFilterByIntegerOperatorEnum.lessOrEqual,
    'greaterOrEqual': TestOptionalTypeExtensionFilterByIntegerOperatorEnum.greaterOrEqual,
    'equal': TestOptionalTypeExtensionFilterByIntegerOperatorEnum.equal,
    'notEqual': TestOptionalTypeExtensionFilterByIntegerOperatorEnum.notEqual,
  };
  static Map<TestOptionalTypeExtensionFilterByIntegerOperatorEnum, String> toMap = {
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum.lessThan: 'lessThan',
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum.greaterThan: 'greaterThan',
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum.lessOrEqual: 'lessOrEqual',
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum.greaterOrEqual: 'greaterOrEqual',
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum.equal: 'equal',
    TestOptionalTypeExtensionFilterByIntegerOperatorEnum.notEqual: 'notEqual',
  };

  String toJson() => toMap[this];
  static TestOptionalTypeExtensionFilterByIntegerOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];

  static List<TestOptionalTypeExtensionFilterByIntegerOperatorEnum> listFromJson(List<dynamic> json) =>
      json == null ? <TestOptionalTypeExtensionFilterByIntegerOperatorEnum>[] : json.map((value) => fromJson(value)).toList();

  static TestOptionalTypeExtensionFilterByIntegerOperatorEnum copyWith(TestOptionalTypeExtensionFilterByIntegerOperatorEnum instance) => instance;
}

/// Enums

/// RangeInputs
class TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts extends RestSerializable {
  dynamic owner;

  TestOptionalTypeExtensionQueryCustomizerBankAccount queryCustomizer;
  TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOptionalTypeExtensionQueryCustomizerBankAccount.fromJson(json[r'queryCustomizer']);
  }

  TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts>[]
        : json.map((value) => TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts copyWith({
    dynamic owner,
    TestOptionalTypeExtensionQueryCustomizerBankAccount queryCustomizer,
  }) {
    TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts copy = TestOptionalTypeExtensionnullGetRangeInputBankBankAccounts();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOptionalTypeExtensionnullGetRangeInputBankAccountBank extends RestSerializable {
  dynamic owner;

  TestOptionalTypeExtensionQueryCustomizerBank queryCustomizer;
  TestOptionalTypeExtensionnullGetRangeInputBankAccountBank();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionnullGetRangeInputBankAccountBank[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOptionalTypeExtensionQueryCustomizerBank.fromJson(json[r'queryCustomizer']);
  }

  TestOptionalTypeExtensionnullGetRangeInputBankAccountBank.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionnullGetRangeInputBankAccountBank> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionnullGetRangeInputBankAccountBank>[]
        : json.map((value) => TestOptionalTypeExtensionnullGetRangeInputBankAccountBank.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionnullGetRangeInputBankAccountBank && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionnullGetRangeInputBankAccountBank copyWith({
    dynamic owner,
    TestOptionalTypeExtensionQueryCustomizerBank queryCustomizer,
  }) {
    TestOptionalTypeExtensionnullGetRangeInputBankAccountBank copy = TestOptionalTypeExtensionnullGetRangeInputBankAccountBank();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank extends RestSerializable {
  dynamic owner;

  TestOptionalTypeExtensionQueryCustomizerBankInfo queryCustomizer;
  TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOptionalTypeExtensionQueryCustomizerBankInfo.fromJson(json[r'queryCustomizer']);
  }

  TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank>[]
        : json.map((value) => TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank copyWith({
    dynamic owner,
    TestOptionalTypeExtensionQueryCustomizerBankInfo queryCustomizer,
  }) {
    TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank copy = TestOptionalTypeExtensionnullGetRangeInputBankAccountInfoBank();
    owner ??= this.owner;
    queryCustomizer ??= this.queryCustomizer;

    copy.owner = owner?.copyWith();
    copy.queryCustomizer = queryCustomizer?.copyWith();

    return copy;
  }
}

class TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts extends RestSerializable {
  dynamic owner;

  TestOptionalTypeExtensionQueryCustomizerBankAccountInfo queryCustomizer;
  TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts();

  @override
  String toString() {
    return 'TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts[owner=$owner,queryCustomizer=$queryCustomizer]';
  }

  @override
  fromJson(dynamic json) {
    if (json == null) return;

    owner = json[r'owner'];
    queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestOptionalTypeExtensionQueryCustomizerBankAccountInfo.fromJson(json[r'queryCustomizer']);
  }

  TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts.fromJson(dynamic json) {
    fromJson(json);
  }

  @override
  dynamic toJson() {
    final json = <String, dynamic>{};
    json[r'owner'] = owner != null ? owner.toJson() : null;
    json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;

    return json;
  }

  static List<TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts> listFromJson(List<dynamic> json) {
    return json == null
        ? <TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts>[]
        : json.map((value) => TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts.fromJson(value)).toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts && runtimeType == other.runtimeType) {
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

  TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts copyWith({
    dynamic owner,
    TestOptionalTypeExtensionQueryCustomizerBankAccountInfo queryCustomizer,
  }) {
    TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts copy = TestOptionalTypeExtensionnullGetRangeInputBankInfoBankAccounts();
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

class TestOptionalTypeIdentifier {}
