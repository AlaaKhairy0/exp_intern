import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../../address/presentation/cubit/address_cubit.dart';

class SavedAddressesData{
  initData() {
      BlocProvider.of<AddressCubit>(Get.context!).getSavedAddresses();
  }
}