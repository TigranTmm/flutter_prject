import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/application_item.dart';
import 'app_database.dart';

@lazySingleton
class ApplicationsRepository {
  final AppDatabase _db;

  ApplicationsRepository(this._db);

  Future<List<ApplicationItem>> fetchApplications() async {
    final List<ApplicationRow> rows =
    await (_db.select(_db.applications)
      ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();

    return rows.map((row) {
      return ApplicationItem(
        id: row.id,
        title: row.title,
        shortDescription: row.shortDescription,
        fullDescription: row.fullDescription,
        imagePath: row.imagePath,
        iconName: row.iconName,
      );
    }).toList();
  }
}
