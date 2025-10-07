import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/presentation/bloc/get_user_profile_details/user_profile_bloc.dart';
import 'package:ethub/presentation/bloc/update_user_profile/update_user_personal_details/update_user_profile_bloc.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../../../../core/utils/my_shared_preferences.dart';
import '../../../../../main.dart';
import '../../../main/main_page.dart';

class ProfilePersonalDetails extends StatefulWidget {
  const ProfilePersonalDetails({super.key});

  @override
  _ProfilePersonalDetailsState createState() => _ProfilePersonalDetailsState();
}

class _ProfilePersonalDetailsState extends State<ProfilePersonalDetails> with TickerProviderStateMixin {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  DateTime? selectedDate;
  File? profileImage;
  String? selectedGender = "Male";
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  Future<void> _selectDate(BuildContext context, DateTime initialDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: Colors.tealAccent,
              onPrimary: context.colors.primary,
              surface: context.colors.primary,
              onSurface: context.colors.onPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
      // context.read<UserProfileBloc>().add(UpdateUserDateOfBirth(picked.toIso8601String()));
    }
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String? savedGender = await MySharedPreferences.getGender();
      if (savedGender != null) {
        setState(() {
          selectedGender = savedGender;
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  List<Color> get backgroundColors {
    if (selectedGender == "Male") {
      return [
        Color(0xFF1e3c72),
        Color(0xFF2a5298),
        Color(0xFF74b9ff),
        Color(0xFF0984e3),
      ];
    } else {
      return [
        Color(0xFF667eea),
        Color(0xFF764ba2),
        Color(0xFFf093fb),
        Color(0xFFf5576c),
      ];
    }
  }

  Color get cardColor {
    return selectedGender == "Male"
        ? Colors.white.withAlpha(39)
        : Colors.white.withAlpha(39);
  }

  Color get accentColor {
    return selectedGender == "Male" ? Color(0xFF3399ff) : Color(0xFFf093fb);
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  Widget _buildGlassCard({required Widget child, double? height}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cardColor, cardColor.withAlpha(26)],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withAlpha(55), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(55),
            blurRadius: 25,
            offset: Offset(0, 15),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: InkWell(
            onTap: () {
              Navigator.pop(context, true);
              LogService.i("Profilee");
              },
            borderRadius: BorderRadius.circular(8.r),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(width: 1, color: context.colors.onPrimary),
              ),
              child: Center(
                child: SvgPicture.asset(
                  "assets/icons/arrow_left.svg",
                  colorFilter: ColorFilter.mode(
                    context.colors.onPrimary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: AnimatedContainer(
        duration: Duration(milliseconds: 800),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: backgroundColors,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.sp),
              child: Column(
                children: [
                  // header:
                  Container(
                    margin: EdgeInsets.only(bottom: 30),
                    child: Column(
                      spacing: 8.h,
                      children: [
                        Text(
                          "Personal Details",
                          style: GoogleFonts.urbanist(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w600,
                            color: context.colors.onPrimary,
                            shadows: [
                              Shadow(
                                color: Colors.black.withAlpha(150),
                                offset: Offset(0, 2),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                        ),

                        Text(
                          "Manage your information",
                          style: GoogleFonts.urbanist(
                            fontSize: 16.sp,
                            color: Colors.white.withAlpha(200),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // main_card:
                  BlocBuilder<UserProfileBloc, UserProfileState>(
                    builder: (context, state) {
                      if (state is UserProfileLoaded) {
                        if (fullNameController.text.isEmpty) {
                          fullNameController.text = state.profile.full_name;
                        }
                        if (phoneController.text.isEmpty) {
                          phoneController.text = state.profile.phone_number;
                        }
                        selectedDate ??= DateTime.parse(
                          state.profile.date_of_birth,
                        );
                        return _buildGlassCard(
                          child: Padding(
                            padding: EdgeInsets.all(25.sp),
                            child: Column(
                              children: [
                                // profile_image:
                                GestureDetector(
                                  onTap: _pickImage,
                                  child: Container(
                                    width: 125.w,
                                    height: 125.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          accentColor,
                                          accentColor.withAlpha(178),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: accentColor.withAlpha(76),
                                          blurRadius: 20,
                                          offset: Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: profileImage != null
                                        ? ClipOval(
                                            child: Image.file(
                                              profileImage!,
                                              fit: BoxFit.cover,
                                              width: 125.w,
                                              height: 125.h,
                                            ),
                                          )
                                        : ClipOval(
                                            child: Image.network(
                                              state.profile.profile_picture_url,
                                              fit: BoxFit.cover,
                                              width: 125.w,
                                              height: 125.h,
                                            ),
                                          ),
                                  ),
                                ),

                                SizedBox(height: 10),

                                Text(
                                  "Tap to change photo",
                                  style: GoogleFonts.urbanist(
                                    color: Colors.white.withAlpha(178),
                                    fontSize: 13.sp,
                                  ),
                                ),

                                SizedBox(height: 40),

                                // gender_selection:
                                Container(
                                  margin: EdgeInsets.only(bottom: 25.h),
                                  child: Column(
                                    spacing: 15.h,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Gender",
                                        style: GoogleFonts.urbanist(
                                          color: Colors.white,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      // gender_selection:
                                      Row(
                                        spacing: 18.w,
                                        children: [
                                          // male:
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  selectedGender = "Male";
                                                });
                                                MySharedPreferences.setGender(
                                                  "Male",
                                                );
                                              },
                                              child: AnimatedContainer(
                                                duration: Duration(
                                                  milliseconds: 300,
                                                ),
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 15.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      selectedGender == "Male"
                                                      ? Color(
                                                          0xFF74b9ff,
                                                        ).withAlpha(80)
                                                      : Colors.white.withAlpha(
                                                          26,
                                                        ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        16.r,
                                                      ),
                                                  border: Border.all(
                                                    color:
                                                        selectedGender == "Male"
                                                        ? Color(0xFF74b9ff)
                                                        : Colors.white
                                                              .withAlpha(80),
                                                    width: 2,
                                                  ),
                                                ),
                                                child: Row(
                                                  spacing: 8.w,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.male,
                                                      color:
                                                          selectedGender ==
                                                              "Male"
                                                          ? Color(0xFF74b9ff)
                                                          : Colors.white
                                                                .withAlpha(178),
                                                      size: 22.sp,
                                                    ),

                                                    Text(
                                                      "Male",
                                                      style: GoogleFonts.urbanist(
                                                        color:
                                                            selectedGender ==
                                                                "Male"
                                                            ? Colors.white
                                                            : Colors.white
                                                                  .withAlpha(
                                                                    178,
                                                                  ),
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),

                                          // female:
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  selectedGender = "Female";
                                                });
                                                MySharedPreferences.setGender(
                                                  "Female",
                                                );
                                              },
                                              child: AnimatedContainer(
                                                duration: Duration(
                                                  milliseconds: 300,
                                                ),
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 15.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      selectedGender == "Female"
                                                      ? Color(
                                                          0xFFf093fb,
                                                        ).withAlpha(80)
                                                      : Colors.white.withAlpha(
                                                          26,
                                                        ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        16.r,
                                                      ),
                                                  border: Border.all(
                                                    color:
                                                        selectedGender ==
                                                            "Female"
                                                        ? Color(0xFFf093fb)
                                                        : Colors.white
                                                              .withAlpha(80),
                                                    width: 2,
                                                  ),
                                                ),
                                                child: Row(
                                                  spacing: 8.w,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.female,
                                                      color:
                                                          selectedGender ==
                                                              "Female"
                                                          ? Color(0xFFf093fb)
                                                          : Colors.white
                                                                .withAlpha(178),
                                                      size: 22.sp,
                                                    ),

                                                    Text(
                                                      "Female",
                                                      style: GoogleFonts.urbanist(
                                                        color:
                                                            selectedGender ==
                                                                "Female"
                                                            ? Colors.white
                                                            : Colors.white
                                                                  .withAlpha(
                                                                    178,
                                                                  ),
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                // fullname:
                                _buildInputField(
                                  label: "Full Name",
                                  controller: fullNameController,
                                  icon: Icons.person_outline,
                                ),

                                SizedBox(height: 25.h),

                                // phone_number:
                                _buildInputField(
                                  label: "Phone Number",
                                  controller: phoneController,
                                  icon: Icons.phone_outlined,
                                  keyboardType: TextInputType.phone,
                                ),

                                SizedBox(height: 25.h),

                                // date_of_birth:
                                Column(
                                  spacing: 10.h,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Date of Birth",
                                      style: GoogleFonts.urbanist(
                                        color: Colors.white,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),

                                    GestureDetector(
                                      onTap: () =>
                                          _selectDate(context, selectedDate!),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20.w,
                                          vertical: 18.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withAlpha(26),
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                          border: Border.all(
                                            color: Colors.white.withAlpha(80),
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_month_outlined,
                                              color: accentColor,
                                              size: 25.sp,
                                            ),

                                            SizedBox(width: 15),

                                            Expanded(
                                              child: Text(
                                                DateFormat(
                                                  "dd.MM.yyyy",
                                                ).format(selectedDate!),
                                                style: GoogleFonts.urbanist(
                                                  color: Colors.white,
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            Icon(
                                              Icons.arrow_drop_down,
                                              color: Colors.white.withAlpha(
                                                178,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 35.h),

                                // save_button:
                                BlocConsumer<UpdateUserProfileBloc, UpdateUserProfileState>(
                                  listener: (context, state) {
                                    if (state is UpdateUserProfileSuccess) {
                                      CustomSnacbar.show(
                                        context,
                                        text: "All changes saved",
                                        isError: false,
                                      );
                                    } else if (state is UpdateUserProfileFailure) {
                                      CustomSnacbar.show(
                                        context,
                                        text: state.message,
                                        isError: true,
                                      );
                                    }
                                  },
                                  builder: (context, state) {
                                    return SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          context
                                              .read<UpdateUserProfileBloc>()
                                              .add(
                                                UpdatePersonalDetails(
                                                  fullName: fullNameController.text,
                                                  phoneNumber: phoneController.text,
                                                  dateOfBirth: DateFormat(
                                                    "yyyy-MM-dd",
                                                  ).format(selectedDate!),
                                                ),
                                              );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: accentColor,
                                          foregroundColor: Colors.white,
                                          elevation: 10,
                                          shadowColor: accentColor.withAlpha(
                                            200,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16.r,
                                            ),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 15.h,
                                          ),
                                        ),
                                        child: Text(
                                          "Save Changes",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      return SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Column(
      spacing: 1.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.urbanist(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(26),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withAlpha(76), width: 1),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: accentColor, size: 22.sp),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 18.h,
              ),
              hintStyle: TextStyle(color: Colors.white.withAlpha(130)),
            ),
          ),
        ),
      ],
    );
  }
}
