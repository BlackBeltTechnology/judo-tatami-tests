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

        Future<JudoMetaData> testTransientRangeActorMetadata(
                {
                        Options options
                }
        ) async {
                final path = '/Actor/~meta';
                
                final response = await dioQuery(path, options);
                
                if (response.data != null && response.data != '') {
                    return JudoMetaData.fromJson(json.decode(response.data));
                }




        }
        Future<dynamic> testTransientRangeFruitInfoRefreshInstanceTestTransientRangeFruitInfo(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {


                final path = '/FruitInfo/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testTransientRangeWallShelfGetTemplateWallShelf(
                {
                        Options options
                }
        ) async {


                final path = '/WallShelf/~template';
                
                final response = await dioQuery(path, options);
                
                return json.decode(response.data);


        }
        Future<List<dynamic>> testTransientRangeWallShelfGetRangeReferenceFruits(
                {
                        Options options,
                        dynamic input
                }
        ) async {




                final path = '/WallShelf/fruits/~range';
                
                final response = await dioCommand(path, null, input, options);
                
                return json.decode(response.data);
        }
        Future<dynamic> testTransientRangeWindowGetTemplateWindow(
                {
                        Options options
                }
        ) async {


                final path = '/Window/~template';
                
                final response = await dioQuery(path, options);
                
                return json.decode(response.data);


        }
        Future<dynamic> testTransientRangeWindowRefreshInstanceTestTransientRangeWindow(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {


                final path = '/Window/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<void> testTransientRangeWindowDeleteInstanceTestTransientRangeWindow(
                String xJudoSignedIdentifier,
                {
                        Options options
                }
        ) async {


                final path = '/Window/~delete';
                
                await dioCommand(path, xJudoSignedIdentifier, null, options);


        }
        Future<dynamic> testTransientRangeWindowValidateUpdateInstanceTestTransientRangeWindow(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {


                final path = '/Window/~validate';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testTransientRangeWindowUpdateInstanceTestTransientRangeWindow(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {


                final path = '/Window/~update';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<void> testTransientRangeWindowDecorate(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {



                final path = '/Window/decorate';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }

        }
        Future<void> testTransientRangeWindowInit(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {



                final path = '/Window/init';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }

        }
        Future<List<dynamic>> testTransientRangeActorListWindows(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {




                final path = '/Actor/windows/~list';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
        Future<dynamic> testTransientRangeActorCreateInstanceWindows(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {




                final path = '/Actor/windows/~create';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
        Future<dynamic> testTransientRangeActorValidateCreateInstanceWindows(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {




                final path = '/Actor/windows/~validate';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
}
