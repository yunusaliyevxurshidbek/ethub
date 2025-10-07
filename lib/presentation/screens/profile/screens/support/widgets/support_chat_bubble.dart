import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'full_screen_image.dart';
import 'full_screen_video_player.dart';

class ChatBubble extends StatelessWidget {
  final String? text;
  final bool isMine;
  final String time;
  final String? attachmentUrl;

  const ChatBubble({
    super.key,
    required this.isMine,
    this.text,
    this.attachmentUrl, required this.time,
  });

  bool get isImage => attachmentUrl != null &&
          (attachmentUrl!.endsWith(".jpg") ||
              attachmentUrl!.endsWith(".jpeg") ||
              attachmentUrl!.endsWith(".png") ||
              attachmentUrl!.endsWith(".gif"));

  bool get isVideo =>
      attachmentUrl != null &&
          (attachmentUrl!.endsWith(".mp4") || attachmentUrl!.endsWith(".mov"));

  @override
  Widget build(BuildContext context) {
    return Align(
    alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
    child: IntrinsicWidth(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        constraints: BoxConstraints(maxWidth: 280.w),
        decoration: BoxDecoration(
          color: isMine ? context.colors.primary : context.colors.greyShade,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
            bottomLeft: Radius.circular(isMine ? 16.r : 0),
            bottomRight: Radius.circular(isMine ? 0 : 16.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (attachmentUrl != null) ...[
              if (isImage)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FullscreenImage(url: attachmentUrl!),
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      attachmentUrl!,
                      fit: BoxFit.cover,
                      width: 200.w,
                      height: 200.w,
                    ),
                  ),
                ),

              if (isVideo)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SimpleVideoPlayer(url: attachmentUrl!),
                      ),
                    );
                  },
                  child: Container(
                    width: 200.w,
                    height: 200.h,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.play_circle_fill,
                        color: isMine
                            ? context.colors.onPrimary
                            : context.colors.primary,
                        size: 48.sp,
                      ),
                    ),
                  ),
                ),

              if (text != null && text!.isNotEmpty) SizedBox(height: 6.h),
            ],
            if (text != null && text!.isNotEmpty)
              Text(
                text!,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                  color: isMine
                      ? context.colors.onPrimary
                      : context.colors.primary,
                ),
              ),
            SizedBox(height: 4.h),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                time,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                  color: isMine
                      ? context.colors.onPrimary.withAlpha(204)
                      : context.colors.primary.withAlpha(153),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    );

  }
}

