import 'package:appagorat/appcore/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'language_state.dart';



class LanguageCubit extends Cubit<LanguageappgeState> {
  LanguageCubit() : super(LanguagechangeInitial());
  Future<void> getsavelanguagecod() async {
 
    final languagecode = await Languagecahed().getlanguagecode();
    emit(Languagechange(languagecode: languagecode));
  }

  Future<void> setlanguagecod(String languagecode) async {


    await Languagecahed().cachelanguagecode(languagecode);
    emit(Languagechange(languagecode: languagecode));
  }
}