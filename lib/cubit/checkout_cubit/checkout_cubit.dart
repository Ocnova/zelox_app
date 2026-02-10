import 'package:zelox_app/cubit/basket_cubit/basket_cubit_cubit.dart';
import 'package:zelox_app/screens/home_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'checkout_cubit_state.dart';

class CheckoutCubit extends Cubit<CheckoutCubitState> {
  CheckoutCubit() : super(CheckoutCubitInitial());

  Future<void> processPaymentWithLoading(BuildContext context) async {
    final currentContext = context;
    final navigator = Navigator.of(currentContext);
    final basketCubit = currentContext.read<BasketCubit>();

    showDialog(
      context: currentContext,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text("Processing payment...", style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );

    await Future.delayed(Duration(seconds: 3));

    navigator.pop();

    basketCubit.checkout();

    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => HomeScreens()),
      (route) => false,
    );

    Future.microtask(() {
      if (currentContext.mounted) {
        ScaffoldMessenger.of(currentContext).showSnackBar(
          SnackBar(
            content: Text(
              "Payment successful! Your order has been confirmed.",
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    });
  }

  void showPaymentConfirmation(BuildContext context, double total) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Confirm Payment"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Are you sure you want to proceed with payment?"),
            SizedBox(height: 10),
            Text(
              "Total Amount: \$${total.toStringAsFixed(2)}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              processPaymentWithLoading;
            },
            child: Text("Confirm Payment"),
          ),
        ],
      ),
    );
  }
}
