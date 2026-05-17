import 'package:equatable/equatable.dart';

class HomeState extends Equatable {
  final int selectedTab;
  final int tappedProjectIndex;
  final Map<String, dynamic> projectData;

  const HomeState({
    this.selectedTab = -1,
    this.tappedProjectIndex = -1,
    this.projectData = const {},
  });

  HomeState copyWith({
    int? selectedTab,
    int? tappedProjectIndex,
    Map<String, dynamic>? projectData,
  }) {
    return HomeState(
      selectedTab: selectedTab ?? this.selectedTab,
      tappedProjectIndex: tappedProjectIndex ?? this.tappedProjectIndex,
      projectData: projectData ?? this.projectData,
    );
  }

  @override
  List<Object> get props => [selectedTab, tappedProjectIndex, projectData];
}
