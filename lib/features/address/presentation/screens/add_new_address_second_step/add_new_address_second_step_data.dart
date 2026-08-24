import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:search_map_location/utils/google_search/place.dart';
import '../../../../../core/config/app_config.dart';
import '../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/map_helper.dart';
import '../../../../../core/widgets/custom_alert_child.dart';
import '../../../../../core/widgets/custom_alert_message.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/request_item.dart' hide customAlertChild;
import '../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/saved_address_post.dart';

class AddNewAddressSecondStepData {
  Map<MarkerId, Marker> markers = {};
  final Loading loading = Loading();
  SaveAddressPost saveAddressPost = SaveAddressPost();
  GenericCubit<bool> updateResultMapCubit = GenericCubit(data: true);
  var startLatLng = MapHelper.defaultLocation;
  Completer<GoogleMapController>? mapController = Completer();
  // GenericCubit<MapType> currentMapType=GenericCubit<MapType>(data: MapType.normal );
  // MapType currentMapType=GenericCubit<MapType>(data: MapType.normal );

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
      List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      Placemark place = placemarks[0];
      String address =
          '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';

      bool result = false;
      if (saveAddressPost.polygonData!.isNotEmpty) {
        result = MapHelper.checkIfInPolygon(tap: latLng, vertices: saveAddressPost.polygonData!.first.points);
      }

      if (result || saveAddressPost.polygonData!.isEmpty) {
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
                    color: AppColors.error,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                 isArabic ? 'موقعك الأن: $address' : 'Current location: $address',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),


                ),
                SizedBox(
                  height: 15,
                ),
                Text(
                 isArabic
                      ? 'خطوط الطول والعرض: ${latLng.latitude.toString()}:${latLng.longitude.toString()}'
                      : 'latitude and longitude: ${latLng.latitude.toString()}:${latLng.longitude.toString()}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),

                ),
                SizedBox(
                  height: 15,
                ),
                Center(
                  child: Text(
                    'لا يمكنك تحديد هذا الموقع حيث أنه خارج نطاق الحي',
                   style: TextStyle(
                     fontSize: 16,
                     fontWeight: FontWeight.w700,
                     color: AppColors.error
                   ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  height: 14,
                ),
                CustomButton(
                  onPressed: () {
                    goBack();
                  },
                  text: 'موافق',
                ),
              ],
            ));
      }
    }
  }

  Future displayPrediction({required Place place}) async {
    try {
      final geolocation = await place.geolocation;
      final GoogleMapController controller = await mapController!.future;
      var latlng = const LatLng(0, 0);
      CameraPosition kLake = CameraPosition(
        target: latlng,
        zoom: 14.151926040649414,
      );
      await controller.animateCamera(CameraUpdate.newCameraPosition(kLake));
      controller.animateCamera(CameraUpdate.newLatLng(geolocation?.coordinates));
      // controller.animateCamera(CameraUpdate.newLatLngBounds(geolocation.bounds, 0));
    } catch (_) {}
  }
}
