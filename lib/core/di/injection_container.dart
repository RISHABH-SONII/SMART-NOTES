import 'package:get_it/get_it.dart';
import '../../features/notes/data/datasources/notes_local_data_source.dart';
import '../../features/notes/data/repositories/notes_repository_impl.dart';
import '../../features/notes/domain/repositories/notes_repository.dart';
import '../../features/notes/domain/usecases/note_usecases.dart';
import '../../features/notes/presentation/cubit/notes_cubit.dart';
import '../database/database_helper.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Cubit
  sl.registerFactory(
    () => NotesCubit(
      getNotes: sl(),
      saveNote: sl(),
      deleteNote: sl(),
      getFavoriteNotes: sl(),
      searchNotes: sl(),
      generateAiSummary: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetNotes(sl()));
  sl.registerLazySingleton(() => SaveNote(sl()));
  sl.registerLazySingleton(() => DeleteNote(sl()));
  sl.registerLazySingleton(() => GetFavoriteNotes(sl()));
  sl.registerLazySingleton(() => SearchNotes(sl()));
  sl.registerLazySingleton(() => GenerateAiSummary());

  // Repository
  sl.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<NotesLocalDataSource>(
    () => NotesLocalDataSourceImpl(dbHelper: sl()),
  );

  // Core
  sl.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper.instance);
}
