part of 'thread_bloc.dart';

class ThreadState extends Equatable {
  const ThreadState();

  @override
  List<Object?> get props => [];
}

class ThreadInitial extends ThreadState {}

class ThreadLoading extends ThreadState {}

class ThreadLoaded extends ThreadState {
  final Map<String, dynamic> thread;
  final List<dynamic> messages;

  const ThreadLoaded({required this.thread, required this.messages});

  @override
  List<Object?> get props => [thread, messages];
}

class ThreadCreated extends ThreadState {
  final Map<String, dynamic> thread;

  const ThreadCreated(this.thread);

  @override
  List<Object?> get props => [thread];
}

class MessageSent extends ThreadState {
  final Map<String, dynamic> message;

  const MessageSent(this.message);

  @override
  List<Object?> get props => [message];
}

class AttachmentUploaded extends ThreadState {
  final int attachmentId;
  final String attachmentUrl;

  const AttachmentUploaded({
    required this.attachmentId,
    required this.attachmentUrl,
  });

  @override
  List<Object?> get props => [attachmentId, attachmentUrl];
}


class ThreadError extends ThreadState {
  final String error;

  const ThreadError(this.error);

  @override
  List<Object?> get props => [error];
}
