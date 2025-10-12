import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/data/remote/services/events_service.dart';
import 'package:hr_wazen/features/events/data/remote/source/events_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: EventsSource)
class EventsSourceImpl implements EventsSource {
  EventsSourceImpl(this._eventsService);

  final EventsService _eventsService;

  @override
  Future<ApiResponse<List<EventsModel>>> getNewsList() {
    return _eventsService.getNewsList();
  }

  @override
  Future<ApiResponse<dynamic>> setSeeNews(Map<String, String> id
  ) {
    return _eventsService.setSeeNews(id);
  }
}
