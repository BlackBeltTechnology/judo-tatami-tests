part of employee.rest;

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

    JudoMetaData copyWith({ List<JudoMetaDataSecurity> security }) {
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
        class TestUpdateActionExtensionQueryCustomizerContractForAction extends RestSerializable {
            String mask;
            TestUpdateActionExtensionSeekContractForAction seek;
                List<TestUpdateActionExtensionOrderingTypeContractForAction> orderBy = [];
                    List<TestUpdateActionExtensionFilterByString> topic = [];
        
            TestUpdateActionExtensionQueryCustomizerContractForAction();
        
            @override
            String toString() {
            return 'TestUpdateActionExtensionQueryCustomizerContractForAction[mask=$mask,seek=$seek,orderBy=$orderBy,topic=$topic]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
                seek = (json[r'_seek'] == null) ? null : TestUpdateActionExtensionSeekContractForAction.fromJson(json[r'_seek']);
                    orderBy = (json[r'_orderBy'] == null) ? null : TestUpdateActionExtensionOrderingTypeContractForAction.listFromJson(json[r'_orderBy']);
                        topic = json[r'topic'] == null ? null : TestUpdateActionExtensionFilterByString.listFromJson(json[r'topic']);
            }
        
            TestUpdateActionExtensionQueryCustomizerContractForAction.fromJson(dynamic json) {
                fromJson(json);
            }
        
            @override
            dynamic toJson() {
                final json = <String, dynamic>{};
        
                json[r'_mask'] = mask;
                json[r'_seek'] = seek != null ? seek.toJson() : null;
                    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
                        json[r'topic'] = topic != null ? topic.map((v) => v.toJson()).toList() : null;
        
                return json;
            }
        
            static List<TestUpdateActionExtensionQueryCustomizerContractForAction> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestUpdateActionExtensionQueryCustomizerContractForAction>[]
                    : json.map((value) => TestUpdateActionExtensionQueryCustomizerContractForAction.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestUpdateActionExtensionQueryCustomizerContractForAction && runtimeType == other.runtimeType) {
                    return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask
                        && seek == other.seek
                                && const ListEquality().equals(topic, other.topic)
                        ;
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
                        if (topic != null) {
                            hashCode = hashCode * 31 + const ListEquality().hash(topic);
                        }
        
                return hashCode;
            }
        
            TestUpdateActionExtensionQueryCustomizerContractForAction copyWith({
                String mask,
                TestUpdateActionExtensionSeekContractForAction seek,
                    List<TestUpdateActionExtensionOrderingTypeContractForAction> orderBy,
                        List<TestUpdateActionExtensionFilterByString> topic,
            }) {
                TestUpdateActionExtensionQueryCustomizerContractForAction copy = TestUpdateActionExtensionQueryCustomizerContractForAction();
                seek ??= this.seek;
                    orderBy ??= this.orderBy;
                mask ??= this.mask;
                        topic ??= this.topic;
        
                copy.mask = mask;
                copy.seek = seek?.copyWith();
                    copy.orderBy = (orderBy == null)
                        ? null
                        : ((data) {
                            return (data as List<TestUpdateActionExtensionOrderingTypeContractForAction>).map((data) => data.copyWith()).toList();
                        }(orderBy));
                        copy.topic = (topic == null)
                            ? null
                            : ((data) {
                                return (data as List<TestUpdateActionExtensionFilterByString>).map((data) => data.copyWith()).toList();
                            }(topic));
        
                return copy;
            }
        }

        class TestUpdateActionExtensionSeekContractForAction extends RestSerializable {
            dynamic lastItem;
            int limit;
            bool reverse;
        
            TestUpdateActionExtensionSeekContractForAction();
        
            @override
            String toString() {
                return 'TestUpdateActionExtensionSeekContractForAction[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                lastItem = json[r'lastItem'];
                limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
                reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
            }
        
            TestUpdateActionExtensionSeekContractForAction.fromJson(dynamic json) {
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
        
            static List<TestUpdateActionExtensionSeekContractForAction> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestUpdateActionExtensionSeekContractForAction>[]
                    : json.map((value) => TestUpdateActionExtensionSeekContractForAction.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestUpdateActionExtensionSeekContractForAction && runtimeType == other.runtimeType) {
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
        
            TestUpdateActionExtensionSeekContractForAction copyWith({
                dynamic lastItem,
                int limit,
                bool reverse,
            }) {
                TestUpdateActionExtensionSeekContractForAction copy = TestUpdateActionExtensionSeekContractForAction();
                lastItem ??= this.lastItem;
                limit ??= this.limit;
                reverse ??= this.reverse;
        
                copy.lastItem = lastItem;
                copy.limit = limit;
                copy.reverse = reverse;
        
                return copy;
            }
        }

            class TestUpdateActionExtensionOrderingTypeContractForAction extends RestSerializable {
                TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum attribute;
                bool descending;
            
                TestUpdateActionExtensionOrderingTypeContractForAction();
            
                @override
                String toString() {
                    return 'TestUpdateActionExtensionOrderingTypeContractForAction[attribute=$attribute, descending=$descending, ]';
                }
            
                @override
                fromJson(dynamic json) {
                    if (json == null) return;
            
                    attribute = (json[r'attribute'] == null) ? null : TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnumExtension.fromJson(json[r'attribute']);
                    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
                }
            
                TestUpdateActionExtensionOrderingTypeContractForAction.fromJson(dynamic json) {
                    fromJson(json);
                }
            
                @override
                dynamic toJson() {
                    final json = <String, dynamic>{};
                    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
                    json[r'descending'] = descending;
                    return json;
                }
            
                static List<TestUpdateActionExtensionOrderingTypeContractForAction> listFromJson(List<dynamic> json) {
                    return json == null
                        ? <TestUpdateActionExtensionOrderingTypeContractForAction>[]
                        : json.map((value) => TestUpdateActionExtensionOrderingTypeContractForAction.fromJson(value)).toList();
                }
            
                @override
                bool operator ==(Object other) {
                    if (identical(this, other)) {
                        return true;
                    }
            
                    if (other is TestUpdateActionExtensionOrderingTypeContractForAction && runtimeType == other.runtimeType) {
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
            
                TestUpdateActionExtensionOrderingTypeContractForAction copyWith({
                    TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum attribute,
                    bool descending,
                }) {
                    TestUpdateActionExtensionOrderingTypeContractForAction copy = TestUpdateActionExtensionOrderingTypeContractForAction();
                    attribute ??= this.attribute;
                    descending ??= this.descending;
            
                    copy.attribute = attribute;
                    copy.descending = descending;
            
                    return copy;
                }
            }
            
            enum TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum {topic,}
            
            extension TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnumExtension on TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum {
                static Map<String, TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum> fromMap = {
                        'topic': TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum.topic,
                };
                static Map<TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum, String> toMap = {
                        TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum.topic: 'topic',
                };
            
                String toJson() => toMap[this];
            
                static TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];
            
                static List<TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum> listFromJson(List<dynamic> json) => json == null ? <TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum>[] : json.map((value) => fromJson(value)).toList();
            
                static TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum copyWith(TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum instance) => instance;
            }
        class TestUpdateActionExtensionQueryCustomizerContractInfo extends RestSerializable {
            String mask;
            TestUpdateActionExtensionSeekContractInfo seek;
                List<TestUpdateActionExtensionOrderingTypeContractInfo> orderBy = [];
                    List<TestUpdateActionExtensionFilterByString> topic = [];
        
            TestUpdateActionExtensionQueryCustomizerContractInfo();
        
            @override
            String toString() {
            return 'TestUpdateActionExtensionQueryCustomizerContractInfo[mask=$mask,seek=$seek,orderBy=$orderBy,topic=$topic]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
                seek = (json[r'_seek'] == null) ? null : TestUpdateActionExtensionSeekContractInfo.fromJson(json[r'_seek']);
                    orderBy = (json[r'_orderBy'] == null) ? null : TestUpdateActionExtensionOrderingTypeContractInfo.listFromJson(json[r'_orderBy']);
                        topic = json[r'topic'] == null ? null : TestUpdateActionExtensionFilterByString.listFromJson(json[r'topic']);
            }
        
            TestUpdateActionExtensionQueryCustomizerContractInfo.fromJson(dynamic json) {
                fromJson(json);
            }
        
            @override
            dynamic toJson() {
                final json = <String, dynamic>{};
        
                json[r'_mask'] = mask;
                json[r'_seek'] = seek != null ? seek.toJson() : null;
                    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
                        json[r'topic'] = topic != null ? topic.map((v) => v.toJson()).toList() : null;
        
                return json;
            }
        
            static List<TestUpdateActionExtensionQueryCustomizerContractInfo> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestUpdateActionExtensionQueryCustomizerContractInfo>[]
                    : json.map((value) => TestUpdateActionExtensionQueryCustomizerContractInfo.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestUpdateActionExtensionQueryCustomizerContractInfo && runtimeType == other.runtimeType) {
                    return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask
                        && seek == other.seek
                                && const ListEquality().equals(topic, other.topic)
                        ;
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
                        if (topic != null) {
                            hashCode = hashCode * 31 + const ListEquality().hash(topic);
                        }
        
                return hashCode;
            }
        
            TestUpdateActionExtensionQueryCustomizerContractInfo copyWith({
                String mask,
                TestUpdateActionExtensionSeekContractInfo seek,
                    List<TestUpdateActionExtensionOrderingTypeContractInfo> orderBy,
                        List<TestUpdateActionExtensionFilterByString> topic,
            }) {
                TestUpdateActionExtensionQueryCustomizerContractInfo copy = TestUpdateActionExtensionQueryCustomizerContractInfo();
                seek ??= this.seek;
                    orderBy ??= this.orderBy;
                mask ??= this.mask;
                        topic ??= this.topic;
        
                copy.mask = mask;
                copy.seek = seek?.copyWith();
                    copy.orderBy = (orderBy == null)
                        ? null
                        : ((data) {
                            return (data as List<TestUpdateActionExtensionOrderingTypeContractInfo>).map((data) => data.copyWith()).toList();
                        }(orderBy));
                        copy.topic = (topic == null)
                            ? null
                            : ((data) {
                                return (data as List<TestUpdateActionExtensionFilterByString>).map((data) => data.copyWith()).toList();
                            }(topic));
        
                return copy;
            }
        }

        class TestUpdateActionExtensionSeekContractInfo extends RestSerializable {
            dynamic lastItem;
            int limit;
            bool reverse;
        
            TestUpdateActionExtensionSeekContractInfo();
        
            @override
            String toString() {
                return 'TestUpdateActionExtensionSeekContractInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                lastItem = json[r'lastItem'];
                limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
                reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
            }
        
            TestUpdateActionExtensionSeekContractInfo.fromJson(dynamic json) {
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
        
            static List<TestUpdateActionExtensionSeekContractInfo> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestUpdateActionExtensionSeekContractInfo>[]
                    : json.map((value) => TestUpdateActionExtensionSeekContractInfo.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestUpdateActionExtensionSeekContractInfo && runtimeType == other.runtimeType) {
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
        
            TestUpdateActionExtensionSeekContractInfo copyWith({
                dynamic lastItem,
                int limit,
                bool reverse,
            }) {
                TestUpdateActionExtensionSeekContractInfo copy = TestUpdateActionExtensionSeekContractInfo();
                lastItem ??= this.lastItem;
                limit ??= this.limit;
                reverse ??= this.reverse;
        
                copy.lastItem = lastItem;
                copy.limit = limit;
                copy.reverse = reverse;
        
                return copy;
            }
        }

            class TestUpdateActionExtensionOrderingTypeContractInfo extends RestSerializable {
                TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum attribute;
                bool descending;
            
                TestUpdateActionExtensionOrderingTypeContractInfo();
            
                @override
                String toString() {
                    return 'TestUpdateActionExtensionOrderingTypeContractInfo[attribute=$attribute, descending=$descending, ]';
                }
            
                @override
                fromJson(dynamic json) {
                    if (json == null) return;
            
                    attribute = (json[r'attribute'] == null) ? null : TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnumExtension.fromJson(json[r'attribute']);
                    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
                }
            
                TestUpdateActionExtensionOrderingTypeContractInfo.fromJson(dynamic json) {
                    fromJson(json);
                }
            
                @override
                dynamic toJson() {
                    final json = <String, dynamic>{};
                    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
                    json[r'descending'] = descending;
                    return json;
                }
            
                static List<TestUpdateActionExtensionOrderingTypeContractInfo> listFromJson(List<dynamic> json) {
                    return json == null
                        ? <TestUpdateActionExtensionOrderingTypeContractInfo>[]
                        : json.map((value) => TestUpdateActionExtensionOrderingTypeContractInfo.fromJson(value)).toList();
                }
            
                @override
                bool operator ==(Object other) {
                    if (identical(this, other)) {
                        return true;
                    }
            
                    if (other is TestUpdateActionExtensionOrderingTypeContractInfo && runtimeType == other.runtimeType) {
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
            
                TestUpdateActionExtensionOrderingTypeContractInfo copyWith({
                    TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum attribute,
                    bool descending,
                }) {
                    TestUpdateActionExtensionOrderingTypeContractInfo copy = TestUpdateActionExtensionOrderingTypeContractInfo();
                    attribute ??= this.attribute;
                    descending ??= this.descending;
            
                    copy.attribute = attribute;
                    copy.descending = descending;
            
                    return copy;
                }
            }
            
            enum TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum {topic,}
            
            extension TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnumExtension on TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum {
                static Map<String, TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum> fromMap = {
                        'topic': TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum.topic,
                };
                static Map<TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum, String> toMap = {
                        TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum.topic: 'topic',
                };
            
                String toJson() => toMap[this];
            
                static TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];
            
                static List<TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum> listFromJson(List<dynamic> json) => json == null ? <TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();
            
                static TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum copyWith(TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum instance) => instance;
            }
        class TestUpdateActionExtensionQueryCustomizerPartnerInfo extends RestSerializable {
            String mask;
            TestUpdateActionExtensionSeekPartnerInfo seek;
                List<TestUpdateActionExtensionOrderingTypePartnerInfo> orderBy = [];
                    List<TestUpdateActionExtensionFilterByString> name = [];
        
            TestUpdateActionExtensionQueryCustomizerPartnerInfo();
        
            @override
            String toString() {
            return 'TestUpdateActionExtensionQueryCustomizerPartnerInfo[mask=$mask,seek=$seek,orderBy=$orderBy,name=$name]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
                seek = (json[r'_seek'] == null) ? null : TestUpdateActionExtensionSeekPartnerInfo.fromJson(json[r'_seek']);
                    orderBy = (json[r'_orderBy'] == null) ? null : TestUpdateActionExtensionOrderingTypePartnerInfo.listFromJson(json[r'_orderBy']);
                        name = json[r'name'] == null ? null : TestUpdateActionExtensionFilterByString.listFromJson(json[r'name']);
            }
        
            TestUpdateActionExtensionQueryCustomizerPartnerInfo.fromJson(dynamic json) {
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
        
            static List<TestUpdateActionExtensionQueryCustomizerPartnerInfo> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestUpdateActionExtensionQueryCustomizerPartnerInfo>[]
                    : json.map((value) => TestUpdateActionExtensionQueryCustomizerPartnerInfo.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestUpdateActionExtensionQueryCustomizerPartnerInfo && runtimeType == other.runtimeType) {
                    return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask
                        && seek == other.seek
                                && const ListEquality().equals(name, other.name)
                        ;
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
        
            TestUpdateActionExtensionQueryCustomizerPartnerInfo copyWith({
                String mask,
                TestUpdateActionExtensionSeekPartnerInfo seek,
                    List<TestUpdateActionExtensionOrderingTypePartnerInfo> orderBy,
                        List<TestUpdateActionExtensionFilterByString> name,
            }) {
                TestUpdateActionExtensionQueryCustomizerPartnerInfo copy = TestUpdateActionExtensionQueryCustomizerPartnerInfo();
                seek ??= this.seek;
                    orderBy ??= this.orderBy;
                mask ??= this.mask;
                        name ??= this.name;
        
                copy.mask = mask;
                copy.seek = seek?.copyWith();
                    copy.orderBy = (orderBy == null)
                        ? null
                        : ((data) {
                            return (data as List<TestUpdateActionExtensionOrderingTypePartnerInfo>).map((data) => data.copyWith()).toList();
                        }(orderBy));
                        copy.name = (name == null)
                            ? null
                            : ((data) {
                                return (data as List<TestUpdateActionExtensionFilterByString>).map((data) => data.copyWith()).toList();
                            }(name));
        
                return copy;
            }
        }

        class TestUpdateActionExtensionSeekPartnerInfo extends RestSerializable {
            dynamic lastItem;
            int limit;
            bool reverse;
        
            TestUpdateActionExtensionSeekPartnerInfo();
        
            @override
            String toString() {
                return 'TestUpdateActionExtensionSeekPartnerInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                lastItem = json[r'lastItem'];
                limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
                reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
            }
        
            TestUpdateActionExtensionSeekPartnerInfo.fromJson(dynamic json) {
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
        
            static List<TestUpdateActionExtensionSeekPartnerInfo> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestUpdateActionExtensionSeekPartnerInfo>[]
                    : json.map((value) => TestUpdateActionExtensionSeekPartnerInfo.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestUpdateActionExtensionSeekPartnerInfo && runtimeType == other.runtimeType) {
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
        
            TestUpdateActionExtensionSeekPartnerInfo copyWith({
                dynamic lastItem,
                int limit,
                bool reverse,
            }) {
                TestUpdateActionExtensionSeekPartnerInfo copy = TestUpdateActionExtensionSeekPartnerInfo();
                lastItem ??= this.lastItem;
                limit ??= this.limit;
                reverse ??= this.reverse;
        
                copy.lastItem = lastItem;
                copy.limit = limit;
                copy.reverse = reverse;
        
                return copy;
            }
        }

            class TestUpdateActionExtensionOrderingTypePartnerInfo extends RestSerializable {
                TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum attribute;
                bool descending;
            
                TestUpdateActionExtensionOrderingTypePartnerInfo();
            
                @override
                String toString() {
                    return 'TestUpdateActionExtensionOrderingTypePartnerInfo[attribute=$attribute, descending=$descending, ]';
                }
            
                @override
                fromJson(dynamic json) {
                    if (json == null) return;
            
                    attribute = (json[r'attribute'] == null) ? null : TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnumExtension.fromJson(json[r'attribute']);
                    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
                }
            
                TestUpdateActionExtensionOrderingTypePartnerInfo.fromJson(dynamic json) {
                    fromJson(json);
                }
            
                @override
                dynamic toJson() {
                    final json = <String, dynamic>{};
                    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
                    json[r'descending'] = descending;
                    return json;
                }
            
                static List<TestUpdateActionExtensionOrderingTypePartnerInfo> listFromJson(List<dynamic> json) {
                    return json == null
                        ? <TestUpdateActionExtensionOrderingTypePartnerInfo>[]
                        : json.map((value) => TestUpdateActionExtensionOrderingTypePartnerInfo.fromJson(value)).toList();
                }
            
                @override
                bool operator ==(Object other) {
                    if (identical(this, other)) {
                        return true;
                    }
            
                    if (other is TestUpdateActionExtensionOrderingTypePartnerInfo && runtimeType == other.runtimeType) {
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
            
                TestUpdateActionExtensionOrderingTypePartnerInfo copyWith({
                    TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum attribute,
                    bool descending,
                }) {
                    TestUpdateActionExtensionOrderingTypePartnerInfo copy = TestUpdateActionExtensionOrderingTypePartnerInfo();
                    attribute ??= this.attribute;
                    descending ??= this.descending;
            
                    copy.attribute = attribute;
                    copy.descending = descending;
            
                    return copy;
                }
            }
            
            enum TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum {name,}
            
            extension TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnumExtension on TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum {
                static Map<String, TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum> fromMap = {
                        'name': TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum.name,
                };
                static Map<TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum, String> toMap = {
                        TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum.name: 'name',
                };
            
                String toJson() => toMap[this];
            
                static TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];
            
                static List<TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum> listFromJson(List<dynamic> json) => json == null ? <TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();
            
                static TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum copyWith(TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum instance) => instance;
            }

/// Filters
    class TestUpdateActionExtensionFilterByString extends RestSerializable {
        String value;
    
        TestUpdateActionExtensionFilterByStringOperatorEnum operator_;
        TestUpdateActionExtensionFilterByString();
    
        @override
        String toString() {
            return 'TestUpdateActionExtensionFilterByString[value=$value, operator_=$operator_, ]';
        }
    
        @override
        fromJson(dynamic json) {
            if (json == null) return;
    
            value = (json[r'value'] == null) ? null :
                (json[r'value'] as String)
            ;
            operator_ = (json[r'operator'] == null) ? null : TestUpdateActionExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
        }
    
        TestUpdateActionExtensionFilterByString.fromJson(dynamic json) {
            fromJson(json);
        }
    
        @override
        dynamic toJson() {
            final json = <String, dynamic>{};
            json[r'value'] = value;
            json[r'operator'] = operator_ != null ? operator_.toJson() : null;
            return json;
        }
    
        static List<TestUpdateActionExtensionFilterByString> listFromJson(List<dynamic> json) {
            return json == null ? <TestUpdateActionExtensionFilterByString>[] : json.map((value) => TestUpdateActionExtensionFilterByString.fromJson(value)).toList();
        }
    
        @override
        bool operator ==(Object other) {
            if (identical(this, other)) {
                return true;
            }
    
            if (other is TestUpdateActionExtensionFilterByString && runtimeType == other.runtimeType) {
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
    
        TestUpdateActionExtensionFilterByString copyWith({
            String value,
            TestUpdateActionExtensionFilterByStringOperatorEnum operator_,
        }) {
            TestUpdateActionExtensionFilterByString copy = TestUpdateActionExtensionFilterByString();
            value ??= this.value;
            operator_ ??= this.operator_;
    
            copy.value = value;
            copy.operator_ = operator_;
    
            return copy;
        }
    }
    
    
    enum TestUpdateActionExtensionFilterByStringOperatorEnum {lessThan,greaterThan,lessOrEqual,greaterOrEqual,equal,notEqual,matches,like,}
    
    extension TestUpdateActionExtensionFilterByStringOperatorEnumExtension on TestUpdateActionExtensionFilterByStringOperatorEnum {
        static Map<String, TestUpdateActionExtensionFilterByStringOperatorEnum> fromMap = {
                'lessThan': TestUpdateActionExtensionFilterByStringOperatorEnum.lessThan,
                'greaterThan': TestUpdateActionExtensionFilterByStringOperatorEnum.greaterThan,
                'lessOrEqual': TestUpdateActionExtensionFilterByStringOperatorEnum.lessOrEqual,
                'greaterOrEqual': TestUpdateActionExtensionFilterByStringOperatorEnum.greaterOrEqual,
                'equal': TestUpdateActionExtensionFilterByStringOperatorEnum.equal,
                'notEqual': TestUpdateActionExtensionFilterByStringOperatorEnum.notEqual,
                'matches': TestUpdateActionExtensionFilterByStringOperatorEnum.matches,
                'like': TestUpdateActionExtensionFilterByStringOperatorEnum.like,
        };
        static Map<TestUpdateActionExtensionFilterByStringOperatorEnum, String> toMap = {
                TestUpdateActionExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
                TestUpdateActionExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
                TestUpdateActionExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
                TestUpdateActionExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
                TestUpdateActionExtensionFilterByStringOperatorEnum.equal: 'equal',
                TestUpdateActionExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
                TestUpdateActionExtensionFilterByStringOperatorEnum.matches: 'matches',
                TestUpdateActionExtensionFilterByStringOperatorEnum.like: 'like',
        };
    
        String toJson() => toMap[this];
        static TestUpdateActionExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];
    
        static List<TestUpdateActionExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
            json == null ? <TestUpdateActionExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();
    
        static TestUpdateActionExtensionFilterByStringOperatorEnum copyWith(TestUpdateActionExtensionFilterByStringOperatorEnum instance) => instance;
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
class TestUpdateActionIdentifier {}
