part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}
final class HomeLoading extends HomeState {}
final class HomeSuccess extends HomeState {
  final Map<String, dynamic> profile;

  HomeSuccess({required this.profile});
}
final class HomeFailure extends HomeState {
  final String errMessage;

  HomeFailure({required this.errMessage});
}



class HomeUploadAvatarLoading extends HomeState {}
class HomeUploadAvatarSuccess extends HomeState {
  final String avatarUrl;
  HomeUploadAvatarSuccess(this.avatarUrl);
}
class HomeUploadAvatarError extends HomeState {
  final String error;
  HomeUploadAvatarError(this.error);
}