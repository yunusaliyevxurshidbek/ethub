import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../../../data/model/payment/payment_history_model.dart';

class PaymentHistoryCard extends StatelessWidget {
  final PaymentInfoModel payment;

  const PaymentHistoryCard({Key? key, required this.payment}) : super(key: key);

  Widget _buildStatusIcon() {
    IconData iconData;
    Color iconColor;
    Color backgroundColor;

    switch (payment.status.toLowerCase()) {
      case 'completed':
      case 'success':
        iconData = Icons.check_circle_rounded;
        iconColor = Colors.white;
        backgroundColor = Colors.green;
        break;
      case 'failed':
      case 'error':
        iconData = Icons.error_rounded;
        iconColor = Colors.white;
        backgroundColor = Colors.red;
        break;
      default:
        iconData = Icons.access_time_rounded;
        iconColor = Colors.white;
        backgroundColor = Colors.orange;
    }

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(iconData, color: iconColor, size: 24),
    );
  }

  Color _getStatusColor() {
    switch (payment.status.toLowerCase()) {
      case 'completed':
      case 'success':
        return Colors.green;
      case 'failed':
      case 'error':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
     locale: 'en_US',
     symbol: '\$',
     decimalDigits: 0,
    );

    final dateFormatter = DateFormat('dd MMM, yyyy • HH:mm');

    return Container(
      margin:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: const Color(0xFF051650),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade900.withAlpha(102),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            child: Opacity(
              opacity: 0.05,
              child: Icon(
                  Icons.account_balance_wallet,
                  size: 185.sp,
                  color: Colors.white
              ),
            ),
          ),

          Padding(
            padding:  EdgeInsets.all(20.sp),
            child: Column(
              spacing: 18.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatusIcon(),

                    SizedBox(width: 16.w),

                    Expanded(
                      child: Column(
                        spacing: 6.h,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            payment.userFullName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),

                          Text(
                            dateFormatter.format(payment.createdDatetime),
                            style: GoogleFonts.urbanist(
                              color: Colors.white.withAlpha(178),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),

                    // status:
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: _getStatusColor().withAlpha(51),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: _getStatusColor().withAlpha(77),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        payment.status.toUpperCase(),
                        style: TextStyle(
                          color: _getStatusColor(),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),

                const Divider(color: Colors.white12, height: 1),

                Row(
                  spacing: 16.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // transaction_id:
                    Expanded(
                      child: Column(
                        spacing: 6.sp,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Transaction ID',
                            style: TextStyle(
                              color: Colors.white.withAlpha(157),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          Container(
                            padding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(18),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              spacing: 6.sp,
                              children: [
                                Expanded(
                                  child: Text(
                                    payment.transId,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontFamily: 'monospace',
                                      letterSpacing: 0.5,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),


                                Icon(
                                    Icons.copy,
                                    color: Colors.white.withAlpha(175),
                                    size: 18.sp
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // amount:
                    Column(
                      spacing: 6.sp,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Amount",
                          style: TextStyle(
                            color: Colors.white.withAlpha(153),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        Text(
                          currencyFormatter.format(payment.amount),
                          style:  TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}