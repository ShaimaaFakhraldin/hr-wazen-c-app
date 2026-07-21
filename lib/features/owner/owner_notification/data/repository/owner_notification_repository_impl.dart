import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/remote/source/owner_notification_source.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/repository/owner_notification_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OwnerNotificationRepository)
class OwnerNotificationRepositoryImpl implements OwnerNotificationRepository {
  OwnerNotificationRepositoryImpl(this._ownerNotificationSource);

  final OwnerNotificationSource _ownerNotificationSource;

  @override
  Future<Either<AppExceptions, ApiResponse<List<OwnerNotificationModel>>>>
  getOwnerNotifications() async {
    try {
      final response = await _ownerNotificationSource.getOwnerNotifications();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> markAsSeen(
    String id,
  ) async {
    try {
      final response = await _ownerNotificationSource.markAsSeen(id);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> markAllAsSeen(
    List<String> ids,
  ) async {
    try {
      final response = await _ownerNotificationSource.markAllAsSeen(ids);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
