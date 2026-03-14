import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  final bool medicationReminders;
  final bool appUpdates;

  SettingsState({
    this.medicationReminders = true,
    this.appUpdates = true,
  });

  SettingsState copyWith({
    bool? medicationReminders,
    bool? appUpdates,
  }) {
    return SettingsState(
      medicationReminders: medicationReminders ?? this.medicationReminders,
      appUpdates: appUpdates ?? this.appUpdates,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  final SharedPreferences _prefs;
  static const String _remindersKey = 'settings_reminders';
  static const String _updatesKey = 'settings_updates';

  SettingsCubit(this._prefs) : super(SettingsState()) {
    _loadSettings();
  }

  void _loadSettings() {
    final reminders = _prefs.getBool(_remindersKey) ?? true;
    final updates = _prefs.getBool(_updatesKey) ?? true;
    emit(SettingsState(
      medicationReminders: reminders,
      appUpdates: updates,
    ));
  }

  Future<void> toggleMedicationReminders(bool value) async {
    await _prefs.setBool(_remindersKey, value);
    emit(state.copyWith(medicationReminders: value));
  }

  Future<void> toggleAppUpdates(bool value) async {
    await _prefs.setBool(_updatesKey, value);
    emit(state.copyWith(appUpdates: value));
  }
}
