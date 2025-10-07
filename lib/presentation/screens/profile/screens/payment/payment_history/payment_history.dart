import 'dart:async';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/presentation/screens/profile/screens/payment/payment_history/payment_custom_button.dart';
import 'package:ethub/presentation/screens/profile/screens/payment/payment_history/payment_history_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../data/db/fake/payment_history_item.dart';
import '../../../../../../domain/repository/user_payment_history_repository.dart';
import '../../../../../bloc/payment_history/payment_history_bloc.dart';
import '../../../../../bloc/payment_history/payment_history_event.dart';
import '../../../../../bloc/payment_history/payment_history_state.dart';
import '../../../../../widgets/custom_button.dart';

class PaymentHistoryPage extends StatelessWidget {
  const PaymentHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PaymentHistoryBloc(
        repository: UserPaymentHistoryRepository(),
      )..add(const PaymentHistoryFetched(limit: 20)),
      child: const _PaymentHistoryView(),
    );
  }
}

class _PaymentHistoryView extends StatefulWidget {
  const _PaymentHistoryView();

  @override
  State<_PaymentHistoryView> createState() => _PaymentHistoryViewState();
}

class _PaymentHistoryViewState extends State<_PaymentHistoryView> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final bloc = context.read<PaymentHistoryBloc>();
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200 &&
          !bloc.state.isLoadingMore &&
          bloc.state.hasNext) {
        bloc.add(PaymentHistoryLoadMore());
      }
    });

    _searchController.addListener(() {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 450), () {
        final text = _searchController.text.trim().isEmpty
            ? null
            : _searchController.text.trim();
        context.read<PaymentHistoryBloc>().add(
          PaymentHistoryFilterApplied(name: text),
        );
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    context.read<PaymentHistoryBloc>().add(PaymentHistoryRefreshed());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        centerTitle: true,
        title: Text(
          'Payment History',
          style: GoogleFonts.urbanist(
            fontSize: 25.sp,
            fontWeight: FontWeight.w700,
            color: context.colors.scrim,
          ),
        ),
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
            child: GestureDetector(
              onTap: () => context.push("/payment"),
              child: SvgPicture.asset(
                "assets/icons/add.svg",
                colorFilter: ColorFilter.mode(
                  context.colors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(70.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: PaymentCustomButton(
              initialTitle: 'Monthly',
              color: Colors.blue,
              textColor: Colors.white,
              isCircular: false,
              gradientColors: [
                Color(0xFF2C3E91),
                Color(0xFF051650),
              ],
              onFilterSelected: (selectedFilter) {
                LogService.w('Selected filter: $selectedFilter');
              },
            )
          ),
        ),
      ),
      body: BlocBuilder<PaymentHistoryBloc, PaymentHistoryState>(
        builder: (context, state) {
          if (state.isLoading && state.payments.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null && state.payments.isEmpty) {
            return Center(
              child: Text('Xatolik: ${state.error}'),
            );
          }
          return RefreshIndicator(
            color: context.colors.onPrimary,
            onRefresh: _onRefresh,
            child: ListView.builder(
              shrinkWrap: true,
              // itemCount: state.payments.length,
              itemCount: fakePayments.length,
              itemBuilder: (context, index) {
                // final item = state.payments[index];
                final item = fakePayments[index];
                return PaymentHistoryCard(payment: item);
              },
            ),
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<PaymentHistoryBloc, PaymentHistoryState>(
        builder: (context, state) {
          if (state.isLoadingMore) {
            return const Padding(
              padding: EdgeInsets.all(12.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (state.error != null && state.payments.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Xatolik: ${state.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
