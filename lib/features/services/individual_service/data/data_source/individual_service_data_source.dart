import 'package:exp_intern_app/features/services/individual_service/data/models/profession_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/base_response_model.dart';
import '../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../core/network/api_endpoints.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/network/error/data_source_error_handler.dart';
import '../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../../dynamic_steps/model/steps.dart';
import '../models/Indiv_employee_item.dart';
import '../models/Individual_package_details.dart';
import '../models/document.dart';
import '../models/indiv_employee_filtter.dart';
import '../models/indiviual_sucess_model.dart';
import '../models/skills_filter.dart';
import '../models/ways_to_choose_emp.dart';
import '../models/individual_packages_model.dart';
import '../models/select_package_post.dart';

abstract class IndividualContractDataSource {
  Future<BaseResponseModel<IndividualPackagesModel>> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  });

  Future<BaseResponseModel<DeliveryEmployee>> getWaysToChooseEmp();

  Future<BaseResponseModel<EmployeeItem>> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  });

  Future<BaseResponseModel<EmployeeItem>> filteredEmployees({
    required int pageSize,
    required int pageNum,
    required IndivEmployeeFilter filterCriteria,
  });

  Future<BaseResponseModel<IndivPackageDetails>> getContractDetails();

  Future<BaseResponseModel<DocumentModel>> getRequestTemplate();

  // Future<BaseResponseModel<AttachmentItems>> getAttachmentsByStepAction({
  //   required String stepId,
  // });
  //
  // Future<BaseResponseModel<GetAttachmentItems>> getAttachmentsFormDetails({
  //   required String contractId,
  // });
  //
  // Future<BaseResponseModel<dynamic>> uploadAttachments({
  //   required IndivUploadImagePost indivUploadImage,
  //   String? stepId,
  //   String? contractId,
  // });

  Future<BaseResponseModel<IndividualSuccessModel>> getIndividualSuccess();

  // Future<BaseResponseModel<ActionStep>> addNewSavedAddressAction({
  //   required String endpoint,
  //   required bool isPost,
  //   required String stepId,
  //   SaveAddressPost? saveAddressPost,
  // });

  Future<BaseResponseModel<ActionStep>> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  });

  Future<BaseResponseModel<List<ProfessionModel>>> getAvailableProfessions({
    String? serviceType,
  });

  Future<BaseResponseModel<ActionStep>> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  });

  Future<BaseResponseModel<ActionStep>> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  });

  Future<BaseResponseModel<ActionStep>> contractDetailsPostAction();

  // Future<BaseResponseModel<ActionStep>> continueWithoutEmpAction({
  //   required String stepId,
  // });

  Future<BaseResponseModel<ActionStep>> selectEmployeeAction({
    required String employeeId,
  });

  Future<BaseResponseModel<ActionStep>> createContractAction();

  // Future<BaseResponseModel<List<Item>>> getIndividualContract({
  //   required String contactId,
  // });
  //
  // Future<BaseResponseModel<IndivRequestList>> indivRequestList({
  //   required String contactId,
  //   required int pageSize,
  //   required int pageNumber,
  // });
  //
  // Future<BaseResponseModel<RequestDetails>> indivGetRequestDetails({
  //   required String contractId,
  // });
  //
  // Future<BaseResponseModel<String>> indivCancelRequest({
  //   required String requestId,
  // });

  Future<BaseResponseModel<ActionStep>> selectProfessionAction({
    required String professionGroupId,
  });

  Future<BaseResponseModel<List<Item>>> getAvailableResourceGroup();

  Future<BaseResponseModel<ActionStep>> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  });

  Future<BaseResponseModel<List<SkillsFilter>>> getSkillsEmployee();
}

@LazySingleton(as: IndividualContractDataSource)
class IndividualContractDataSourceImpl implements IndividualContractDataSource {
  final DioClient _dioClient;

  IndividualContractDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<IndividualPackagesModel>> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  }) {
    final stepId = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    ).firstStep.stepId;
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.indiviPricing,
        queryParameters: {
          'StepId': stepId,
          'ProfessionGroupId': professionGroupId,
          'ResourceGroupId': resourceGroupId,
          'PromotionCode': ?promotionCode,
        },
      );
      return BaseResponseModel<IndividualPackagesModel>.fromJson(
        response.data,
        (json) =>
            IndividualPackagesModel.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<DeliveryEmployee>> getWaysToChooseEmp() {
    return remoteDataSourceHandler(() async {
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;
      final response = await _dioClient.get(
        ApiEndpoints.waysToChooseEmp,
        queryParameters: {'StepId': stepId},
      );
      return BaseResponseModel<DeliveryEmployee>.fromJson(
        response.data,
        (json) => DeliveryEmployee.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  // @override
  // Future<BaseResponseModel<DocumentModel>> getRequestTemplate({
  //   required String endpoint,
  //   required bool isPost,
  //   required String stepId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = isPost
  //         ? await _dioClient.post(endpoint, queryParameters: {'stepId': stepId})
  //         : await _dioClient.get(endpoint, queryParameters: {'stepId': stepId});
  //
  //     return BaseResponseModel<DocumentModel>.fromJson(
  //       response.data,
  //           (json) => DocumentModel.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<AttachmentItems>> getAttachmentsByStepAction({
  //   required String stepId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.requiredAttachments,
  //       queryParameters: {'stepId': stepId},
  //     );
  //     return BaseResponseModel<AttachmentItems>.fromJson(
  //       response.data,
  //           (json) => AttachmentItems.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<GetAttachmentItems>> getAttachmentsFormDetails({
  //   required String contractId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.requiredAttachmentsByContractId,
  //       queryParameters: {'contractId': contractId},
  //     );
  //     return BaseResponseModel<GetAttachmentItems>.fromJson(
  //       response.data,
  //           (json) => GetAttachmentItems.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<dynamic>> uploadAttachments({
  //   required IndivUploadImagePost indivUploadImage,
  //   String? stepId,
  //   String? contractId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final Map<String, dynamic> queryParams = {};
  //     if (contractId == null && stepId != null) {
  //       queryParams['stepId'] = stepId;
  //     }
  //
  //     final response = await _dioClient.post(
  //       ApiEndpoints.uploadAttachments,
  //       queryParameters: queryParams,
  //       data: indivUploadImage.toJson(),
  //     );
  //     return BaseResponseModel<dynamic>.fromJson(
  //       response.data,
  //           (json) => json,
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<Success>> getIndividualSuccess({
  //   required String stepId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.individualRequestSuccess,
  //       queryParameters: {'stepId': stepId},
  //     );
  //     return BaseResponseModel<Success>.fromJson(
  //       response.data,
  //           (json) => Success.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }

  // @override
  // Future<BaseResponseModel<ActionStep>> addNewSavedAddressAction({
  //   required String endpoint,
  //   required bool isPost,
  //   required String stepId,
  //   SaveAddressPost? saveAddressPost,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = isPost
  //         ? await _dioClient.post(
  //       endpoint,
  //       queryParameters: {'stepId': stepId},
  //       data: saveAddressPost?.toJson(),
  //     )
  //         : await _dioClient.get(
  //       endpoint,
  //       queryParameters: {'stepId': stepId},
  //     );
  //
  //     return BaseResponseModel<ActionStep>.fromJson(
  //       response.data,
  //           (json) => ActionStep.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }

  @override
  Future<BaseResponseModel<ActionStep>> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  }) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;

      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';

      final queryParams = {
        'selectedLocationId': savedAddressLocation,
        'stepId': stepId,
      };

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<ActionStep>> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  }) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;

      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;
      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(
              endpoint,
              queryParameters: queryParams,
              data: selectPackagePost.toJson(),
            )
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  // @override
  // Future<BaseResponseModel<ActionStep>> continueWithoutEmpAction({
  //   required String stepId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.post(
  //       ApiEndpoints.continueWithoutEmp,
  //       queryParameters: {'stepId': stepId},
  //     );
  //     return BaseResponseModel<ActionStep>.fromJson(
  //       response.data,
  //           (json) => ActionStep.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }

  @override
  Future<BaseResponseModel<ActionStep>> selectEmployeeAction({
    required String employeeId,
  }) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;

      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;
      final queryParams = {'employeeId': employeeId, 'stepId': stepId};
      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<ActionStep>> createContractAction() {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  // @override
  // Future<BaseResponseModel<List<Item>>> getIndividualContract({
  //   required String contactId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.contactIndividualContractForDDL,
  //       queryParameters: {'contactId': contactId},
  //     );
  //     return BaseResponseModel<List<Item>>.fromJson(
  //       response.data,
  //           (json) => json != null && json is List
  //           ? json
  //           .map((item) => Item.fromJson(item as Map<String, dynamic>))
  //           .toList()
  //           : [],
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<IndivRequestList>> indivRequestList({
  //   required String contactId,
  //   required int pageSize,
  //   required int pageNumber,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.contactIndividualRequests,
  //       queryParameters: {
  //         'contactId': contactId,
  //         'pageSize': pageSize,
  //         'pageNumber': pageNumber,
  //       },
  //     );
  //     return BaseResponseModel<IndivRequestList>.fromJson(
  //       response.data,
  //           (json) => IndivRequestList.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<RequestDetails>> indivGetRequestDetails({
  //   required String contractId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.contactIndividualRequestDetails,
  //       queryParameters: {'contractId': contractId},
  //     );
  //     return BaseResponseModel<RequestDetails>.fromJson(
  //       response.data,
  //           (json) => RequestDetails.fromJson(json as Map<String, dynamic>),
  //     );
  //   });
  // }
  //
  // @override
  // Future<BaseResponseModel<String>> indivCancelRequest({
  //   required String requestId,
  // }) {
  //   return remoteDataSourceHandler(() async {
  //     final response = await _dioClient.get(
  //       ApiEndpoints.cancelIndividualRequest,
  //       queryParameters: {'requestId': requestId},
  //     );
  //     return BaseResponseModel<String>.fromJson(
  //       response.data,
  //           (json) => json as String,
  //     );
  //   });
  // }

  @override
  Future<BaseResponseModel<ActionStep>> selectProfessionAction({
    required String professionGroupId,
  }) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {
        'stepId': stepId,
        'ProfessionGroupId': professionGroupId,
      };

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<ActionStep>> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  }) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = 'api/${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';

      final queryParams = {
        'stepId': stepId,
        'ResourceGroupId': resourceGroupId,
      };

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<ProfessionModel>>> getAvailableProfessions({
    String? serviceType,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.availableProfessions,
        queryParameters: {'serviceType': serviceType},
      );
      return BaseResponseModel<List<ProfessionModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map(
              (item) => ProfessionModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<Item>>> getAvailableResourceGroup() {
    return remoteDataSourceHandler(() async {
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final response = await _dioClient.get(
        ApiEndpoints.indiviAvailableResourceGroups,
        queryParameters: {'stepId': stepId},
      );
      return BaseResponseModel<List<Item>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => Item.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<ActionStep>> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  }) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(
              endpoint,
              queryParameters: queryParams,
              data: selectPackagePost.toJson(),
            )
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<EmployeeItem>> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  }) {
    return remoteDataSourceHandler(() async {
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {
        'stepId': stepId,
        'pageNumber': pageNum,
        'pageSize': pageSize,
      };

      final response = await _dioClient.post(
        ApiEndpoints.availableEmployees,
        queryParameters: queryParams,
      );

      return BaseResponseModel<EmployeeItem>.fromJson(
        response.data,
        (json) => EmployeeItem.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<IndivPackageDetails>> getContractDetails() {
    return remoteDataSourceHandler(() async {
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = await _dioClient.get(
        ApiEndpoints.indiviContractDetails,
        queryParameters: queryParams,
      );

      return BaseResponseModel<IndivPackageDetails>.fromJson(
        response.data,
        (json) => IndivPackageDetails.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<ActionStep>> contractDetailsPostAction() {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
        (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<SkillsFilter>>> getSkillsEmployee() {
    return remoteDataSourceHandler(() async {
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;
      final response = await _dioClient.get(
        ApiEndpoints.employeeSkillFilter,
        queryParameters: {'stepId': stepId},
      );
      return BaseResponseModel<List<SkillsFilter>>.fromJson(
        response.data,
        (json) => json != null && json is List
            ? json
                  .map(
                    (item) =>
                        SkillsFilter.fromJson(item as Map<String, dynamic>),
                  )
                  .toList()
            : [],
      );
    });
  }

  @override
  Future<BaseResponseModel<DocumentModel>> getRequestTemplate() {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<DocumentModel>.fromJson(
        response.data,
        (json) => DocumentModel.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<IndividualSuccessModel>> getIndividualSuccess() {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(endpoint, queryParameters: queryParams)
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<IndividualSuccessModel>.fromJson(
        response.data,
        (json) => IndividualSuccessModel.fromJson(json as Map<String, dynamic>),
      );
    });
  }

  @override
  Future<BaseResponseModel<EmployeeItem>> filteredEmployees({
    required int pageSize,
    required int pageNum,
    required IndivEmployeeFilter filterCriteria,
  }) {
    return remoteDataSourceHandler(() async {
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {
        'stepId': stepId,
        'pageNumber': pageNum,
        'pageSize': pageSize,
      };
      final body = filterCriteria.toJson();

      final response = await _dioClient.post(
        ApiEndpoints.indiviFilteredEmployees,
        queryParameters: queryParams,
        data: body,
      );

      return BaseResponseModel<EmployeeItem>.fromJson(
        response.data,
        (json) => EmployeeItem.fromJson(json as Map<String, dynamic>),
      );
    });
  }
}
