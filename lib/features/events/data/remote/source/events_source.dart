import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';

abstract class EventsSource {
  Future<ApiResponse<EventsModel>> getNewsList();

  Future<ApiResponse<dynamic>> setSeeNews(
    String id,
  );
}
