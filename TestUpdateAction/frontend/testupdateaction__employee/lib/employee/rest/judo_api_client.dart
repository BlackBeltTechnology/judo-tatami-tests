part of employee.rest;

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

        Future<JudoMetaData> testUpdateActionEmployeeMetadata(
                {
                        Options options
                }
        ) async {
                final path = '/Employee/~meta';
                
                final response = await dioQuery(path, options);
                
                if (response.data != null && response.data != '') {
                    return JudoMetaData.fromJson(json.decode(response.data));
                }




        }
        Future<dynamic> testUpdateActionContractForActionRefreshInstanceTestUpdateActionContractForAction(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {


                final path = '/ContractForAction/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<void> testUpdateActionContractForActionAction(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {



                final path = '/ContractForAction/action';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }

        }
        Future<dynamic> testUpdateActionContractInfoRefreshInstanceTestUpdateActionContractInfo(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {


                final path = '/ContractInfo/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testUpdateActionContractInfoValidateUpdateInstanceTestUpdateActionContractInfo(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {


                final path = '/ContractInfo/~validate';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testUpdateActionContractInfoUpdateInstanceTestUpdateActionContractInfo(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {


                final path = '/ContractInfo/~update';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testUpdateActionPartnerInfoRefreshInstanceTestUpdateActionPartnerInfo(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {


                final path = '/PartnerInfo/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testUpdateActionPartnerInfoValidateUpdateInstanceTestUpdateActionPartnerInfo(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {


                final path = '/PartnerInfo/~validate';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testUpdateActionPartnerInfoUpdateInstanceTestUpdateActionPartnerInfo(
                String xJudoSignedIdentifier,
                dynamic input,
                {
                        Options options
                }
        ) async {


                final path = '/PartnerInfo/~update';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }


        }
        Future<dynamic> testUpdateActionContractForActionListContractAggregation(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {




                final path = '/ContractForAction/contractAggregation/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
        Future<dynamic> testUpdateActionContractForActionListContractReference(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {




                final path = '/ContractForAction/contractReference/~get';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
        Future<List<dynamic>> testUpdateActionContractForActionListContracts2(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {




                final path = '/ContractForAction/contracts2/~list';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
        Future<List<dynamic>> testUpdateActionContractForActionListPartners(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {




                final path = '/ContractForAction/partners/~list';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
        Future<List<dynamic>> testUpdateActionEmployeeListContractForAction(
                String xJudoSignedIdentifier,
                {
                        dynamic input,
                        Options options
                }
        ) async {




                final path = '/Employee/contractForAction/~list';
                
                final response = await dioCommand(path, xJudoSignedIdentifier, input, options);
                
                if (response.data != null && response.data != '') {
                    return json.decode(response.data);
                }
        }
}
