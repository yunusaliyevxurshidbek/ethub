import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/data/model/device_session_model.dart';
import 'package:ethub/presentation/bloc/device_sessions/device_sessions_bloc.dart';
import 'package:ethub/presentation/widgets/custom_arrow_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

import '../../../../../core/helper/device_info.dart';

class DeviceSessionsPage extends StatefulWidget {
  const DeviceSessionsPage({super.key});

  @override
  State<DeviceSessionsPage> createState() => _DeviceSessionsPageState();
}

class _DeviceSessionsPageState extends State<DeviceSessionsPage> {
  String? _currentDeviceId;

  @override
  void initState() {
    super.initState();
    context.read<DeviceSessionsBloc>().add(LoadDeviceSessions());
    _getAndSetCurrentDeviceId();
  }

  Future<void> _getAndSetCurrentDeviceId() async {
    try {
      final meta = await getDeviceMeta();
      if (mounted) {
        setState(() {
          _currentDeviceId = meta.deviceId;
        });
      }
    } catch (e) {
      LogService.e("Device ID error: $e");
    }
  }

  String getDeviceIcon(String deviceType) {
    switch (deviceType.toLowerCase()) {
      case 'web':
        return "assets/icons/smartphone.svg";
      case 'desktop':
        return "assets/icons/desktop.svg";
      case 'laptop':
        return "assets/icons/laptop.svg";
      case 'tablet':
        return "assets/icons/tablet.svg";
      default:
        return "assets/icons/unknown_device.svg";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        title: Text(
          "Active Sessions",
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            fontSize: 22.sp,
            color: context.colors.scrim
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(10),
          child: CustomArrowIcon(icon: "assets/icons/arrow_left.svg", onTap: () => context.pop(context)),
        )
      ),
      body: BlocBuilder<DeviceSessionsBloc, DeviceSessionState>(
        builder: (context, state) {
          if (state is DeviceSessionLoading || _currentDeviceId == null) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            );
          }
          if (state is DeviceSessionLoaded) {
            final sessions = state.sessions;
            DeviceSessionModel? currentSession;
            final otherSessions = <DeviceSessionModel>[];

            for (var session in sessions) {
              if (session.deviceId == _currentDeviceId) {
                currentSession = session;
              } else {
                otherSessions.add(session);
              }
            }


            if (sessions.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.devices_other, size: 80, color: Colors.grey.shade400),
                    SizedBox(height: 16.h),
                    Text(
                      "No active sessions found",
                      style: GoogleFonts.urbanist(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),

                  if (currentSession != null) ...[
                    Text(
                      "This Device",
                      style: GoogleFonts.urbanist(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _SimpleDeviceCard(
                      device: currentSession,
                      isCurrent: true,
                      onRemove: () {},
                      getIcon: getDeviceIcon,
                    ),
                    SizedBox(height: 24.h),
                  ],

                  if (otherSessions.isNotEmpty) ...[
                    Row(
                      children: [
                        Text(
                          "Other Devices",
                          style: GoogleFonts.urbanist(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            otherSessions.length.toString(),
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    ...otherSessions.map((device) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: _SimpleDeviceCard(
                        device: device,
                        isCurrent: false,
                        onRemove: () {
                          _showLogoutConfirmation(context, device);
                        },
                        getIcon: getDeviceIcon,
                      ),
                    )),
                  ]
                ],
              ),
            );
          } else if (state is DeviceSessionError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
                  SizedBox(height: 16.h),
                  Text(
                    "Failed to load sessions",
                    style: GoogleFonts.urbanist(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  ElevatedButton(
                    onPressed: () {
                      // Retry loading sessions
                      context.read<DeviceSessionsBloc>().add(LoadDeviceSessions());
                    },
                    child: Text("Try Again"),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context, DeviceSessionModel device) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: context.colors.onPrimary,
          title: Text("Logout from device?"),
          content: Text("Are you sure you want to logout from ${device.name}?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                LogService.i(device.deviceId);
                context.read<DeviceSessionsBloc>().add(
                  LogoutFromDevice(device.id.toString()),
                );
              },
              child: Text(
                "Logout",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SimpleDeviceCard extends StatelessWidget {
  final DeviceSessionModel device;
  final bool isCurrent;
  final VoidCallback onRemove;
  final String Function(String) getIcon;

  const _SimpleDeviceCard({
    required this.device,
    required this.isCurrent,
    required this.onRemove,
    required this.getIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.greyShade,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
            width: 1,
            color: isCurrent
                ? context.colors.blue
                : context.colors.grey400!,
        )
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: isCurrent
                    ? Colors.blue.shade50
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: SvgPicture.asset(
                getIcon(device.deviceType),
                width: 24.w,
                height: 24.h,
                colorFilter: ColorFilter.mode(
                  isCurrent
                      ? Colors.blue.shade600
                      : Colors.grey,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        device.name,
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      if (isCurrent) ...[
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            "Current",
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.green.shade800,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "${device.os} • v${device.appVersion}",
                    style: GoogleFonts.inter(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "Last active: ${_formatDate(device.lastSeen)}",
                    style: GoogleFonts.inter(
                      fontSize: 11.sp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            if (!isCurrent)
              IconButton(
                icon: Icon(Icons.logout, color: context.colors.alert),
                tooltip: "Logout from device",
                onPressed: onRemove,
              ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return "${difference.inDays} days ago";
    } else if (difference.inHours > 0) {
      return "${difference.inHours} hours ago";
    } else if (difference.inMinutes > 0) {
      return "${difference.inMinutes} minutes ago";
    } else {
      return "Just now";
    }
  }
}

