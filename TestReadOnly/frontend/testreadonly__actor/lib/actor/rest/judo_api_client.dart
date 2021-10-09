part of actor.rest;

class JudoApiClient {
  BaseOptions _baseOptions;
  Dio _dio;

  JudoApiClient({BaseOptions baseOptions}) {
    _baseOptions = baseOptions;
    _dio = Dio(_baseOptions);
  }

  Dio getDio() {
    return _dio;
  }

  Options _createOptions(String method, Options options, String xJudoSignedIdentifier) {
    final headerParams = <String, String>{}..addAll(options?.headers?.cast<String, String>() ?? {});
    headerParams['Accept'] = 'application/json';

    if (xJudoSignedIdentifier != null) {
      headerParams['X-Judo-SignedIdentifier'] = xJudoSignedIdentifier;
    }

    final opt = options ?? Options();
    opt.headers = headerParams;
    opt.method = method;
    opt.responseType = ResponseType.plain;
    opt.receiveDataWhenStatusError = true;

    return opt;
  }

  Future<Response<dynamic>> _runRequest(String path, dynamic input, Options opt) async {
    var response;

    try {
      response = await getDio().request<String>(path, data: input, options: opt);
    } catch (error) {
      DioError errorTyped = error;
      if (errorTyped.response != null) {
        throw ApiException(errorTyped.response.statusCode, errorTyped.response.data);
      }
      throw ApiException(418, errorTyped.error.cause);
    }

    return response;
  }

  Future<Response<dynamic>> dioCommand(String path, String xJudoSignedIdentifier, dynamic input, Options options) async {
    final opt = _createOptions('POST', options, xJudoSignedIdentifier);
    return _runRequest(path, input, opt);
  }

  Future<Response<dynamic>> dioQuery(String path, Options options) async {
    final opt = _createOptions('GET', options, null);
    return _runRequest(path, null, opt);
  }

  Future<JudoMetaData> testReadOnlyActorMetadata({Options options}) async {
    final path = '/Actor/~meta';

    final response = await dioQuery(path, options);

    if (response.data != null && response.data != '') {
      return JudoMetaData.fromJson(json.decode(response.data));
    }
  }

  Future<dynamic> testReadOnlyColourInfoGetTemplateColourInfo({Options options}) async {
    final path = '/ColourInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testReadOnlyColourInfoRefreshInstanceTestReadOnlyColourInfo(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/ColourInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testReadOnlyColourInfoDeleteInstanceTestReadOnlyColourInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/ColourInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testReadOnlyColourInfoValidateUpdateInstanceTestReadOnlyColourInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/ColourInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyColourInfoUpdateInstanceTestReadOnlyColourInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/ColourInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testReadOnlyColourInfoGetRangeReferenceDoorInfo({Options options, dynamic input}) async {
    final path = '/ColourInfo/doorInfo/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<dynamic> testReadOnlyDoorInfoGetTemplateDoorInfo({Options options}) async {
    final path = '/DoorInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testReadOnlyDoorInfoRefreshInstanceTestReadOnlyDoorInfo(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/DoorInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testReadOnlyDoorInfoDeleteInstanceTestReadOnlyDoorInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/DoorInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testReadOnlyDoorInfoValidateUpdateInstanceTestReadOnlyDoorInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/DoorInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyDoorInfoUpdateInstanceTestReadOnlyDoorInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/DoorInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyFurnitureInfoGetTemplateFurnitureInfo({Options options}) async {
    final path = '/FurnitureInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testReadOnlyFurnitureInfoRefreshInstanceTestReadOnlyFurnitureInfo(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/FurnitureInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testReadOnlyFurnitureInfoDeleteInstanceTestReadOnlyFurnitureInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/FurnitureInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testReadOnlyFurnitureInfoValidateUpdateInstanceTestReadOnlyFurnitureInfo(String xJudoSignedIdentifier, dynamic input,
      {Options options}) async {
    final path = '/FurnitureInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyFurnitureInfoUpdateInstanceTestReadOnlyFurnitureInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/FurnitureInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoGetTemplateRoomInfo({Options options}) async {
    final path = '/RoomInfo/~template';

    final response = await dioQuery(path, options);

    return json.decode(response.data);
  }

