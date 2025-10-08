import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/data/remote/services/timeline_service.dart';
import 'package:hr_wazen/features/timeline/data/remote/source/timeline_source.dart'
    show TimelineSource;
import 'package:injectable/injectable.dart';

@Injectable(as: TimelineSource)
class TimelineSourceImpl implements TimelineSource {
  TimelineSourceImpl(this._timelineService);

  final TimelineService _timelineService;

  @override
  Future<ApiResponse<TimeLineModel>> getTimeLine() {
    return _timelineService.getTimeLine();
  }
}
