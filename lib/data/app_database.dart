import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'app_database.g.dart';

// Описание таблицы
@DataClassName('ApplicationRow')
class Applications extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text()();

  TextColumn get shortDescription => text()();

  TextColumn get fullDescription => text()();

  TextColumn get imagePath => text()();

  TextColumn get iconName => text()();
}

// База данных
@lazySingleton
@DriftDatabase(tables: [Applications])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
    driftDatabase(
      name: 'applications_db',
    ),
  );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      // Создание таблиц
      await m.createAll();

      // Первоначальное заполнение базы данных
      await batch((batch) {
        batch.insertAll(applications, [
          ApplicationsCompanion.insert(
            title: 'Настольные приложения',
            shortDescription:
            'Программы для персональных компьютеров',
            fullDescription:
            'Настольные приложения устанавливаются '
                'и запускаются непосредственно '
                'на персональном компьютере.',
            imagePath: 'assets/images/desktop.jpg',
            iconName: 'desktop',
          ),

          ApplicationsCompanion.insert(
            title: 'Мобильные приложения',
            shortDescription:
            'Приложения для смартфонов и планшетов',
            fullDescription:
            'Мобильные приложения предназначены '
                'для работы на смартфонах, планшетах '
                'и других мобильных устройствах.',
            imagePath: 'assets/images/mobile.webp',
            iconName: 'mobile',
          ),

          ApplicationsCompanion.insert(
            title: 'Web-приложения',
            shortDescription:
            'Приложения, работающие через браузер',
            fullDescription:
            'Web-приложения запускаются в браузере '
                'и используют веб-технологии '
                'для взаимодействия с пользователем.',
            imagePath: 'assets/images/web.jpg',
            iconName: 'web',
          ),

          ApplicationsCompanion.insert(
            title: 'Консольные приложения',
            shortDescription:
            'Программы с интерфейсом командной строки',
            fullDescription:
            'Консольные приложения взаимодействуют '
                'с пользователем с помощью командной строки.',
            imagePath: 'assets/images/console.jpeg',
            iconName: 'console',
          ),

          ApplicationsCompanion.insert(
            title: 'Серверные приложения',
            shortDescription:
            'Программы, выполняющиеся на сервере',
            fullDescription:
            'Серверные приложения выполняются '
                'на сервере и предоставляют данные '
                'или сервисы другим приложениям.',
            imagePath: 'assets/images/server.jpeg',
            iconName: 'server',
          ),
        ]);
      });
    },
  );
}
