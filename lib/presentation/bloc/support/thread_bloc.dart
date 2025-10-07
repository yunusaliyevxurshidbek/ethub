import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/domain/repository/support_repository.dart';
import '../../../core/utils/my_shared_preferences.dart';
part 'thread_event.dart';
part 'thread_state.dart';

class ThreadBloc extends Bloc<ThreadEvent, ThreadState> {
  final SupportRepository repository;

  ThreadBloc(this.repository) : super(ThreadInitial()) {

    // load_messages:
    on<LoadThread>((event, emit) async {
      emit(ThreadLoading());
      try {
        final data = await repository.getThread();
        final thread = data['thread'];
        final messages = data['messages'] ?? [];

        if (thread == null || thread['id'] == null || thread['id'] == 0) {
          emit(const ThreadError("Thread not found"));
        } else {
          emit(ThreadLoaded(thread: thread, messages: messages));
        }
      } catch (e) {
        if (e is DioException && e.response?.statusCode == 404) {
          emit(const ThreadError("Thread not found"));
        } else {
          emit(ThreadError(e.toString()));
        }
      }
    });

    // create_thread:
    on<CreateThread>((event, emit) async {
      emit(ThreadLoading());
      try {
        final data = await repository.createThread(
          category: event.category,
          body: event.body,
          attachmentId: event.attachmentId,
        );
        emit(ThreadCreated(data));
      } catch(e) {
        emit(ThreadError(e.toString()));
      }
    });

    // send_new_message:
    on<SendMessage>((event, emit) async {
      try {
        final data = await repository.sendMessage(
          threadId: event.threadId,
          body: event.body,
          attachmentId: event.attachmentId,
        );
        final currentUserId = MySharedPreferences.getUserId();
        data["sender_id"] = int.tryParse(currentUserId.toString());

        if (event.attachmentUrl != null) {
          data["attachment_url"] = event.attachmentUrl;
        }

        if (state is ThreadLoaded) {
          final currentState = state as ThreadLoaded;
          final updatedMessages = List<dynamic>.from(currentState.messages);
          updatedMessages.add(data);
          emit(ThreadLoaded(
            thread: currentState.thread,
            messages: updatedMessages,
          ));
        } else {
          emit(MessageSent(data));
        }

      } catch(e) {
        emit(ThreadError(e.toString()));
      }
    });

    // upload_image_video:
    on<UploadAttachment>((event, emit) async {
      try {
        final fileName = event.file.path.split("/").last;
        final formData = FormData.fromMap({
          "file": await MultipartFile.fromFile(event.file.path, filename: fileName),
          "name": fileName,
        });

        final response = await repository.apiService.dio.post("/file/", data: formData);
        final data = response.data as Map<String, dynamic>;
        final attachmentId = data['id'];
        final attachmentUrl = data["file"];

        if (state is ThreadLoaded) {
          final currentState = state as ThreadLoaded;
          final threadId = currentState.thread['id'];

          add(SendMessage(
            threadId: threadId,
            body: event.body.isNotEmpty ? event.body : "Attachment",
            attachmentId: attachmentId,
            attachmentUrl: attachmentUrl,
          ));
        }
      } catch (e) {
        emit(ThreadError("Attachment upload failed: $e"));
      }
    });

  }
}
