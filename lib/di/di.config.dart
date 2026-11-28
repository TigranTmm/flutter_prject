// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_prject/data/app_database.dart' as _i379;
import 'package:flutter_prject/data/applications_repository.dart' as _i50;
import 'package:flutter_prject/pages/home/bloc/home_bloc.dart' as _i566;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i379.AppDatabase>(() => _i379.AppDatabase());
    gh.lazySingleton<_i50.ApplicationsRepository>(
      () => _i50.ApplicationsRepository(gh<_i379.AppDatabase>()),
    );
    gh.factory<_i566.HomeBloc>(
      () => _i566.HomeBloc(gh<_i50.ApplicationsRepository>()),
    );
    return this;
  }
}
