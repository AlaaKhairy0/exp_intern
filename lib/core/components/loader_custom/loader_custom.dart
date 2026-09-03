
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../generated/assets.dart';
import '../../cubits/loading_cubit/loading_cubit.dart';
import '../custom_image/custom_image.dart';

class Loader extends StatelessWidget {
  final Loading loading;
  final Widget? loader;
  const Loader({super.key,  required this.loading, this.loader});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Loading, LoadingState>(
      bloc: loading,
      builder: (context, state) {
        if (state is LoadingChange) {
          return state.loading!
              ? WillPopScope(
                  child: loader == null ? const LoaderItem() : loader!,
                  onWillPop: () async {
                    loading.hide;
                    return true;
                  },
                )
              : const SizedBox();
        } else {
          return const SizedBox();
        }
      },
    );
  }
}

class LoaderItem extends StatelessWidget {
  const LoaderItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.1),
      ),
      child: Center(
            child: CircularProgressIndicator()
            // CustomImage(assetImg: Assets.imgSpinningEnayaLogo,height: 80.h,),
      ),
    );
  }
}
