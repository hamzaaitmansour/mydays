class AudioMemo {
  final int? id;
  final String description;
  final String filePath;
  final String? photoPath;
  final int durationSeconds;
  final DateTime createdAt;

  AudioMemo({
    this.id,
    required this.description,
    required this.filePath,
    this.photoPath,
    required this.durationSeconds,
    required this.createdAt,
  });

  AudioMemo copyWith({
    int? id,
    String? description,
    String? filePath,
    String? photoPath,
    int? durationSeconds,
    DateTime? createdAt,
  }) {
    return AudioMemo(
      id: id ?? this.id,
      description: description ?? this.description,
      filePath: filePath ?? this.filePath,
      photoPath: photoPath ?? this.photoPath,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
