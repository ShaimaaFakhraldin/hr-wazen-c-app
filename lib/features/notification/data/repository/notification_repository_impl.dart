import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/data/remote/source/events_source.dart';
import 'package:hr_wazen/features/events/data/repository/events_repository.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/data/remote/source/notification_source.dart';
import 'package:hr_wazen/features/notification/data/repository/notification_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._notificationSource);

  final NotificationSource _notificationSource;

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> setMarkAsSeen(
    String id,
  ) async {
    try {
      final response = await _notificationSource.setMarkAsSeen(id);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> setMarkAllAsSeen(
    List<int> ids,
  ) async {
    try {
      final response = await _notificationSource.setMarkAllAsSeen(ids);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<List<NotificationModel>>>>
  getHrNotifications() async {
    try {
      final response = await _notificationSource.getHrNotifications();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
