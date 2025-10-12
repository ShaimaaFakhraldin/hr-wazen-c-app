import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/contact/presentation/cubits/contact_us_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit() : super(const ContactUsState.initial());
}
