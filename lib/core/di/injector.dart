import 'package:get_it/get_it.dart';
import '../database/database_helper.dart';

import '../../features/notes/data/datasources/notes_local_datasource.dart';
import '../../features/notes/data/repositories/notes_repository_impl.dart';
import '../../features/notes/domain/repositories/notes_repository.dart';
import '../../features/notes/domain/usecases/get_all_notes.dart';
import '../../features/notes/domain/usecases/create_note.dart';
import '../../features/notes/domain/usecases/update_note.dart';
import '../../features/notes/domain/usecases/delete_note.dart';
import '../../features/notes/presentation/viewmodels/notes_viewmodel.dart';

import '../../features/tasks/data/datasources/tasks_local_datasource.dart';
import '../../features/tasks/data/repositories/tasks_repository_impl.dart';
import '../../features/tasks/domain/repositories/tasks_repository.dart';
import '../../features/tasks/domain/usecases/get_all_tasks.dart';
import '../../features/tasks/domain/usecases/create_task.dart';
import '../../features/tasks/domain/usecases/toggle_task.dart';
import '../../features/tasks/domain/usecases/delete_task.dart';
import '../../features/tasks/presentation/viewmodels/tasks_viewmodel.dart';

import '../../features/audio/data/datasources/audio_local_datasource.dart';
import '../../features/audio/data/repositories/audio_repository_impl.dart';
import '../../features/audio/domain/repositories/audio_repository.dart';
import '../../features/audio/domain/usecases/get_all_audio_memos.dart';
import '../../features/audio/domain/usecases/save_audio_memo.dart';
import '../../features/audio/domain/usecases/delete_audio_memo.dart';
import '../../features/audio/presentation/viewmodels/audio_viewmodel.dart';

import '../../features/links/data/datasources/links_local_datasource.dart';
import '../../features/links/data/repositories/links_repository_impl.dart';
import '../../features/links/domain/repositories/links_repository.dart';
import '../../features/links/domain/usecases/get_links_by_platform.dart';
import '../../features/links/domain/usecases/get_links_by_group.dart';
import '../../features/links/domain/usecases/save_link.dart';
import '../../features/links/domain/usecases/delete_link.dart';
import '../../features/links/domain/usecases/create_group.dart';
import '../../features/links/domain/usecases/get_groups_by_platform.dart';
import '../../features/links/presentation/viewmodels/links_viewmodel.dart';

import '../../features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';

final getIt = GetIt.instance;

Future<void> setupInjector() async {
  // --- Core ---
  getIt.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper());

  // --- Notes ---
  getIt.registerLazySingleton<NotesLocalDatasource>(
    () => NotesLocalDatasource(getIt<DatabaseHelper>()));
  getIt.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(getIt<NotesLocalDatasource>()));
  getIt.registerFactory(() => GetAllNotes(getIt<NotesRepository>()));
  getIt.registerFactory(() => CreateNote(getIt<NotesRepository>()));
  getIt.registerFactory(() => UpdateNote(getIt<NotesRepository>()));
  getIt.registerFactory(() => DeleteNote(getIt<NotesRepository>()));
  getIt.registerFactory(() => NotesViewModel(
    getAllNotes: getIt<GetAllNotes>(),
    createNoteUseCase: getIt<CreateNote>(),
    updateNoteUseCase: getIt<UpdateNote>(),
    deleteNoteUseCase: getIt<DeleteNote>(),
  ));

  // --- Tasks ---
  getIt.registerLazySingleton<TasksLocalDatasource>(
    () => TasksLocalDatasource(getIt<DatabaseHelper>()));
  getIt.registerLazySingleton<TasksRepository>(
    () => TasksRepositoryImpl(getIt<TasksLocalDatasource>()));
  getIt.registerFactory(() => GetAllTasks(getIt<TasksRepository>()));
  getIt.registerFactory(() => CreateTask(getIt<TasksRepository>()));
  getIt.registerFactory(() => ToggleTask(getIt<TasksRepository>()));
  getIt.registerFactory(() => DeleteTask(getIt<TasksRepository>()));
  getIt.registerFactory(() => TasksViewModel(
    getAllTasksUseCase: getIt<GetAllTasks>(),
    createTaskUseCase: getIt<CreateTask>(),
    toggleTaskUseCase: getIt<ToggleTask>(),
    deleteTaskUseCase: getIt<DeleteTask>(),
  ));

  // --- Audio ---
  getIt.registerLazySingleton<AudioLocalDatasource>(
    () => AudioLocalDatasource(getIt<DatabaseHelper>()));
  getIt.registerLazySingleton<AudioRepository>(
    () => AudioRepositoryImpl(getIt<AudioLocalDatasource>()));
  getIt.registerFactory(() => GetAllAudioMemos(getIt<AudioRepository>()));
  getIt.registerFactory(() => SaveAudioMemo(getIt<AudioRepository>()));
  getIt.registerFactory(() => DeleteAudioMemo(getIt<AudioRepository>()));
  getIt.registerFactory(() => AudioViewModel(
    getAllMemosUseCase: getIt<GetAllAudioMemos>(),
    saveMemoUseCase: getIt<SaveAudioMemo>(),
    deleteMemoUseCase: getIt<DeleteAudioMemo>(),
  ));

  // --- Links ---
  getIt.registerLazySingleton<LinksLocalDatasource>(
    () => LinksLocalDatasource(getIt<DatabaseHelper>()));
  getIt.registerLazySingleton<LinksRepository>(
    () => LinksRepositoryImpl(getIt<LinksLocalDatasource>()));
  getIt.registerFactory(() => GetLinksByPlatform(getIt<LinksRepository>()));
  getIt.registerFactory(() => GetLinksByGroup(getIt<LinksRepository>()));
  getIt.registerFactory(() => SaveLink(getIt<LinksRepository>()));
  getIt.registerFactory(() => DeleteLink(getIt<LinksRepository>()));
  getIt.registerFactory(() => CreateGroup(getIt<LinksRepository>()));
  getIt.registerFactory(() => GetGroupsByPlatform(getIt<LinksRepository>()));
  getIt.registerFactory(() => LinksViewModel(
    getLinksByPlatformUseCase: getIt<GetLinksByPlatform>(),
    getLinksByGroupUseCase: getIt<GetLinksByGroup>(),
    saveLinkUseCase: getIt<SaveLink>(),
    deleteLinkUseCase: getIt<DeleteLink>(),
    createGroupUseCase: getIt<CreateGroup>(),
    getGroupsByPlatformUseCase: getIt<GetGroupsByPlatform>(),
  ));

  // --- Dashboard ---
  getIt.registerFactory(() => DashboardViewModel(
    getAllNotesUseCase: getIt<GetAllNotes>(),
    getAllTasksUseCase: getIt<GetAllTasks>(),
  ));
}
