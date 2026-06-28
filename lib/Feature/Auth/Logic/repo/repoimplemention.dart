import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:hossam_templete_for_apps/Core/errors/Failure.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/models/LoginRequestModel.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/models/LoginResponseModel.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/models/RegisterRequestModel.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/models/RegisterResponseModel.dart';
import 'package:hossam_templete_for_apps/Feature/Auth/Logic/repo/repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Repoimplemention implements Repo {
  final SupabaseClient subabase;

  Repoimplemention({required this.subabase});

  @override
  Future<Either<Failure, LoginResponseModels>> login({
    required LoginRequestModels loginRequestModel,
  }) async {
    try {
      final response = await subabase.auth.signInWithPassword(
        email: loginRequestModel.email ?? '',
        password: loginRequestModel.password ?? '',
      );

      final loginResponse = LoginResponseModels(
        token: response.session?.accessToken,
        email: response.user?.email,
        name: response.user?.userMetadata?['name']?.toString(),
        phone: response.user?.phone,
        role: response.user?.userMetadata?['role']?.toString(),
      );

      return Right(loginResponse);
    } on AuthException catch (e) {
      return Left(ServerFailure(errMessage: e.message));
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioExcepiton(e));
    } catch (e) {
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, RegisterResponseModels>> register({
    required RegisterRequestModels registerRequestModel,
  }) async {
    try {
      final response = await subabase.auth.signUp(
        email: registerRequestModel.email ?? '',
        password: registerRequestModel.password ?? '',
        phone: registerRequestModel.phone,
        data: {
          'name': registerRequestModel.name ?? '',
          'role': registerRequestModel.role ?? 'Student',
        },
      );

      return Right(
        RegisterResponseModels(
          message: response.user != null
              ? 'Account created successfully'
              : 'Please check your email to confirm the account',
        ),
      );
    } on AuthException catch (e) {
      return Left(ServerFailure(errMessage: e.message));
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioExcepiton(e));
    } catch (e) {
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }
}
