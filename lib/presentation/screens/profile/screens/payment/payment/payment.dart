import 'package:easy_localization/easy_localization.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/domain/repository/payment_repository.dart';
import 'package:ethub/presentation/bloc/payment/payment_bloc.dart';
import 'package:ethub/presentation/widgets/custom_button.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../core/utils/my_shared_preferences.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  String _selectedPaymentMethod = "click";
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(() {
      setState(() {});
    });
  }

  String getCalculatedValue() {
    try {
      String digits = _controller.text.replaceAll(' ', '');
      if (digits.isEmpty) return "0.00";
      double value = int.parse(digits) / 100;
      return value.toStringAsFixed(2);
    } catch (e) {
      return "0.00";
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.colors.onPrimary,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // amount_field:
            _buildAmountInputCard(context),

            SizedBox(height: 24.h),

            // coin_counter:
            _buildCalculatedCoin(context),

            SizedBox(height: 50.h),

            // payment_methods:
            Text(
              "Choose payment method",
              style: GoogleFonts.urbanist(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: context.colors.scrim.withAlpha(204),
              ),
            ),

            SizedBox(height: 16.h),

            _buildPaymentMethods(),

            SizedBox(height: 40.h),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomButton(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: context.colors.onPrimary,
      surfaceTintColor: context.colors.onPrimary,
      elevation: 0,
      centerTitle: true,
      title: Text(
        'Payment',
        style: GoogleFonts.urbanist(
          fontSize: 25.sp,
          fontWeight: FontWeight.w700,
          color: context.colors.scrim,
        ),
      ),
      leading: Padding(
        padding: EdgeInsets.all(8.w),
        child: InkWell(
          onTap: () => context.pop(),
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: context.colors.primary.withAlpha(77)),
            ),
            child: Center(
              child: SvgPicture.asset(
                "assets/icons/arrow_left.svg",
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  context.colors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmountInputCard(BuildContext context) {
    return Card(
      elevation: 0,
      color: context.colors.primary.withAlpha(13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(
          color: context.colors.primary.withAlpha(60),
          width: 1.w,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          spacing: 12.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Enter Amount",
              style: GoogleFonts.urbanist(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: context.colors.scrim.withAlpha(179),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    cursorColor: context.colors.primary,
                    showCursor: true,
                    maxLines: 1,
                    textAlign: TextAlign.start,
                    style: GoogleFonts.urbanist(
                      color: context.colors.primary,
                      fontSize: 40.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      NumberInputFormatter(),
                    ],
                    decoration: InputDecoration(
                      hintText: "0",
                      hintStyle: GoogleFonts.urbanist(
                        color: context.colors.primary.withAlpha(102),
                        fontSize: 40.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),

                Text(
                  "Soum",
                  style: GoogleFonts.urbanist(
                    color: context.colors.primary.withAlpha(204),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalculatedCoin(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8.w,
      children: [
        Text(
          "You will receive: ",
          style: GoogleFonts.urbanist(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: context.colors.scrim.withAlpha(179),
          ),
        ),

        Image.asset("assets/images/coin_ec.png", height: 30.h, width: 30.w),

        Text(
          getCalculatedValue(),
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            color: context.colors.orange,
            fontSize: 26.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethods() {
    return Row(
      spacing: 20.w,
      children: [
        _buildPaymentOption("assets/payments/click.png", "Click", "click"),
        _buildPaymentOption("assets/payments/payme_2.png", "Payme", "payme"),
        _buildPaymentOption("assets/payments/xazna.png", "Xazna", "xazna"),
      ],
    );
  }

  Widget _buildPaymentOption(String imagePath, String name, String value) {
    final isSelected = _selectedPaymentMethod == value;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedPaymentMethod = value;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.grey.withAlpha(26),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? context.colors.primary : Colors.transparent,
              width: 2.w,
            ),
          ),
          child: Center(
            child: Image.asset(
              imagePath,
              width: 50.w,
              height: 50.h,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {

    Future<void> _openPaymentUrl(String url) async {
      final uri = Uri.parse(url);
      if (!await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      )) {
        throw Exception('Could not launch $url');
      }
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 30.h),
          child: BlocProvider(
            create: (context) => PaymentBloc(PaymentRepository()),
            child: BlocConsumer<PaymentBloc, PaymentState>(
              listener: (context, state) async {
                if (state is PaymentSuccess) {
                  final url = state.paymentUrl;
                  LogService.i("Payment URL: $url");
                  await _openPaymentUrl(url);
                } else if (state is PaymentFailure) {
                  CustomSnacbar.show(context, text: state.error, isError: true);
                }
              },
              builder: (context, state) {
                if (state is PaymentLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                return CustomButton(
                  title: "Transfer",
                  onTap: () {
                    final userIdStr = MySharedPreferences.getUserId();
                    if (userIdStr == null) {
                      CustomSnacbar.show(
                        context,
                        text: "User ID Not Found",
                        isError: true,
                      );
                      return;
                    }
                    final userId = int.parse(userIdStr);
                    final amount = _controller.text.trim().replaceAll(" ", "");
                    LogService.w(userId.toString());
                    LogService.w(amount);
                    context.read<PaymentBloc>().add(
                      FillWalletEvent(userId, amount),
                    );
                  },
                  color: context.colors.primary,
                  textColor: context.colors.onPrimary,
                  isCircular: false,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class NumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    String digits = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    if (digits.isEmpty) {
      return const TextEditingValue();
    }

    final formatter = NumberFormat('#,###', 'en_US');
    String formatted = formatter.format(int.parse(digits));

    formatted = formatted.replaceAll(',', ' ');

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
