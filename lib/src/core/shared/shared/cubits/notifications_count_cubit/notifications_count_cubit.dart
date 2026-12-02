import 'package:bloc/bloc.dart';
part 'notifications_count_state.dart';

class NotificationsCountCubit extends Cubit<NotificationsCountState> {
  NotificationsCountCubit() : super(NotificationsCountState.initial());

  changeStatusNotify(bool value) {
    emit(state.copyWith(isShowNotify: value));
  }
}
