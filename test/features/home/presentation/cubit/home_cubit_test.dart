import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shaher_website/features/home/presentation/cubit/home_cubit.dart';
import 'package:shaher_website/features/home/presentation/cubit/home_state.dart';

void main() {
  group('HomeCubit', () {
    late HomeCubit homeCubit;

    setUp(() {
      homeCubit = HomeCubit();
    });

    tearDown(() {
      homeCubit.close();
    });

    test('initial state should be HomeState', () {
      expect(homeCubit.state, const HomeState());
    });

    blocTest<HomeCubit, HomeState>(
      'emits [HomeState(selectedTab: 1)] when selectTab is called',
      build: () => homeCubit,
      act: (cubit) => cubit.selectTab(1),
      expect: () => [const HomeState(selectedTab: 1)],
    );

    blocTest<HomeCubit, HomeState>(
      'emits [HomeState(tappedProjectIndex: 2)] when tapProject is called',
      build: () => homeCubit,
      act: (cubit) => cubit.tapProject(2),
      expect: () => [const HomeState(tappedProjectIndex: 2)],
    );

    blocTest<HomeCubit, HomeState>(
      'emits [HomeState(projectData: {"title": "Test"})] when setProjectData is called',
      build: () => homeCubit,
      act: (cubit) => cubit.setProjectData({"title": "Test"}),
      expect: () => [const HomeState(projectData: {"title": "Test"})],
    );
  });
}
