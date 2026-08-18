import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/document.dart';
import 'package:external_path/external_path.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../../core/di/injection.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../domain/repo/individual_contract_repo.dart';

class ContractTemplateData {
  File? localPdfFile;
  DocumentModel? document;
  final Loading loading = Loading();
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();

  // Cubits
  final GenericCubit<DocumentModel> contractTemplateCubit = GenericCubit();
  final GenericCubit<File?> pdfFileCubit = GenericCubit();

  Future<void> initData() async {
    loading.show;
    final response = await _repo.getRequestTemplate();

    await response.fold(
          (failure) async {
        debugPrint('Fetch Template Error: ${failure.toString()}');
      },
          (doc) async {
        document = doc;
        contractTemplateCubit.update(data: document!);

        if (document?.documentUrl != null && document!.documentUrl!.isNotEmpty) {
          localPdfFile = await _downloadFileToCache(document!.documentUrl!);
          pdfFileCubit.update(data: localPdfFile);
        } else {
          pdfFileCubit.update(data: null);
        }
      },
    );
    loading.hide;
  }

  Future<bool> savePdfToDownloads() async {
    if (localPdfFile == null) return false;

    bool hasPermission = await _requestStoragePermission();
    if (!hasPermission) return false;

    try {
      String targetPath;
      if (Platform.isAndroid) {
        targetPath = await ExternalPath.getExternalStoragePublicDirectory(
          ExternalPath.DIRECTORY_DOWNLOAD,
        );
      } else {
        final Directory target = await getApplicationDocumentsDirectory();
        targetPath = target.path;
      }

      final DateTime now = DateTime.now();
      final String fileName =
          'Contract_${now.year}_${now.month}_${now.day}_${now.hour}${now.minute}${now.second}.pdf';

      final File newFile = File('$targetPath/$fileName');
      await newFile.create(recursive: true);

      final bytes = await localPdfFile!.readAsBytes();
      await newFile.writeAsBytes(bytes);
      return true;
    } catch (e) {
      debugPrint('Save PDF Error: $e');
      return false;
    }
  }

  void checkTerms() {

    final dynamicStepCubit = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false);

    if (document?.stepDetailsVm != null) {
      dynamicStepCubit.actionStep.stepDetailsVm = document!.stepDetailsVm;
    }

    dynamicStepCubit.nextStepAction();
  }

  Future<File?> _downloadFileToCache(String url) async {
    try {
      final Uri uri = Uri.parse(url);

      final HttpClient client = HttpClient()
        ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;

      final HttpClientRequest request = await client.getUrl(uri);
      final HttpClientResponse response = await request.close();

      if (response.statusCode == 200) {
        final bytes = await consolidateHttpClientResponseBytes(response);
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/temp_contract.pdf');
        return await file.writeAsBytes(bytes);
      }
    } catch (e) {
      debugPrint('Download File Error: $e');
    }
    return null;
  }

  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt > 29) {
        return true;
      }
    }

    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }
}