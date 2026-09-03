import 'dart:io';
import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'contract_template_data.dart';

class ContractTemplateScreen extends StatefulWidget {
  const ContractTemplateScreen({super.key});

  @override
  State<ContractTemplateScreen> createState() => _ContractTemplateScreenState();
}

class _ContractTemplateScreenState extends State<ContractTemplateScreen> {
  final ContractTemplateData contractTemplateData = ContractTemplateData(); 

  @override
  void initState() {
    super.initState();
    contractTemplateData.initData();
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              'تفاصيل العقد',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded),
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        BlocBuilder<GenericCubit<File?>, GenericState<File?>>(
                          bloc: contractTemplateData.pdfFileCubit,
                          builder: (context, state) {
                            final file = state.data;

                            return Container(
                              height: context.heightPct(.48),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: context.colors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: context.colors.onSurface.withOpacity(0.12),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: file != null
                                    ? PDFView(
                                  filePath: file.path,
                                  enableSwipe: true,
                                  swipeHorizontal: false,
                                  autoSpacing: true,
                                  pageFling: true,
                                  onError: (error) {
                                    debugPrint('PDF Error: $error');
                                  },
                                )
                                    : const SizedBox.shrink(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        CustomButton(
                          text: 'تحميل التعاقد',
                          width: 160,
                          onPressed: () async {
                            final success = await contractTemplateData.savePdfToDownloads();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    success
                                        ? 'تم تحميل العقد بنجاح في مجلد التحميلات'
                                        : 'تعذر تحميل العقد، يرجى المحاولة لاحقاً',
                                  ),
                                ),
                              );
                            }
                          },
                        ),

                        const SizedBox(height: 24),

                        _buildInfoRow(
                          context,
                          leadingText: 'بإكمالك الخطوات فأنت توافق على ',
                          actionText: 'شروط وأحكام الشركة',
                          onActionTap: () {
                          },
                        ),
                        const SizedBox(height: 10),
                        _buildInfoRow(
                          context,
                          leadingText: 'يتوجب عليك ',
                          actionText: 'رفع المستندات المطلوبة لاحقاً',
                          onActionTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Align(
                    alignment: AlignmentGeometry.bottomLeft,
                    child: CustomButton(
                      text: 'التالي',
                      width: 100,
                      onPressed: contractTemplateData.checkTerms,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Loaders
        Loader(loading: contractTemplateData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }

  Widget _buildInfoRow(
      BuildContext context, {
        required String leadingText,
        required String actionText,
        VoidCallback? onActionTap,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.info_outline_rounded,
          size: 18,
          color: context.colors.primary,
        ),
        const SizedBox(width: 8),
        Flexible(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurface.withOpacity(0.8),
                fontWeight: FontWeight.w500,
              ),
              children: [
                TextSpan(text: leadingText),
                WidgetSpan(
                  child: GestureDetector(
                    onTap: onActionTap,
                    child: Text(
                      actionText,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colors.primary,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}