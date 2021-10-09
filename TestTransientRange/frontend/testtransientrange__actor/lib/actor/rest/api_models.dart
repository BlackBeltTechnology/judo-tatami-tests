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
        class TestTransientRangeExtensionQueryCustomizerFruitInfo extends RestSerializable {
            String mask;
            TestTransientRangeExtensionSeekFruitInfo seek;
                List<TestTransientRangeExtensionOrderingTypeFruitInfo> orderBy = [];
                    List<TestTransientRangeExtensionFilterByInteger> quantity = [];
                    List<TestTransientRangeExtensionFilterByString> type = [];
        
            TestTransientRangeExtensionQueryCustomizerFruitInfo();
        
            @override
            String toString() {
            return 'TestTransientRangeExtensionQueryCustomizerFruitInfo[mask=$mask,seek=$seek,orderBy=$orderBy,quantity=$quantity,type=$type]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
                seek = (json[r'_seek'] == null) ? null : TestTransientRangeExtensionSeekFruitInfo.fromJson(json[r'_seek']);
                    orderBy = (json[r'_orderBy'] == null) ? null : TestTransientRangeExtensionOrderingTypeFruitInfo.listFromJson(json[r'_orderBy']);
                        quantity = json[r'quantity'] == null ? null : TestTransientRangeExtensionFilterByInteger.listFromJson(json[r'quantity']);
                        type = json[r'type'] == null ? null : TestTransientRangeExtensionFilterByString.listFromJson(json[r'type']);
            }
        
            TestTransientRangeExtensionQueryCustomizerFruitInfo.fromJson(dynamic json) {
                fromJson(json);
            }
        
            @override
            dynamic toJson() {
                final json = <String, dynamic>{};
        
                json[r'_mask'] = mask;
                json[r'_seek'] = seek != null ? seek.toJson() : null;
                    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
                        json[r'quantity'] = quantity != null ? quantity.map((v) => v.toJson()).toList() : null;
                        json[r'type'] = type != null ? type.map((v) => v.toJson()).toList() : null;
        
                return json;
            }
        
            static List<TestTransientRangeExtensionQueryCustomizerFruitInfo> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestTransientRangeExtensionQueryCustomizerFruitInfo>[]
                    : json.map((value) => TestTransientRangeExtensionQueryCustomizerFruitInfo.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestTransientRangeExtensionQueryCustomizerFruitInfo && runtimeType == other.runtimeType) {
                    return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask
                        && seek == other.seek
                                && const ListEquality().equals(quantity, other.quantity)
                                                        && const ListEquality().equals(type, other.type)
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
                        if (quantity != null) {
                            hashCode = hashCode * 31 + const ListEquality().hash(quantity);
                        }
                        if (type != null) {
                            hashCode = hashCode * 31 + const ListEquality().hash(type);
                        }
        
                return hashCode;
            }
        
            TestTransientRangeExtensionQueryCustomizerFruitInfo copyWith({
                String mask,
                TestTransientRangeExtensionSeekFruitInfo seek,
                    List<TestTransientRangeExtensionOrderingTypeFruitInfo> orderBy,
                        List<TestTransientRangeExtensionFilterByInteger> quantity,
                        List<TestTransientRangeExtensionFilterByString> type,
            }) {
                TestTransientRangeExtensionQueryCustomizerFruitInfo copy = TestTransientRangeExtensionQueryCustomizerFruitInfo();
                seek ??= this.seek;
                    orderBy ??= this.orderBy;
                mask ??= this.mask;
                        quantity ??= this.quantity;
                        type ??= this.type;
        
                copy.mask = mask;
                copy.seek = seek?.copyWith();
                    copy.orderBy = (orderBy == null)
                        ? null
                        : ((data) {
                            return (data as List<TestTransientRangeExtensionOrderingTypeFruitInfo>).map((data) => data.copyWith()).toList();
                        }(orderBy));
                        copy.quantity = (quantity == null)
                            ? null
                            : ((data) {
                                return (data as List<TestTransientRangeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
                            }(quantity));
                        copy.type = (type == null)
                            ? null
                            : ((data) {
                                return (data as List<TestTransientRangeExtensionFilterByString>).map((data) => data.copyWith()).toList();
                            }(type));
        
                return copy;
            }
        }

        class TestTransientRangeExtensionSeekFruitInfo extends RestSerializable {
            dynamic lastItem;
            int limit;
            bool reverse;
        
            TestTransientRangeExtensionSeekFruitInfo();
        
            @override
            String toString() {
                return 'TestTransientRangeExtensionSeekFruitInfo[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                lastItem = json[r'lastItem'];
                limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
                reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
            }
        
            TestTransientRangeExtensionSeekFruitInfo.fromJson(dynamic json) {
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
        
            static List<TestTransientRangeExtensionSeekFruitInfo> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestTransientRangeExtensionSeekFruitInfo>[]
                    : json.map((value) => TestTransientRangeExtensionSeekFruitInfo.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestTransientRangeExtensionSeekFruitInfo && runtimeType == other.runtimeType) {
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
        
            TestTransientRangeExtensionSeekFruitInfo copyWith({
                dynamic lastItem,
                int limit,
                bool reverse,
            }) {
                TestTransientRangeExtensionSeekFruitInfo copy = TestTransientRangeExtensionSeekFruitInfo();
                lastItem ??= this.lastItem;
                limit ??= this.limit;
                reverse ??= this.reverse;
        
                copy.lastItem = lastItem;
                copy.limit = limit;
                copy.reverse = reverse;
        
                return copy;
            }
        }

            class TestTransientRangeExtensionOrderingTypeFruitInfo extends RestSerializable {
                TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum attribute;
                bool descending;
            
                TestTransientRangeExtensionOrderingTypeFruitInfo();
            
                @override
                String toString() {
                    return 'TestTransientRangeExtensionOrderingTypeFruitInfo[attribute=$attribute, descending=$descending, ]';
                }
            
                @override
                fromJson(dynamic json) {
                    if (json == null) return;
            
                    attribute = (json[r'attribute'] == null) ? null : TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnumExtension.fromJson(json[r'attribute']);
                    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
                }
            
                TestTransientRangeExtensionOrderingTypeFruitInfo.fromJson(dynamic json) {
                    fromJson(json);
                }
            
                @override
                dynamic toJson() {
                    final json = <String, dynamic>{};
                    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
                    json[r'descending'] = descending;
                    return json;
                }
            
                static List<TestTransientRangeExtensionOrderingTypeFruitInfo> listFromJson(List<dynamic> json) {
                    return json == null
                        ? <TestTransientRangeExtensionOrderingTypeFruitInfo>[]
                        : json.map((value) => TestTransientRangeExtensionOrderingTypeFruitInfo.fromJson(value)).toList();
                }
            
                @override
                bool operator ==(Object other) {
                    if (identical(this, other)) {
                        return true;
                    }
            
                    if (other is TestTransientRangeExtensionOrderingTypeFruitInfo && runtimeType == other.runtimeType) {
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
            
                TestTransientRangeExtensionOrderingTypeFruitInfo copyWith({
                    TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum attribute,
                    bool descending,
                }) {
                    TestTransientRangeExtensionOrderingTypeFruitInfo copy = TestTransientRangeExtensionOrderingTypeFruitInfo();
                    attribute ??= this.attribute;
                    descending ??= this.descending;
            
                    copy.attribute = attribute;
                    copy.descending = descending;
            
                    return copy;
                }
            }
            
            enum TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum {quantity,type,}
            
            extension TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnumExtension on TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum {
                static Map<String, TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum> fromMap = {
                        'quantity': TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum.quantity,
                        'type': TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum.type,
                };
                static Map<TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum, String> toMap = {
                        TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum.quantity: 'quantity',
                        TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum.type: 'type',
                };
            
                String toJson() => toMap[this];
            
                static TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];
            
                static List<TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum> listFromJson(List<dynamic> json) => json == null ? <TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum>[] : json.map((value) => fromJson(value)).toList();
            
                static TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum copyWith(TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum instance) => instance;
            }
        class TestTransientRangeExtensionQueryCustomizerWallShelf extends RestSerializable {
            String mask;
            TestTransientRangeExtensionSeekWallShelf seek;
        
            TestTransientRangeExtensionQueryCustomizerWallShelf();
        
            @override
            String toString() {
            return 'TestTransientRangeExtensionQueryCustomizerWallShelf[mask=$mask,seek=$seek,]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
                seek = (json[r'_seek'] == null) ? null : TestTransientRangeExtensionSeekWallShelf.fromJson(json[r'_seek']);
            }
        
            TestTransientRangeExtensionQueryCustomizerWallShelf.fromJson(dynamic json) {
                fromJson(json);
            }
        
            @override
            dynamic toJson() {
                final json = <String, dynamic>{};
        
                json[r'_mask'] = mask;
                json[r'_seek'] = seek != null ? seek.toJson() : null;
        
                return json;
            }
        
            static List<TestTransientRangeExtensionQueryCustomizerWallShelf> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestTransientRangeExtensionQueryCustomizerWallShelf>[]
                    : json.map((value) => TestTransientRangeExtensionQueryCustomizerWallShelf.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestTransientRangeExtensionQueryCustomizerWallShelf && runtimeType == other.runtimeType) {
                    return mask == other.mask
                        && seek == other.seek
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
                if (mask != null) {
                    hashCode = hashCode * 31 + mask.hashCode;
                }
        
                return hashCode;
            }
        
            TestTransientRangeExtensionQueryCustomizerWallShelf copyWith({
                String mask,
                TestTransientRangeExtensionSeekWallShelf seek,
            }) {
                TestTransientRangeExtensionQueryCustomizerWallShelf copy = TestTransientRangeExtensionQueryCustomizerWallShelf();
                seek ??= this.seek;
                mask ??= this.mask;
        
                copy.mask = mask;
                copy.seek = seek?.copyWith();
        
                return copy;
            }
        }

        class TestTransientRangeExtensionSeekWallShelf extends RestSerializable {
            dynamic lastItem;
            int limit;
            bool reverse;
        
            TestTransientRangeExtensionSeekWallShelf();
        
            @override
            String toString() {
                return 'TestTransientRangeExtensionSeekWallShelf[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                lastItem = json[r'lastItem'];
                limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
                reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
            }
        
            TestTransientRangeExtensionSeekWallShelf.fromJson(dynamic json) {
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
        
            static List<TestTransientRangeExtensionSeekWallShelf> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestTransientRangeExtensionSeekWallShelf>[]
                    : json.map((value) => TestTransientRangeExtensionSeekWallShelf.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestTransientRangeExtensionSeekWallShelf && runtimeType == other.runtimeType) {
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
        
            TestTransientRangeExtensionSeekWallShelf copyWith({
                dynamic lastItem,
                int limit,
                bool reverse,
            }) {
                TestTransientRangeExtensionSeekWallShelf copy = TestTransientRangeExtensionSeekWallShelf();
                lastItem ??= this.lastItem;
                limit ??= this.limit;
                reverse ??= this.reverse;
        
                copy.lastItem = lastItem;
                copy.limit = limit;
                copy.reverse = reverse;
        
                return copy;
            }
        }

        class TestTransientRangeExtensionQueryCustomizerWindow extends RestSerializable {
            String mask;
            TestTransientRangeExtensionSeekWindow seek;
                List<TestTransientRangeExtensionOrderingTypeWindow> orderBy = [];
                    List<TestTransientRangeExtensionFilterByString> city = [];
                    List<TestTransientRangeExtensionFilterByInteger> sum = [];
        
            TestTransientRangeExtensionQueryCustomizerWindow();
        
            @override
            String toString() {
            return 'TestTransientRangeExtensionQueryCustomizerWindow[mask=$mask,seek=$seek,orderBy=$orderBy,city=$city,sum=$sum]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                mask = (json[r'_mask'] == null) ? null : (json[r'_mask'] as String);
                seek = (json[r'_seek'] == null) ? null : TestTransientRangeExtensionSeekWindow.fromJson(json[r'_seek']);
                    orderBy = (json[r'_orderBy'] == null) ? null : TestTransientRangeExtensionOrderingTypeWindow.listFromJson(json[r'_orderBy']);
                        city = json[r'city'] == null ? null : TestTransientRangeExtensionFilterByString.listFromJson(json[r'city']);
                        sum = json[r'sum'] == null ? null : TestTransientRangeExtensionFilterByInteger.listFromJson(json[r'sum']);
            }
        
            TestTransientRangeExtensionQueryCustomizerWindow.fromJson(dynamic json) {
                fromJson(json);
            }
        
            @override
            dynamic toJson() {
                final json = <String, dynamic>{};
        
                json[r'_mask'] = mask;
                json[r'_seek'] = seek != null ? seek.toJson() : null;
                    json[r'_orderBy'] = orderBy != null ? orderBy.map((v) => v.toJson()).toList() : null;
                        json[r'city'] = city != null ? city.map((v) => v.toJson()).toList() : null;
                        json[r'sum'] = sum != null ? sum.map((v) => v.toJson()).toList() : null;
        
                return json;
            }
        
            static List<TestTransientRangeExtensionQueryCustomizerWindow> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestTransientRangeExtensionQueryCustomizerWindow>[]
                    : json.map((value) => TestTransientRangeExtensionQueryCustomizerWindow.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestTransientRangeExtensionQueryCustomizerWindow && runtimeType == other.runtimeType) {
                    return const ListEquality().equals(orderBy, other.orderBy) && mask == other.mask
                        && seek == other.seek
                                && const ListEquality().equals(city, other.city)
                                                        && const ListEquality().equals(sum, other.sum)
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
                        if (city != null) {
                            hashCode = hashCode * 31 + const ListEquality().hash(city);
                        }
                        if (sum != null) {
                            hashCode = hashCode * 31 + const ListEquality().hash(sum);
                        }
        
                return hashCode;
            }
        
            TestTransientRangeExtensionQueryCustomizerWindow copyWith({
                String mask,
                TestTransientRangeExtensionSeekWindow seek,
                    List<TestTransientRangeExtensionOrderingTypeWindow> orderBy,
                        List<TestTransientRangeExtensionFilterByString> city,
                        List<TestTransientRangeExtensionFilterByInteger> sum,
            }) {
                TestTransientRangeExtensionQueryCustomizerWindow copy = TestTransientRangeExtensionQueryCustomizerWindow();
                seek ??= this.seek;
                    orderBy ??= this.orderBy;
                mask ??= this.mask;
                        city ??= this.city;
                        sum ??= this.sum;
        
                copy.mask = mask;
                copy.seek = seek?.copyWith();
                    copy.orderBy = (orderBy == null)
                        ? null
                        : ((data) {
                            return (data as List<TestTransientRangeExtensionOrderingTypeWindow>).map((data) => data.copyWith()).toList();
                        }(orderBy));
                        copy.city = (city == null)
                            ? null
                            : ((data) {
                                return (data as List<TestTransientRangeExtensionFilterByString>).map((data) => data.copyWith()).toList();
                            }(city));
                        copy.sum = (sum == null)
                            ? null
                            : ((data) {
                                return (data as List<TestTransientRangeExtensionFilterByInteger>).map((data) => data.copyWith()).toList();
                            }(sum));
        
                return copy;
            }
        }

        class TestTransientRangeExtensionSeekWindow extends RestSerializable {
            dynamic lastItem;
            int limit;
            bool reverse;
        
            TestTransientRangeExtensionSeekWindow();
        
            @override
            String toString() {
                return 'TestTransientRangeExtensionSeekWindow[lastItem=$lastItem, limit=$limit, reverse=$reverse, ]';
            }
        
            @override
            fromJson(dynamic json) {
                if (json == null) return;
        
                lastItem = json[r'lastItem'];
                limit = (json[r'limit'] == null) ? null : (json[r'limit'] as int);
                reverse = (json[r'reverse'] == null) ? null : (json[r'reverse'] as bool);
            }
        
            TestTransientRangeExtensionSeekWindow.fromJson(dynamic json) {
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
        
            static List<TestTransientRangeExtensionSeekWindow> listFromJson(List<dynamic> json) {
                return json == null
                    ? <TestTransientRangeExtensionSeekWindow>[]
                    : json.map((value) => TestTransientRangeExtensionSeekWindow.fromJson(value)).toList();
            }
        
            @override
            bool operator ==(Object other) {
                if (identical(this, other)) {
                    return true;
                }
        
                if (other is TestTransientRangeExtensionSeekWindow && runtimeType == other.runtimeType) {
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
        
            TestTransientRangeExtensionSeekWindow copyWith({
                dynamic lastItem,
                int limit,
                bool reverse,
            }) {
                TestTransientRangeExtensionSeekWindow copy = TestTransientRangeExtensionSeekWindow();
                lastItem ??= this.lastItem;
                limit ??= this.limit;
                reverse ??= this.reverse;
        
                copy.lastItem = lastItem;
                copy.limit = limit;
                copy.reverse = reverse;
        
                return copy;
            }
        }

            class TestTransientRangeExtensionOrderingTypeWindow extends RestSerializable {
                TestTransientRangeExtensionOrderingTypeWindowAttributeEnum attribute;
                bool descending;
            
                TestTransientRangeExtensionOrderingTypeWindow();
            
                @override
                String toString() {
                    return 'TestTransientRangeExtensionOrderingTypeWindow[attribute=$attribute, descending=$descending, ]';
                }
            
                @override
                fromJson(dynamic json) {
                    if (json == null) return;
            
                    attribute = (json[r'attribute'] == null) ? null : TestTransientRangeExtensionOrderingTypeWindowAttributeEnumExtension.fromJson(json[r'attribute']);
                    descending = (json[r'descending'] == null) ? null : (json[r'descending'] as bool);
                }
            
                TestTransientRangeExtensionOrderingTypeWindow.fromJson(dynamic json) {
                    fromJson(json);
                }
            
                @override
                dynamic toJson() {
                    final json = <String, dynamic>{};
                    json[r'attribute'] = attribute != null ? attribute.toJson() : null;
                    json[r'descending'] = descending;
                    return json;
                }
            
                static List<TestTransientRangeExtensionOrderingTypeWindow> listFromJson(List<dynamic> json) {
                    return json == null
                        ? <TestTransientRangeExtensionOrderingTypeWindow>[]
                        : json.map((value) => TestTransientRangeExtensionOrderingTypeWindow.fromJson(value)).toList();
                }
            
                @override
                bool operator ==(Object other) {
                    if (identical(this, other)) {
                        return true;
                    }
            
                    if (other is TestTransientRangeExtensionOrderingTypeWindow && runtimeType == other.runtimeType) {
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
            
                TestTransientRangeExtensionOrderingTypeWindow copyWith({
                    TestTransientRangeExtensionOrderingTypeWindowAttributeEnum attribute,
                    bool descending,
                }) {
                    TestTransientRangeExtensionOrderingTypeWindow copy = TestTransientRangeExtensionOrderingTypeWindow();
                    attribute ??= this.attribute;
                    descending ??= this.descending;
            
                    copy.attribute = attribute;
                    copy.descending = descending;
            
                    return copy;
                }
            }
            
            enum TestTransientRangeExtensionOrderingTypeWindowAttributeEnum {city,sum,}
            
            extension TestTransientRangeExtensionOrderingTypeWindowAttributeEnumExtension on TestTransientRangeExtensionOrderingTypeWindowAttributeEnum {
                static Map<String, TestTransientRangeExtensionOrderingTypeWindowAttributeEnum> fromMap = {
                        'city': TestTransientRangeExtensionOrderingTypeWindowAttributeEnum.city,
                        'sum': TestTransientRangeExtensionOrderingTypeWindowAttributeEnum.sum,
                };
                static Map<TestTransientRangeExtensionOrderingTypeWindowAttributeEnum, String> toMap = {
                        TestTransientRangeExtensionOrderingTypeWindowAttributeEnum.city: 'city',
                        TestTransientRangeExtensionOrderingTypeWindowAttributeEnum.sum: 'sum',
                };
            
                String toJson() => toMap[this];
            
                static TestTransientRangeExtensionOrderingTypeWindowAttributeEnum fromJson(String key) => key == null ? null : fromMap[key];
            
                static List<TestTransientRangeExtensionOrderingTypeWindowAttributeEnum> listFromJson(List<dynamic> json) => json == null ? <TestTransientRangeExtensionOrderingTypeWindowAttributeEnum>[] : json.map((value) => fromJson(value)).toList();
            
                static TestTransientRangeExtensionOrderingTypeWindowAttributeEnum copyWith(TestTransientRangeExtensionOrderingTypeWindowAttributeEnum instance) => instance;
            }

/// Filters
    class TestTransientRangeExtensionFilterByInteger extends RestSerializable {
        int value;
    
        TestTransientRangeExtensionFilterByIntegerOperatorEnum operator_;
        TestTransientRangeExtensionFilterByInteger();
    
        @override
        String toString() {
            return 'TestTransientRangeExtensionFilterByInteger[value=$value, operator_=$operator_, ]';
        }
    
        @override
        fromJson(dynamic json) {
            if (json == null) return;
    
            value = (json[r'value'] == null) ? null :
                (json[r'value'] as int)
            ;
            operator_ = (json[r'operator'] == null) ? null : TestTransientRangeExtensionFilterByIntegerOperatorEnumExtension.fromJson(json[r'operator']);
        }
    
        TestTransientRangeExtensionFilterByInteger.fromJson(dynamic json) {
            fromJson(json);
        }
    
        @override
        dynamic toJson() {
            final json = <String, dynamic>{};
            json[r'value'] = value;
            json[r'operator'] = operator_ != null ? operator_.toJson() : null;
            return json;
        }
    
        static List<TestTransientRangeExtensionFilterByInteger> listFromJson(List<dynamic> json) {
            return json == null ? <TestTransientRangeExtensionFilterByInteger>[] : json.map((value) => TestTransientRangeExtensionFilterByInteger.fromJson(value)).toList();
        }
    
        @override
        bool operator ==(Object other) {
            if (identical(this, other)) {
                return true;
            }
    
            if (other is TestTransientRangeExtensionFilterByInteger && runtimeType == other.runtimeType) {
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
    
        TestTransientRangeExtensionFilterByInteger copyWith({
            int value,
            TestTransientRangeExtensionFilterByIntegerOperatorEnum operator_,
        }) {
            TestTransientRangeExtensionFilterByInteger copy = TestTransientRangeExtensionFilterByInteger();
            value ??= this.value;
            operator_ ??= this.operator_;
    
            copy.value = value;
            copy.operator_ = operator_;
    
            return copy;
        }
    }
    
    
    enum TestTransientRangeExtensionFilterByIntegerOperatorEnum {lessThan,greaterThan,lessOrEqual,greaterOrEqual,equal,notEqual,}
    
    extension TestTransientRangeExtensionFilterByIntegerOperatorEnumExtension on TestTransientRangeExtensionFilterByIntegerOperatorEnum {
        static Map<String, TestTransientRangeExtensionFilterByIntegerOperatorEnum> fromMap = {
                'lessThan': TestTransientRangeExtensionFilterByIntegerOperatorEnum.lessThan,
                'greaterThan': TestTransientRangeExtensionFilterByIntegerOperatorEnum.greaterThan,
                'lessOrEqual': TestTransientRangeExtensionFilterByIntegerOperatorEnum.lessOrEqual,
                'greaterOrEqual': TestTransientRangeExtensionFilterByIntegerOperatorEnum.greaterOrEqual,
                'equal': TestTransientRangeExtensionFilterByIntegerOperatorEnum.equal,
                'notEqual': TestTransientRangeExtensionFilterByIntegerOperatorEnum.notEqual,
        };
        static Map<TestTransientRangeExtensionFilterByIntegerOperatorEnum, String> toMap = {
                TestTransientRangeExtensionFilterByIntegerOperatorEnum.lessThan: 'lessThan',
                TestTransientRangeExtensionFilterByIntegerOperatorEnum.greaterThan: 'greaterThan',
                TestTransientRangeExtensionFilterByIntegerOperatorEnum.lessOrEqual: 'lessOrEqual',
                TestTransientRangeExtensionFilterByIntegerOperatorEnum.greaterOrEqual: 'greaterOrEqual',
                TestTransientRangeExtensionFilterByIntegerOperatorEnum.equal: 'equal',
                TestTransientRangeExtensionFilterByIntegerOperatorEnum.notEqual: 'notEqual',
        };
    
        String toJson() => toMap[this];
        static TestTransientRangeExtensionFilterByIntegerOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];
    
        static List<TestTransientRangeExtensionFilterByIntegerOperatorEnum> listFromJson(List<dynamic> json) =>
            json == null ? <TestTransientRangeExtensionFilterByIntegerOperatorEnum>[] : json.map((value) => fromJson(value)).toList();
    
        static TestTransientRangeExtensionFilterByIntegerOperatorEnum copyWith(TestTransientRangeExtensionFilterByIntegerOperatorEnum instance) => instance;
    }
    class TestTransientRangeExtensionFilterByString extends RestSerializable {
        String value;
    
        TestTransientRangeExtensionFilterByStringOperatorEnum operator_;
        TestTransientRangeExtensionFilterByString();
    
        @override
        String toString() {
            return 'TestTransientRangeExtensionFilterByString[value=$value, operator_=$operator_, ]';
        }
    
        @override
        fromJson(dynamic json) {
            if (json == null) return;
    
            value = (json[r'value'] == null) ? null :
                (json[r'value'] as String)
            ;
            operator_ = (json[r'operator'] == null) ? null : TestTransientRangeExtensionFilterByStringOperatorEnumExtension.fromJson(json[r'operator']);
        }
    
        TestTransientRangeExtensionFilterByString.fromJson(dynamic json) {
            fromJson(json);
        }
    
        @override
        dynamic toJson() {
            final json = <String, dynamic>{};
            json[r'value'] = value;
            json[r'operator'] = operator_ != null ? operator_.toJson() : null;
            return json;
        }
    
        static List<TestTransientRangeExtensionFilterByString> listFromJson(List<dynamic> json) {
            return json == null ? <TestTransientRangeExtensionFilterByString>[] : json.map((value) => TestTransientRangeExtensionFilterByString.fromJson(value)).toList();
        }
    
        @override
        bool operator ==(Object other) {
            if (identical(this, other)) {
                return true;
            }
    
            if (other is TestTransientRangeExtensionFilterByString && runtimeType == other.runtimeType) {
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
    
        TestTransientRangeExtensionFilterByString copyWith({
            String value,
            TestTransientRangeExtensionFilterByStringOperatorEnum operator_,
        }) {
            TestTransientRangeExtensionFilterByString copy = TestTransientRangeExtensionFilterByString();
            value ??= this.value;
            operator_ ??= this.operator_;
    
            copy.value = value;
            copy.operator_ = operator_;
    
            return copy;
        }
    }
    
    
    enum TestTransientRangeExtensionFilterByStringOperatorEnum {lessThan,greaterThan,lessOrEqual,greaterOrEqual,equal,notEqual,matches,like,}
    
    extension TestTransientRangeExtensionFilterByStringOperatorEnumExtension on TestTransientRangeExtensionFilterByStringOperatorEnum {
        static Map<String, TestTransientRangeExtensionFilterByStringOperatorEnum> fromMap = {
                'lessThan': TestTransientRangeExtensionFilterByStringOperatorEnum.lessThan,
                'greaterThan': TestTransientRangeExtensionFilterByStringOperatorEnum.greaterThan,
                'lessOrEqual': TestTransientRangeExtensionFilterByStringOperatorEnum.lessOrEqual,
                'greaterOrEqual': TestTransientRangeExtensionFilterByStringOperatorEnum.greaterOrEqual,
                'equal': TestTransientRangeExtensionFilterByStringOperatorEnum.equal,
                'notEqual': TestTransientRangeExtensionFilterByStringOperatorEnum.notEqual,
                'matches': TestTransientRangeExtensionFilterByStringOperatorEnum.matches,
                'like': TestTransientRangeExtensionFilterByStringOperatorEnum.like,
        };
        static Map<TestTransientRangeExtensionFilterByStringOperatorEnum, String> toMap = {
                TestTransientRangeExtensionFilterByStringOperatorEnum.lessThan: 'lessThan',
                TestTransientRangeExtensionFilterByStringOperatorEnum.greaterThan: 'greaterThan',
                TestTransientRangeExtensionFilterByStringOperatorEnum.lessOrEqual: 'lessOrEqual',
                TestTransientRangeExtensionFilterByStringOperatorEnum.greaterOrEqual: 'greaterOrEqual',
                TestTransientRangeExtensionFilterByStringOperatorEnum.equal: 'equal',
                TestTransientRangeExtensionFilterByStringOperatorEnum.notEqual: 'notEqual',
                TestTransientRangeExtensionFilterByStringOperatorEnum.matches: 'matches',
                TestTransientRangeExtensionFilterByStringOperatorEnum.like: 'like',
        };
    
        String toJson() => toMap[this];
        static TestTransientRangeExtensionFilterByStringOperatorEnum fromJson(String key) => key == null ? null : fromMap[key];
    
        static List<TestTransientRangeExtensionFilterByStringOperatorEnum> listFromJson(List<dynamic> json) =>
            json == null ? <TestTransientRangeExtensionFilterByStringOperatorEnum>[] : json.map((value) => fromJson(value)).toList();
    
        static TestTransientRangeExtensionFilterByStringOperatorEnum copyWith(TestTransientRangeExtensionFilterByStringOperatorEnum instance) => instance;
    }

/// Enums

/// RangeInputs
    class TestTransientRangeExtensionnullGetRangeInputWallShelfFruits extends RestSerializable {
        dynamic owner;
    
        TestTransientRangeExtensionQueryCustomizerFruitInfo queryCustomizer;
        TestTransientRangeExtensionnullGetRangeInputWallShelfFruits();
    
        @override
        String toString() {
            return 'TestTransientRangeExtensionnullGetRangeInputWallShelfFruits[owner=$owner,queryCustomizer=$queryCustomizer]';
        }
    
        @override
        fromJson(dynamic json) {
            if (json == null) return;
    
            owner = json[r'owner'];
            queryCustomizer = (json[r'queryCustomizer'] == null) ? null : TestTransientRangeExtensionQueryCustomizerFruitInfo.fromJson(json[r'queryCustomizer']);
        }
    
        TestTransientRangeExtensionnullGetRangeInputWallShelfFruits.fromJson(dynamic json) {
            fromJson(json);
        }
    
        @override
        dynamic toJson() {
            final json = <String, dynamic>{};
            json[r'owner'] = owner != null ? owner.toJson() : null;
            json[r'queryCustomizer'] = queryCustomizer != null ? queryCustomizer.toJson() : null;
    
            return json;
        }
    
        static List<TestTransientRangeExtensionnullGetRangeInputWallShelfFruits> listFromJson(List<dynamic> json) {
            return json == null
                ? <TestTransientRangeExtensionnullGetRangeInputWallShelfFruits>[]
                : json.map((value) => TestTransientRangeExtensionnullGetRangeInputWallShelfFruits.fromJson(value)).toList();
        }
    
        @override
        bool operator ==(Object other) {
            if (identical(this, other)) {
                return true;
            }
    
            if (other is TestTransientRangeExtensionnullGetRangeInputWallShelfFruits && runtimeType == other.runtimeType) {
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
    
        TestTransientRangeExtensionnullGetRangeInputWallShelfFruits copyWith({
            dynamic owner,
            TestTransientRangeExtensionQueryCustomizerFruitInfo queryCustomizer,
        }) {
            TestTransientRangeExtensionnullGetRangeInputWallShelfFruits copy = TestTransientRangeExtensionnullGetRangeInputWallShelfFruits();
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
class TestTransientRangeIdentifier {}
