part of 'thread_bloc.dart';

abstract class ThreadEvent extends Equatable {
  const ThreadEvent();

  @override
  List<Object?> get props => [];
}

class LoadThread extends ThreadEvent {}

class CreateThread extends ThreadEvent {
  final String category;
  final String body;
  final int? attachmentId;

  const CreateThread({
    required this.category,
    required this.body,
    this.attachmentId,
});

  @override
  List<Object?> get props => [category, body, attachmentId];
}

class SendMessage extends ThreadEvent {
  final int threadId;
  final String body;
  final int? attachmentId;
  final String? attachmentUrl;

  const SendMessage({
    required this.threadId,
    required this.body,
    this.attachmentId,
    this.attachmentUrl,
  });

  @override
  List<Object?> get props => [threadId, body, attachmentId ?? "", attachmentUrl ?? ""];
}

class UploadAttachment extends ThreadEvent {
  final File file;
  final String body;

  const UploadAttachment({
    required this.file,
    required this.body,
  });

  @override
  List<Object?> get props => [file, body];
}
