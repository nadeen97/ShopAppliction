import 'package:flutter_bloc/flutter_bloc.dart';
class LanguageCubit extends Cubit<int>{
  LanguageCubit():super(0);
  void selectLanguage(int index){
    emit(index);
  }
}