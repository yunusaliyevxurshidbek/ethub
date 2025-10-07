import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/domain/repository/wallet_repository.dart';
import 'package:ethub/presentation/bloc/wallet_history/wallet_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WalletBloc(WalletRepository())..add(LoadWalletHistory(cursor: 0, limit: 10)),
      child: Scaffold(
        backgroundColor: context.colors.onPrimary,
        appBar: AppBar(
          backgroundColor: context.colors.onPrimary,
          surfaceTintColor: context.colors.onPrimary,
          title: Text(
            "Wallet",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.primary,
              fontSize: 25.sp,
            ),
          ),
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.all(10),
            child: InkWell(
              onTap: () => context.pop(),
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(width: 1, color: context.colors.primary),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    "assets/icons/arrow_left.svg",
                    colorFilter: ColorFilter.mode(
                      context.colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 20.w),
              child: SvgPicture.asset(
                "assets/icons/add.svg",
                colorFilter: ColorFilter.mode(
                  context.colors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
        body: BlocBuilder<WalletBloc, WalletState>(
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                spacing: 20.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  _buildWalletCard(context, state),

                  // transaction history:
                  Text(
                    "Transaction History",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: context.colors.primary,
                      fontSize: 22.sp,
                    ),
                  ),

                  // transaction list:
                  _buildTransactionList(context, state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildWalletCard(BuildContext context, WalletState state) {
    String currentBalance = "0";
    if (state is WalletLoaded) {
      currentBalance = state.history.user.wallet;
    }

    return Stack(
      children: [
        Container(
          height: 200.h,
          padding: EdgeInsets.all(16.sp),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF051650),
                Color(0xFF1E3A8A),
                Color(0xFF3B82F6),
              ],
              stops: [0.0, 0.5, 1.0],
            ),
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF051650).withOpacity(0.3),
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 10.h,
          left: 20.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Current balance",
                style: GoogleFonts.urbanist(
                  color: context.colors.onPrimary.withAlpha(180),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                spacing: 10.w,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/images/coin_ec.png",
                    width: 35.w,
                    height: 35.h,
                    fit: BoxFit.fill,
                  ),
                  Text(
                    currentBalance,
                    style: GoogleFonts.urbanist(
                      color: context.colors.onPrimary,
                      fontSize: 35.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (state is WalletLoading)
          Positioned(
            bottom: 10.h,
            right: 20.w,
            child: SizedBox(
              width: 20.w,
              height: 20.h,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: context.colors.onPrimary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTransactionList(BuildContext context, WalletState state) {
    if (state is WalletLoading) {
      return Expanded(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: context.colors.primary),

              SizedBox(height: 16.h),

              Text(
                "Loading transactions...",
                style: GoogleFonts.urbanist(
                  color: context.colors.primary.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      );
    } else if (state is WalletLoaded) {
      final transactions = state.history.items;

      if (transactions.isEmpty) {
        return Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.receipt_long,
                  size: 60.sp,
                  color: context.colors.primary.withOpacity(0.3),
                ),

                SizedBox(height: 16.h),

                Text(
                  "No transactions yet",
                  style: GoogleFonts.urbanist(
                    color: context.colors.primary.withOpacity(0.7),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return Expanded(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<WalletBloc>().add(
              LoadWalletHistory(cursor: 0, limit: 10),
            );
          },
          child: ListView.separated(
            physics: AlwaysScrollableScrollPhysics(),
            itemCount: transactions.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              final isIncome = transaction.transactionType.toLowerCase() == "income";

              return Container(
                padding: EdgeInsets.all(16.sp),
                decoration: BoxDecoration(
                  color: context.colors.onPrimary,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: context.colors.primary.withOpacity(0.1),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: context.colors.primary.withOpacity(0.05),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Transaction icon
                    Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: (isIncome ? Colors.green : Colors.red).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                      child: Icon(
                        isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                        color: isIncome ? Colors.green : Colors.red,
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),

                    // Transaction details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            transaction.description,
                            style: GoogleFonts.urbanist(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: context.colors.primary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            _formatDateTime(transaction.createdDatetime),
                            style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: context.colors.primary.withOpacity(0.6),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "Balance: ${transaction.balanceAfter}",
                            style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: context.colors.primary.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Amount
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "${isIncome ? '+' : '-'}${transaction.amount}",
                          style: GoogleFonts.urbanist(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: isIncome ? Colors.green : Colors.red,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/images/coin_ec.png",
                              width: 16.w,
                              height: 16.h,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              "EC",
                              style: GoogleFonts.urbanist(
                                fontSize: 12.sp,
                                color: context.colors.primary.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );
    } else if (state is WalletError) {
      return Expanded(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 60.sp,
                color: Colors.red.withOpacity(0.5),
              ),
              SizedBox(height: 16.h),
              Text(
                "Error loading transactions",
                style: GoogleFonts.urbanist(
                  color: Colors.red,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                state.error,
                style: GoogleFonts.urbanist(
                  color: Colors.red.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () {
                  context.read<WalletBloc>().add(
                    LoadWalletHistory(cursor: 0, limit: 10),
                  );
                },
                child: Text("Retry"),
              ),
            ],
          ),
        ),
      );
    }

    return Expanded(child: SizedBox.shrink());
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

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




