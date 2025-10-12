import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';

abstract class EventsSource {
  Future<ApiResponse<List<EventsModel>>> getNewsList();

  Future<ApiResponse<dynamic>> setSeeNews(Map<String, String> id,
  );
}
