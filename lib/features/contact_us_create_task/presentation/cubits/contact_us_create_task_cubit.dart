import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/contact_us_create_task/presentation/cubits/contact_us_create_task_state.dart';


class ContactUsCreateTaskCubit extends Cubit<ContactUsCreateTaskState> {
  ContactUsCreateTaskCubit() : super(const ContactUsCreateTaskState.initial());
}
