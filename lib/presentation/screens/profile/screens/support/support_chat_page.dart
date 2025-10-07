import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/presentation/bloc/support/thread_bloc.dart';
import 'package:ethub/presentation/screens/profile/screens/support/widgets/new_chat_button.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'widgets/support_chat_bubble.dart';
import '../../../../widgets/custom_arrow_icon.dart';

class SupportChatPage extends StatefulWidget {
  const SupportChatPage({super.key});

  @override
  State<SupportChatPage> createState() => _SupportChatPageState();
}

class _SupportChatPageState extends State<SupportChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  File? selectedFile;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    context.read<ThreadBloc>().add(LoadThread());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        title: Text(
          "Support",
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            color: context.colors.primary,
            fontSize: 22.sp,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(10),
          child: CustomArrowIcon(
            icon: "assets/icons/arrow_left.svg",
            onTap: () => context.pop(),

          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: NewChatButton(
              onTap: () {
                context.pushReplacement("/support_select_category");
              },
            ),
          ),
        ],
      ),
      body: BlocConsumer<ThreadBloc, ThreadState>(
        listener: (context, state) {
          if (state is AttachmentUploaded) {
            final text = _messageController.text.trim();
            if (text.isNotEmpty || state.attachmentId != null) {
              final threadState = context.read<ThreadBloc>().state;
              if (threadState is ThreadLoaded) {
                final threadId = threadState.thread["id"];
                context.read<ThreadBloc>().add(
                  SendMessage(
                    threadId: threadId,
                    body: text.isNotEmpty ? text : "📎 Attachment",
                    attachmentId: state.attachmentId,
                    attachmentUrl: state.attachmentUrl,
                  ),
                );
              }
              _messageController.clear();
              setState(() => selectedFile = null);
            }
          }

          if (state is ThreadError) {
            if (state.error.contains("Thread not found")) {
              Future.microtask(() {
                context.pushReplacement("/support_select_category");
              });
            } else {
              CustomSnacbar.show(
                context,
                text: state.error,
                isError: true,
              );
            }
          }

          if (state is MessageSent) {
            CustomSnacbar.show(
              context,
              text: "New Message sent!",
            );
          }

          if (state is ThreadLoaded) {
            final thread = state.thread;
            if (thread['id'] == null ||
                thread['id'] == 0 ||
                thread['category'] == null ||
                thread['category'].toString().isEmpty) {
              Future.microtask(() {
                context.pushReplacement("/support_select_category");
              });
            }
          }
        },
        builder: (context, state) {
          if (state is ThreadLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state is ThreadLoaded) {
            final messages = state.messages;
            final currentUserId = int.tryParse(MySharedPreferences.getUserId().toString());
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (_scrollController.hasClients) {
                _scrollController.animateTo(
                  _scrollController.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                );
              }
            });

            if (messages.isEmpty) {
              return const Center(child: Text("No messages yet"));
            }
            return ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final senderId = message["sender_id"];
                final body = message["body"] ?? "";
                final raw = message["created_datetime"];
                final dateTime = DateTime.parse(raw);
                final formatted = DateFormat("HH:mm").format(dateTime);
                final isMine = senderId == currentUserId;

                return ChatBubble(
                  text: body,
                  time: formatted,
                  isMine: isMine,
                  attachmentUrl: message["attachment_url"],
                );
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: _buildMessageInput(context),
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        bottom: MediaQuery.of(context).viewInsets.bottom > 0
            ? MediaQuery.of(context).viewInsets.bottom + 16.h
            : 30.h,
        top: selectedFile != null ? 60.h : 16.h,
      ),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        border: Border(
          top: BorderSide(color: context.colors.greyShade, width: 1),
        ),
      ),
      child: SafeArea(
        child: Row(
          spacing: 12.w,
          crossAxisAlignment: _messageController.text.isEmpty
             ? CrossAxisAlignment.center
             : CrossAxisAlignment.end,
          children: [

            // textfield:
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    constraints: BoxConstraints(
                      minHeight: 48.h,
                      maxHeight: 120.h,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.greyShade,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 5,
                      textAlignVertical: TextAlignVertical.center,
                      style: GoogleFonts.urbanist(
                        fontSize: 18.sp,
                        color: context.colors.primary,
                      ),
                      decoration: InputDecoration(
                        hintText: "Write a message...",
                        hintStyle: GoogleFonts.urbanist(
                          fontSize: 16.sp,
                          color: context.colors.grey500,
                        ),
                        border: InputBorder.none,
                        prefixIcon: GestureDetector(
                          onTap: _pickMedia,
                          child: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: SvgPicture.asset(
                              "assets/icons/attachment.svg",
                              colorFilter: ColorFilter.mode(
                                context.colors.greyScale600,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.h,
                          horizontal: 0,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),

                  if (selectedFile != null)
                    Positioned(
                      top: -48.h,
                      left: 15.w,
                      child: GestureDetector(
                        onTap: () {
                          setState(() => selectedFile = null
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(27),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 60.w,
                                height: 55.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: context.colors.onPrimary,
                                  border: Border.all(
                                    color: context.colors.primary,
                                    width: 1.w,
                                  ),
                                ),
                                child: selectedFile!.path.endsWith(".mp4")
                                    ? Icon(
                                  Icons.videocam,
                                  color: context.colors.primary,
                                  size: 24.sp,
                                )
                                    : ClipRRect(
                                  borderRadius: BorderRadius.circular(6.r),
                                  child: Image.file(
                                    selectedFile!,
                                    width: 60.w,
                                    height: 55.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -6.h,
                                right: -6.w,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() => selectedFile = null
                                    );
                                  },
                                  child: Container(
                                    width: 20.w,
                                    height: 20.h,
                                    decoration: BoxDecoration(
                                      color: context.colors.primary,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 1.w,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withAlpha(51),
                                          blurRadius: 2,
                                          offset: Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // send_button:
            GestureDetector(
              onTap: () {
                // final text = _messageController.text.trim();
                // if (text.isNotEmpty) {
                //   final threadState  = context.read<ThreadBloc>().state;
                //   if (threadState is ThreadLoaded) {
                //     final threadId = threadState.thread["id"];
                //     context.read<ThreadBloc>().add(SendMessage(threadId: threadId, body: text));
                //   }
                //   _messageController.clear();
                //   LogService.w("Sent: $text");
                // }
                final text = _messageController.text.trim();

                if (text.isEmpty && selectedFile == null) return;

                final threadState = context.read<ThreadBloc>().state;
                if (threadState is ThreadLoaded) {
                  final threadId = threadState.thread["id"];

                  if (selectedFile != null) {
                    context.read<ThreadBloc>().add(
                      UploadAttachment(file: selectedFile!, body: text),
                    );
                  } else {
                    context.read<ThreadBloc>().add(
                      SendMessage(threadId: threadId, body: text),
                    );
                  }
                }

                _messageController.clear();
                setState(() => selectedFile = null);
              },
              child: Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.send_rounded,
                  color: context.colors.onPrimary,
                  size: 22.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> _pickMedia() async {
    final XFile? file = await picker.pickMedia();

    if (file != null) {
      final fileSize = await file.length();
      final sizeInMb = fileSize / (1024 * 1024);

      if (sizeInMb > 100) {
        CustomSnacbar.show(
          context,
          text: "File size must be less than 100 MB",
          isError: true,
        );
        return;
      }
      setState(() {
        selectedFile = File(file.path);
      });
    }
  }
}

