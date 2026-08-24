import 'package:exp_intern_app/core/config/app_config.dart';
import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/theme/app_colors.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/map_helper.dart';
import 'package:exp_intern_app/core/widgets/custom_alert_child.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';
import 'package:exp_intern_app/core/widgets/loader_custom.dart';
import 'package:exp_intern_app/features/address/data/models/saved_address_post.dart';
import 'package:exp_intern_app/features/dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'add_new_address_second_step_data.dart';

class SavedAddressAddStepTwoScreen extends StatefulWidget {
  final SaveAddressPost newAddress;

  const SavedAddressAddStepTwoScreen({super.key,required this.newAddress});

  @override
  State<SavedAddressAddStepTwoScreen> createState() =>
      _SavedAddressAddStepTwoScreenState();
}

class _SavedAddressAddStepTwoScreenState
    extends State<SavedAddressAddStepTwoScreen> {
  final AddNewAddressSecondStepData _data = AddNewAddressSecondStepData();

  @override
  void initState() {
    super.initState();
    _data.saveAddressPost = widget.newAddress;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _data.initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              'اضافة عنوان جديد',
              style: context.textTheme.titleLarge,
            ),
          ),
          body: BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
            bloc: _data.updateResultMapCubit,
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        GoogleMap(
                          mapType: state.data == true
                              ? MapType.normal
                              : MapType.satellite,
                          buildingsEnabled: true,
                          zoomControlsEnabled: true,
                          initialCameraPosition: CameraPosition(
                            target: (_data.saveAddressPost.polygonData != null &&
                                _data.saveAddressPost.polygonData!.isNotEmpty)
                                ? _data.saveAddressPost.polygonData!.first.points[0]
                                : MapHelper.defaultLocation,
                            zoom: 14.151926040649414,
                          ),
                          onMapCreated: (GoogleMapController controller) {
                            _data.mapController?.complete(controller);
                          },
                          markers: Set<Marker>.of(_data.markers.values),
                          onTap: (latLng) async {
                            final bool isArabic = AppConfig.langCode == 'ar';
                            bool result = true;

                            if (_data.saveAddressPost.polygonData != null &&
                                _data.saveAddressPost.polygonData!.isNotEmpty) {
                              result = MapHelper.checkIfInPolygon(
                                tap: latLng,
                                vertices: _data.saveAddressPost.polygonData!.first.points,
                              );
                            }

                            List<Placemark> placemarks =
                            await placemarkFromCoordinates(
                              latLng.latitude,
                              latLng.longitude,
                            );
                            Placemark place = placemarks[0];
                            String address =
                                '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';

                            if (result) {
                              setState(() {
                                _data.markers = MapHelper.addMarker(
                                  latLng: latLng,
                                  markers: _data.markers,
                                  afterMakerCreated: (marker) {
                                    _data.setLatLang(marker: marker);
                                  },
                                );
                              });
                            } else {
                              if (!context.mounted) return;
                              customAlertChild(
                                context: context,
                                child: SizedBox(
                                  width: 1,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        isArabic ? 'خطأ فى الموقع' : 'Error in location',
                                        style: context.textTheme.titleMedium?.copyWith(
                                          color: AppColors.error,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      context.verticalSpace(16),
                                      Text(
                                        isArabic
                                            ? 'موقعك الأن: $address'
                                            : 'Current location: $address',
                                        style: context.textTheme.bodyMedium,
                                        textAlign: TextAlign.center,
                                      ),
                                      context.verticalSpace(12),
                                      Text(
                                        isArabic
                                            ? 'خطوط الطول والعرض: ${latLng.latitude}:${latLng.longitude}'
                                            : 'Lat/Lng: ${latLng.latitude}:${latLng.longitude}',
                                        style: context.textTheme.bodySmall,
                                        textAlign: TextAlign.center,
                                      ),
                                      context.verticalSpace(12),
                                      Text(
                                        'لا يمكنك تحديد هذا الموقع حيث أنه خارج نطاق الحي',
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: AppColors.error,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      context.verticalSpace(16),
                                      CustomButton(
                                        onPressed: () => Navigator.of(context).pop(),
                                        text: 'موافق',
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                          },
                          polygons: _data.saveAddressPost.polygonData ?? {},
                        ),
                        Positioned(
                          top: 16,
                          left: 16,
                          child: FloatingActionButton.small(
                            heroTag: 'my_location_btn',
                            backgroundColor: context.colors.surface,
                            onPressed: () => _data.getCurrentLocation(),
                            child: Icon(
                              Icons.my_location_rounded,
                              color: context.colors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SafeArea(
                    top: false,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      color: context.colors.surface,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CustomButton(
                            width: 130,
                            onPressed: () => _data.saveAddress(),
                            text: 'حفظ',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Loader(loading: _data.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}