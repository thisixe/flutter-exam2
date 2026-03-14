import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/user_repository.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final UserRepository _repository;
  final AuthRepository _authRepository;

  ProfileCubit(this._repository, this._authRepository) : super(ProfileLoading());

  Future<void> loadProfile() async {
    try {
      emit(ProfileLoading());
      final user = await _authRepository.getCurrentUser();
      if (user == null) {
        emit(ProfileError('User not logged in'));
        return;
      }
      final profile = await _repository.getUserProfile(user.id);
      emit(ProfileLoaded(profile: profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  void toggleEditing() {
    if (state is ProfileLoaded) {
      final current = state as ProfileLoaded;
      emit(ProfileLoaded(
        profile: current.profile,
        isEditing: !current.isEditing,
      ));
    }
  }

  Future<void> updateName(String name) async {
    final user = await _authRepository.getCurrentUser();
    if (user != null) {
      await _repository.updateName(user.id, name);
      await loadProfile();
    }
  }

  Future<void> addAllergy(String allergy) async {
    if (allergy.trim().isEmpty) return;
    final user = await _authRepository.getCurrentUser();
    if (user != null) {
      await _repository.addAllergy(user.id, allergy.trim());
      await loadProfile();
    }
  }

  Future<void> removeAllergy(String allergy) async {
    final user = await _authRepository.getCurrentUser();
    if (user != null) {
      await _repository.removeAllergy(user.id, allergy);
      await loadProfile();
    }
  }
}
