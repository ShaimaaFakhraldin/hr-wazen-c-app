import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_us_create_task_state.dart';

part 'contact_us_create_task_cubit.freezed.dart';

class ContactUsCreateTaskCubit extends Cubit<ContactUsCreateTaskState> {
  ContactUsCreateTaskCubit() : super(const ContactUsCreateTaskState.initial());
}
