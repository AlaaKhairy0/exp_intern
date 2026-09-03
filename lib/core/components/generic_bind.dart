import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/generic_cubit/generic_cubit.dart';

class GenericBuilder<T> extends StatefulWidget {
  ///[genericCubit]The Gensarhad Cubit instance
  final GenericCubit<T> genericCubit;

  final Widget Function(T) builder;
  const GenericBuilder({super.key, required this.builder, required this.genericCubit});

  @override
  State<GenericBuilder<T>> createState() => _GenericBuilderState<T>();
}

class _GenericBuilderState<T> extends State<GenericBuilder<T>> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GenericCubit<T>, GenericState<T>>(
      bloc: widget.genericCubit,
      listener: (context, state) {},
      builder: (context, state) {
        if (state is GenericUpdate) {
          return widget.builder(state.data as T);
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
