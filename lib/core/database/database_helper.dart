import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'database_constants.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, DBConstants.dbName);

    return await openDatabase(
      path,
      version: DBConstants.dbVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Notes Table
    await db.execute('''
      CREATE TABLE ${DBConstants.notesTable} (
        ${DBConstants.noteId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DBConstants.noteTitle} TEXT NOT NULL,
        ${DBConstants.noteBody} TEXT,
        ${DBConstants.noteColorLabel} TEXT,
        ${DBConstants.noteCreatedAt} TEXT NOT NULL,
        ${DBConstants.noteUpdatedAt} TEXT NOT NULL
      )
    ''');

    // Tasks Table
    await db.execute('''
      CREATE TABLE ${DBConstants.tasksTable} (
        ${DBConstants.taskId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DBConstants.taskTitle} TEXT NOT NULL,
        ${DBConstants.taskPriority} TEXT NOT NULL,
        ${DBConstants.taskDueTime} TEXT,
        ${DBConstants.taskIsDone} INTEGER NOT NULL,
        ${DBConstants.taskCreatedAt} TEXT NOT NULL
      )
    ''');

    // Audio Memos Table
    await db.execute('''
      CREATE TABLE ${DBConstants.audioTable} (
        ${DBConstants.audioId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DBConstants.audioDescription} TEXT NOT NULL,
        ${DBConstants.audioFilePath} TEXT NOT NULL,
        ${DBConstants.audioPhotoPath} TEXT,
        ${DBConstants.audioDuration} INTEGER NOT NULL,
        ${DBConstants.audioCreatedAt} TEXT NOT NULL
      )
    ''');

    // Links Table
    await db.execute('''
      CREATE TABLE ${DBConstants.linksTable} (
        ${DBConstants.linkId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DBConstants.linkUrl} TEXT NOT NULL,
        ${DBConstants.linkPlatform} TEXT NOT NULL,
        ${DBConstants.linkGroupId} INTEGER,
        ${DBConstants.linkTitle} TEXT,
        ${DBConstants.linkDescription} TEXT,
        ${DBConstants.linkFaviconUrl} TEXT,
        ${DBConstants.linkCreatedAt} TEXT NOT NULL
      )
    ''');

    // Groups Table
    await db.execute('''
      CREATE TABLE ${DBConstants.groupsTable} (
        ${DBConstants.groupId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DBConstants.groupPlatform} TEXT NOT NULL,
        ${DBConstants.groupName} TEXT NOT NULL,
        ${DBConstants.groupCreatedAt} TEXT NOT NULL
      )
    ''');
  }
}
