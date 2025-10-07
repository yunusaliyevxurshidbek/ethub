import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/screens/profile/screens/my_address/animted_custom_dropdown_value.dart';
import 'package:ethub/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/model/faculty_modules_model.dart';

class FilterBottomSheet extends StatefulWidget {
  final int facultyId;
  final List<Module> modules;
  final int? currentModuleId;
  final String? currentProgramName;
  final String? currentModuleType;
  final String? currentLanguage;
  final String? currentOrderBy;

  const FilterBottomSheet({
    super.key,
    required this.facultyId,
    required this.modules,
    this.currentModuleId,
    this.currentProgramName,
    this.currentModuleType,
    this.currentLanguage,
    this.currentOrderBy,
  });

  static Future<Map<String, dynamic>?> show(
      BuildContext context, {
        required int facultyId,
        required List<Module> modules,
        int? currentModuleId,
        String? currentProgramName,
        String? currentModuleType,
        String? currentLanguage,
        String? currentOrderBy,
      }) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => FilterBottomSheet(
        facultyId: facultyId,
        modules: modules,
        currentModuleId: currentModuleId,
        currentProgramName: currentProgramName,
        currentModuleType: currentModuleType,
        currentLanguage: currentLanguage,
        currentOrderBy: currentOrderBy,
      ),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  int? _moduleId;
  String? _programName;
  String? _moduleType;
  String? _language;
  String? _orderBy;

  static const Map<String, String> _programDisplayMap = {
    "bakalavr": "Bachelor",
    "magistr": "Master",
  };

  static const Map<String, String> _moduleTypeDisplayMap = {
    "kunduzgi": "Daytime",
    "kechki": "Evening",
    "masofaviy": "Remote",
  };

  static const Map<String, String> _languageDisplayMap = {
    "uz": "O'zbek",
    "en": "English",
    "ru": "Русский",
  };

  static const Map<String, String> _orderByDisplayMap = {
    "grant_places": "Scholarship positions",
    "contract_places": "Contract positions",
    "total_admitted": "Total admissions",
  };

  String _getProgramDisplay(String? value) {
    return value != null ? _programDisplayMap[value] ?? value : "All";
  }

  String _getModuleTypeDisplay(String? value) {
    return value != null ? _moduleTypeDisplayMap[value] ?? value : "All";
  }

  String _getLanguageDisplay(String? value) {
    return value != null ? _languageDisplayMap[value] ?? value : "All";
  }

  String _getOrderByDisplay(String? value) {
    return value != null ? _orderByDisplayMap[value] ?? value : "None";
  }

  String? _getValueFromDisplay(Map<String, String> map, String display) {
    if (display == "All" || display == "None") return null;
    return map.entries.firstWhere((e) => e.value == display, orElse: () => MapEntry("", "")).key;
  }

  @override
  void initState() {
    super.initState();
    _moduleId = widget.currentModuleId;
    _programName = widget.currentProgramName;
    _moduleType = widget.currentModuleType;
    _language = widget.currentLanguage;
    _orderBy = widget.currentOrderBy;
  }

  @override
  Widget build(BuildContext context) {
    final uniqueModules = widget.modules
        .map((m) => m.module)
        .fold<Map<int, String>>({}, (map, mod) {
      map[mod.id] = mod.name;
      return map;
    });

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 5,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(20.sp),
              child: Column(
                spacing: 15.h,
                children: [
                  // module_id:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Module", style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          color: context.colors.greyScale600,
                          fontSize: 18.sp
                      ),),
                      AnimatedCustomDropdownValue(
                        hintText: "All",
                        value: _moduleId != null
                            ? uniqueModules[_moduleId] ?? "All"
                            : "All",
                        options: [
                          "All",
                          ...uniqueModules.values.toList(),
                        ],
                        onChanged: (value) {
                          if (value == "All") {
                            setState(() => _moduleId = null);
                          } else {
                            final entry = uniqueModules.entries.firstWhere(
                                  (e) => e.value == value,
                              orElse: () => const MapEntry(0, ""),
                            );
                            setState(() => _moduleId = entry.key);
                          }
                        },
                      ),
                    ],
                  ),

                  // program_name:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Program", style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          color: context.colors.greyScale600,
                          fontSize: 18.sp
                      ),),
                      AnimatedCustomDropdownValue(
                        hintText: "All",
                        value: _getProgramDisplay(_programName),
                        options: [
                          "All",
                          ..._programDisplayMap.values.toList(),
                        ],
                        onChanged: (value) {
                          setState(() => _programName = _getValueFromDisplay(_programDisplayMap, value!));
                        },
                      ),
                    ],
                  ),

                  // module_type_name:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Module Type", style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          color: context.colors.greyScale600,
                          fontSize: 18.sp
                      ),),
                      AnimatedCustomDropdownValue(
                        hintText: "All",
                        value: _getModuleTypeDisplay(_moduleType),
                        options:  [
                          "All",
                          ..._moduleTypeDisplayMap.values.toList(),
                        ],
                        onChanged: (value) {
                          setState(() => _moduleType = _getValueFromDisplay(_moduleTypeDisplayMap, value!));
                        },
                      ),
                    ],
                  ),

                  // language:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Language", style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          color: context.colors.greyScale600,
                          fontSize: 18.sp
                      ),),
                      AnimatedCustomDropdownValue(
                        hintText: "All",
                        value: _getLanguageDisplay(_language),
                        options: [
                          "All",
                          ..._languageDisplayMap.values.toList(),
                        ],
                        onChanged: (value) {
                          setState(() => _language = _getValueFromDisplay(_languageDisplayMap, value!));
                        },
                      ),
                    ],
                  ),

                  // order_by:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Order by", style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          color: context.colors.greyScale600,
                          fontSize: 18.sp
                      ),),
                      AnimatedCustomDropdownValue(
                        hintText: "None",
                        value: _getOrderByDisplay(_orderBy),
                        options: [
                          "None",
                          ..._orderByDisplayMap.values.toList(),
                        ],
                        onChanged: (value) {
                          setState(() => _orderBy = _getValueFromDisplay(_orderByDisplayMap, value!));
                        },
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _moduleId = null;
                            _programName = null;
                            _moduleType = null;
                            _language = null;
                            _orderBy = null;
                          });
                        },
                        child: Text(
                          "Reset All",style: GoogleFonts.urbanist(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: context.colors.blue,
                        ),
                        ),
                      ),
                    ],
                  ),

                  CustomButton(
                      title: "Apply",
                      onTap: () {
                        Navigator.pop(context, {
                          "moduleId": _moduleId,
                          "programName": _programName,
                          "moduleType": _moduleType,
                          "language": _language,
                          "orderBy": _orderBy,
                        });
                      },
                      color: context.colors.primary,
                      textColor: context.colors.onPrimary,
                      isCircular: false
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


