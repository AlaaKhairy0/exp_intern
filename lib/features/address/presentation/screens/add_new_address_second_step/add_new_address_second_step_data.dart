import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:search_map_location/utils/google_search/place.dart';
import '../../../../../core/components/alert/custom_alert_child.dart';
import '../../../../../core/components/alert/custom_alert_message.dart';
import '../../../../../core/components/button/button.dart';
import '../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../../../core/helper/map_helper.dart';
import '../../../../../core/routes/routes.dart';
import '../../../../../core/utility/app_config.dart';
import '../../../../../core/utility/app_theme.dart';
import '../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/saved_address_post.dart';

class AddNewAddressSecondStepData {
  Map<MarkerId, Marker> markers = {};
  final Loading loading = Loading();
  SaveAddressPost saveAddressPost = SaveAddressPost();
  GenericCubit<bool> updateResultMapCubit = GenericCubit(data: true);
  var startLatLng = MapHelper.defaultLocation;
  Completer<GoogleMapController>? mapController = Completer();

  initData() async {
    saveAddressPost.latitude = null;
    saveAddressPost.longitude = null;
  }

  setLatLang({required Marker marker}) {
    saveAddressPost.latitude = marker.position.latitude.toString();
    saveAddressPost.longitude = marker.position.longitude.toString();
  }

  saveAddress() async {
    if (saveAddressPost.latitude != null && saveAddressPost.longitude != null) {
      BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).addAddress(
        saveAddressPost: saveAddressPost,
        cityId: saveAddressPost.cityId,
      );
    } else {
      await customAlertMessage(
        txt: 'يجب عليك تحديد موقعك',
        alertType: 'خطأ',
      );
    }
  }

  getCurrentLocation() async {
    loading.show;
    Position? position = await MapHelper.determinePosition();
    loading.hide;

    if (position != null) {
      final bool isArabic = AppConfig.langCode == 'ar';
      var latLng = LatLng(position.latitude, position.longitude);
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      Placemark place = placemarks[0];
      String address =
          '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';

      bool result = false;
      if (saveAddressPost.polygonData != null && saveAddressPost.polygonData!.isNotEmpty) {
        result = MapHelper.checkIfInPolygon(
          tap: latLng,
          vertices: saveAddressPost.polygonData!.first.points,
        );
      }

      if (result || saveAddressPost.polygonData == null || saveAddressPost.polygonData!.isEmpty) {
        startLatLng = latLng;
        markers = MapHelper.addMarker(
          address: address,
          latLng: latLng,
          markers: markers,
          afterMakerCreated: (marker) {
            setLatLang(marker: marker);
          },
        );

        CameraPosition kLake = CameraPosition(
          target: latLng,
          zoom: 14.151926040649414,
        );
        loading.show;
        await Future.delayed(const Duration(seconds: 1));
        final GoogleMapController controller = await mapController!.future;
        await controller.animateCamera(CameraUpdate.newCameraPosition(kLake));
        updateResultMapCubit.update(data: true);
        loading.hide;
      } else {
        customAlertChild(
          context: Get.context!,
          child: Column(
            children: [
              Text(
                isArabic ? 'خطأ فى الموقع' : 'Error in your location',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.red,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isArabic ? 'موقعك الأن: $address' : 'Current location: $address',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                isArabic
                    ? 'خطوط الطول والعرض: ${latLng.latitude}:${latLng.longitude}'
                    : 'Latitude and Longitude: ${latLng.latitude}:${latLng.longitude}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),
              Center(
                child: Text(
                  isArabic
                      ? 'لا يمكنك تحديد هذا الموقع حيث أنه خارج نطاق الحي'
                      : 'You cannot select this location as it is outside the district boundary',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.red,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 14),
              CustomButton(
                onPressed: () {
                  goBack();
                },
                text: isArabic ? 'موافق' : 'OK',
              ),
            ],
          ),
        );
      }
    }
  }

  Future displayPrediction({required Place place}) async {
    try {
      final geolocation = await place.geolocation;
      if (geolocation?.coordinates == null) return;

      final GoogleMapController controller = await mapController!.future;
      CameraPosition kLake = CameraPosition(
        target: geolocation!.coordinates,
        zoom: 14.151926040649414,
      );
      await controller.animateCamera(CameraUpdate.newCameraPosition(kLake));
    } catch (_) {}
  }
}