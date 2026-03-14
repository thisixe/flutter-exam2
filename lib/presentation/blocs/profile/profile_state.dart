import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_profile.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserProfile profile;
  final bool isEditing;

  const ProfileLoaded({required this.profile, this.isEditing = false});

  @override
  List<Object?> get props => [profile, isEditing];
}

class ProfileError extends ProfileState {
  final String message;
  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
