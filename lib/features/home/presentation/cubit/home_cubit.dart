import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void selectTab(int index) {
    emit(state.copyWith(selectedTab: index));
  }

  void tapProject(int index) {
    emit(state.copyWith(tappedProjectIndex: index));
  }

  void setProjectData(Map<String, dynamic> data) {
    emit(state.copyWith(projectData: data));
  }
}
