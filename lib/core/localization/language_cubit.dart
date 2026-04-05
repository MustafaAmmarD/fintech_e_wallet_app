import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../storage/secure_storage_service.dart';

class LanguageCubit extends Cubit<Locale> {
  final SecureStorageService _storage;

  LanguageCubit(this._storage) : super(const Locale('ar')) {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final savedLang = await _storage.getLanguage();
    if (savedLang != null) {
      emit(Locale(savedLang));
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    final newLocale = Locale(languageCode);
    if (state != newLocale) {
      await _storage.saveLanguage(languageCode);
      emit(newLocale);
    }
  }
}
