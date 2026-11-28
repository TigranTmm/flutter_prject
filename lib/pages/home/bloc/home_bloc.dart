import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/applications_repository.dart';
import '../../../models/application_item.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ApplicationsRepository repository;

  HomeBloc(this.repository)
      : super(const HomeInitial()) {
    on<LoadApplicationsEvent>(_onLoadApplications);
  }

  Future<void> _onLoadApplications(
      LoadApplicationsEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(const HomeLoading());

    try {
      final applications =
      await repository.fetchApplications();

      emit(HomeLoaded(applications));
    } catch (e) {
      debugPrint('Ошибка загрузки данных: $e');

      emit(
        const HomeError(
          'Не удалось загрузить данные',
        ),
      );
    }
  }
}