import 'dart:io';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/data/model/region_state_school/district_model.dart';
import 'package:ethub/presentation/bloc/get_districts/districts_bloc.dart';
import 'package:ethub/presentation/bloc/get_districts/districts_event.dart';
import 'package:ethub/presentation/bloc/get_districts/districts_state.dart';
import 'package:ethub/presentation/bloc/get_regions/region_bloc.dart';
import 'package:ethub/presentation/bloc/get_regions/region_state.dart';
import 'package:ethub/presentation/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/services/log_service.dart';
import '../../../../core/utils/my_shared_preferences.dart';
import '../../../../data/model/region_state_school/region_model.dart';
import '../../../widgets/custom_arrow_icon.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_dropdown.dart';
import '../../../widgets/custom_snacbar.dart';

class EnterAcademicDetails extends StatefulWidget {
  const EnterAcademicDetails({super.key});

  @override
  State<EnterAcademicDetails> createState() => _EnterAcademicDetailsState();
}

class _EnterAcademicDetailsState extends State<EnterAcademicDetails> with SingleTickerProviderStateMixin {
  final TextEditingController _address = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  List<Region> regions = [];
  List<DistrictModel> states = [];
  File? selectedImage;
  final ImagePicker _picker = ImagePicker();
  final ApiService _apiService = ApiService();
  final Map<String, String> languageMap = {
    "O'zbek": "uz",
    "English": "en",
    "Русский": "ru"
  };
  Region? selectedRegion;
  DistrictModel? selectedDistrict;
  String? selectedLanguageCode;
  int? profileImageId;
  bool isLoading = false;


  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
        });
        await _uploadImage(selectedImage!);
      }
    } catch (e) {
      CustomSnacbar.show(
        context,
        text: 'An error occured: $e',
        isError: true,
      );    }
  }

  Future<void> _uploadImage(File imageFile) async {
    try {
      String fileName = imageFile.path.split("/").last;

      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(imageFile.path, filename: fileName),
        "name": "your_file_name_here",
      });

      Response response = await _apiService.dio.post("/file/", data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data as Map<String, dynamic>;
        profileImageId = data['id'];
        LogService.i("Image uploaded. id=$profileImageId");
      } else {
        LogService.e("Yuklashda xatolik: ${response.statusCode}");
      }
    } on DioException catch (e) {
      CustomSnacbar.show(
        context,
        text: "Yuklashda xatolik: ${e.response?.statusCode ?? 'Noma\'lum xato'}",
        isError: true,
      );
      LogService.e("Yuklashda xatolik: $e");
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Color(0xFF051650),
              onPrimary: Colors.white,
              onSurface: Color(0xFF051650),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Color(0xFF051650),
              ),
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
    }
  }

  String _formatDate(DateTime date) {
    String day = date.day.toString().padLeft(2, '0');
    String month = date.month.toString().padLeft(2, '0');
    String year = date.year.toString();
    return "$day-$month-$year";
  }

  Future<void> _createProfile() async {
    final token = MySharedPreferences.getToken() ?? '';
    final fullName = _nameController.text.trim();
    final address = _address.text.trim();
    final regionId = selectedRegion?.id ?? 0;
    final districtId = selectedDistrict?.id ?? 0;
    final languageCode = selectedLanguageCode ?? 'uz';
    final dob = DateFormat('yyyy-MM-dd').format(selectedDate);

    if (fullName.isEmpty || address.isEmpty) {
      CustomSnacbar.show(context, text: 'Enter Full Name and Address', isError: true);
      return;
    }

    try {

      setState(() {
        isLoading = true;
      });
      final response = await _apiService.dio.post(
        '/user/create/profile/',
        queryParameters: {'token': token},
        data: {
          'full_name': fullName,
          'profile_picture_id': profileImageId ?? 0,
          'date_of_birth': dob,
          'region_id': regionId,
          'district_id': districtId,
          'address': address,
          'language': languageCode,
        },
      );
      LogService.i('Profile created successfully: ${response.data}');
      CustomSnacbar.show(context, text: 'Profile created successfully!', isError: false);
      setState(() {
        isLoading = false;
      });

      context.go('/all_set', extra: "You provided all data,now you may continue");

    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response?.data['detail'] ??
          e.response?.data['message'] ??
          e.message)
          : e.message;
      CustomSnacbar.show(context, text: 'Profile creation failed: $msg', isError: true);
    } catch (e) {
      CustomSnacbar.show(context, text: 'Unexpected error: $e', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: context.colors.onPrimary,
          appBar: AppBar(
            backgroundColor: context.colors.onPrimary,
            surfaceTintColor: context.colors.onPrimary,
            leading: Padding(
              padding: const EdgeInsets.all(10),
              child: CustomArrowIcon(
                onTap: () => context.pop(context),
                icon: "assets/icons/arrow_left.svg",
              ),
            ),
          ),
          body: SafeArea(
            child: BlocBuilder<RegionBloc, RegionState>(
              builder: (context, state) {
                if (state is RegionLoading) {
                  return Center(
                    child: Lottie.asset("assets/animations/loading.json"),
                  );
                } else if (state is RegionLoaded) {
                  final regions = state.regions;
                  return Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 16.h,
                            ),
                            child: Column(
                              spacing: 15,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [

                                // image_picker:
                                GestureDetector(
                                  onTap: _pickImageFromGallery,
                                  child: Container(
                                    padding: selectedImage != null
                                        ? EdgeInsets.all(0)
                                        : EdgeInsets.all(30.sp),
                                    decoration: BoxDecoration(
                                        color: context.colors.onPrimary,
                                        shape: BoxShape.circle,
                                        border: Border.all(width:1,color: context.colors.grey500),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withAlpha(50),
                                            spreadRadius: 3,
                                            blurRadius: 10,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                    ),
                                    child:  Center(
                                      child: selectedImage != null
                                          ? CircleAvatar(
                                        radius: 50.r,
                                        backgroundImage: FileImage(selectedImage!),
                                      )
                                          : SvgPicture.asset(
                                        "assets/icons/camera.svg",
                                        height: 45.h,
                                        width: 45.w,
                                        colorFilter: ColorFilter.mode(
                                          context.colors.greyScale600,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(height: 10.sp),

                                Column(
                                  spacing: 25.sp,
                                  children: [

                                    // name_field:
                                    CustomField(
                                      controller: _nameController,
                                      title: "Full name",
                                      color: context.colors.greyShade,
                                      isCircular: false,
                                      // hasBorder: false,
                                      // borderColor: context.colors.border,
                                    ),

                                    // select_region:
                                    AnimatedCustomDropdown(
                                      hintText: "Region",
                                      options: regions.map((e) => e.name).toList(),
                                      onChanged: (value) {
                                        final r = regions.firstWhere((el) => el.name == value);
                                        selectedRegion = r;
                                        context.read<DistrictsBloc>().add(LoadDistricts(r.id));
                                      },
                                    ),

                                    // select_state:
                                    BlocBuilder<DistrictsBloc, DistrictState>(
                                      builder: (context, state) {
                                        if (state is DistrictInitial) {
                                          return AnimatedCustomDropdown(
                                            hintText: "State",
                                            options: [],
                                            onChanged: (value) {
                                              LogService.i(value.toString());
                                            },
                                          );
                                        }
                                        if (state is DistrictLoading) {
                                          return CircularProgressIndicator();
                                        }
                                        if (state is DistrictLoaded) {
                                          return AnimatedCustomDropdown(
                                            hintText: "State",
                                            options: state.districts.map((e) => e.name).toList(),
                                            onChanged: (value) {
                                              final d = state.districts.firstWhere((el) => el.name == value);
                                              selectedDistrict = d;
                                              },
                                          );
                                        }
                                        if (state is DistrictError) {
                                          return Text(state.error);
                                        }
                                        return SizedBox.shrink();
                                      }
                                    ),

                                    // manual_address:
                                    CustomField(
                                        title: "Address",
                                        color: context.colors.greyShade,
                                        isCircular: false,
                                        controller: _address,
                                    ),

                                    // date_of_birth / language::
                                    Row(
                                      spacing: 15.w,
                                      children: [
                                        // birthdate:
                                        Expanded(
                                          child: InkWell(
                                            onTap: () => _selectDate(context),
                                            child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                                              decoration: BoxDecoration(
                                                color: context.colors.greyShade,
                                                borderRadius: BorderRadius.circular(12.r),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    _formatDate(selectedDate),
                                                    style: GoogleFonts.urbanist(
                                                      fontSize: 20.sp,
                                                      fontWeight: FontWeight.w600,
                                                      color: context.colors.scrim,
                                                    ),
                                                  ),


                                                  InkWell(
                                                    onTap: () => _selectDate(context),
                                                    child: SvgPicture.asset(
                                                      "assets/icons/calendar.svg",
                                                      colorFilter: ColorFilter.mode(
                                                        context.colors.scrim,
                                                        BlendMode.srcIn,
                                                      ),
                                                    ),
                                                  ),

                                                ],
                                              ),
                                            ),
                                          ),
                                        ),

                                        // language:
                                        Expanded(
                                          child: AnimatedCustomDropdown(
                                              hintText: "Choose language",
                                              options: languageMap.keys.toList(),
                                              onChanged: (displayText) {
                                                selectedLanguageCode = languageMap[displayText];
                                              }
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                } else if (state is RegionError) {
                  return Center(child: Text(state.error));
                }
                return SizedBox.shrink();
              },
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  title: "Finish",
                  onTap: _createProfile,
                  color: context.colors.primary,
                  textColor: context.colors.onPrimary,
                  isCircular: false,
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),

        if(isLoading)
          Container(
            color: Colors.white.withAlpha(125),
            child: Center(
              child: Lottie.asset("assets/animations/loading.json"),
            ),
          )
      ],
    );
  }
}
