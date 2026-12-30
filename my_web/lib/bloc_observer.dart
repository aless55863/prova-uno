


import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';


class MyBlocObserver extends BlocObserver {


 
  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    log('onError -- ${bloc.runtimeType}, $error');
    super.onError(bloc, error, stackTrace);
  }



}



