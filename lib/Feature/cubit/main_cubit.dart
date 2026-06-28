import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:meta/meta.dart';
part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitial());

  Locale locale = Locale(
    sl<Prefs>().getString('language_code') ?? 'en',
  );
  void changeLanguage(String languageCode) {
      print("Language Changed To: $languageCode");
    sl<Prefs>().setString('language_code', languageCode);

    locale = Locale(languageCode);

    emit(ChangeLanguageState());
  }
}