  Future<dynamic> testReadOnlyRoomInfoRefreshInstanceTestReadOnlyRoomInfo(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/RoomInfo/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<void> testReadOnlyRoomInfoDeleteInstanceTestReadOnlyRoomInfo(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/RoomInfo/~delete';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<dynamic> testReadOnlyRoomInfoValidateUpdateInstanceTestReadOnlyRoomInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoUpdateInstanceTestReadOnlyRoomInfo(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testReadOnlyRoomInfoGetRangeReferenceBackDoor({Options options, dynamic input}) async {
    final path = '/RoomInfo/backDoor/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testReadOnlyRoomInfoSetReferenceBackDoor(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/backDoor/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testReadOnlyRoomInfoUnsetReferenceBackDoor(String xJudoSignedIdentifier, {Options options}) async {
    final path = '/RoomInfo/~update/backDoor/~unset';

    await dioCommand(path, xJudoSignedIdentifier, null, options);
  }

  Future<List<dynamic>> testReadOnlyRoomInfoGetRangeReferenceColours({Options options, dynamic input}) async {
    final path = '/RoomInfo/colours/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testReadOnlyRoomInfoSetReferenceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/colours/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testReadOnlyRoomInfoAddReferenceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/colours/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testReadOnlyRoomInfoRemoveReferenceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/colours/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<List<dynamic>> testReadOnlyRoomInfoGetRangeReferenceFrontDoor({Options options, dynamic input}) async {
    final path = '/RoomInfo/frontDoor/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testReadOnlyRoomInfoSetReferenceFrontDoor(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/frontDoor/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<List<dynamic>> testReadOnlyRoomInfoGetRangeReferenceFurnitures({Options options, dynamic input}) async {
    final path = '/RoomInfo/furnitures/~range';

    final response = await dioCommand(path, null, input, options);

    return json.decode(response.data);
  }

  Future<void> testReadOnlyRoomInfoSetReferenceFurnitures(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/furnitures/~set';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testReadOnlyRoomInfoAddReferenceFurnitures(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/furnitures/~add';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<void> testReadOnlyRoomInfoRemoveReferenceFurnitures(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/furnitures/~remove';

    await dioCommand(path, xJudoSignedIdentifier, input, options);
  }

  Future<List<dynamic>> testReadOnlyActorListColours(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/colours/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyActorCreateInstanceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/colours/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyActorValidateCreateInstanceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/colours/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testReadOnlyActorListDoors(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/doors/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyActorCreateInstanceDoors(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/doors/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyActorValidateCreateInstanceDoors(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/doors/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testReadOnlyActorListRooms(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/Actor/rooms/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyActorCreateInstanceRooms(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/rooms/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyActorValidateCreateInstanceRooms(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/Actor/rooms/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoListBackDoor(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/RoomInfo/backDoor/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoCreateInstanceBackDoor(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/backDoor/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoValidateCreateInstanceBackDoor(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/backDoor/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testReadOnlyRoomInfoListColours(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/RoomInfo/colours/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoCreateInstanceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/colours/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoValidateCreateInstanceColours(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/colours/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoListFrontDoor(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/RoomInfo/frontDoor/~get';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<List<dynamic>> testReadOnlyRoomInfoListFurnitures(String xJudoSignedIdentifier, {dynamic input, Options options}) async {
    final path = '/RoomInfo/furnitures/~list';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoCreateInstanceFurnitures(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/furnitures/~create';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }

  Future<dynamic> testReadOnlyRoomInfoValidateCreateInstanceFurnitures(String xJudoSignedIdentifier, dynamic input, {Options options}) async {
    final path = '/RoomInfo/~update/furnitures/~validate';

    final response = await dioCommand(path, xJudoSignedIdentifier, input, options);

    if (response.data != null && response.data != '') {
      return json.decode(response.data);
    }
  }
}
