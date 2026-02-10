import 'package:zelox_app/colors/app_colors.dart';
import 'package:zelox_app/cubit/basket_cubit/basket_cubit_cubit.dart';
import 'package:zelox_app/screens/basket_screens.dart';
import 'package:zelox_app/screens/home_screens.dart';
import 'package:zelox_app/widgets/build_summary_price.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckoutScreens extends StatefulWidget {
  const CheckoutScreens({super.key});

  @override
  State<CheckoutScreens> createState() => _CheckoutScreensState();
}

class _CheckoutScreensState extends State<CheckoutScreens> {

  List<Map> icons = [
    {"name": "assets/images/mastercard.png"},
    {"name": "assets/images/apple.png"},
    {"name": "assets/images/paypal.png"},
    {"name": "assets/images/visa.png"},
  ];

  int currentIndex = 0;
  final TextEditingController _promoCodeController = TextEditingController();

  @override
  void dispose() {
    _promoCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BasketCubit, BasketState>(
      builder: (context, state) {
        double subtotal = 0.0;
        double shippingFee = 0.0;
        double total = 0.0;

        if (state is BasketStateLoaded) {
          final basketCubit = context.read<BasketCubit>();
          subtotal = basketCubit.calculateSubtotal();
          shippingFee = subtotal > 2250 ? 0.0 : 20.0;
          total = subtotal + shippingFee;
        }

        return Scaffold(
          backgroundColor: AppColors.oq,
          appBar: AppBar(
            backgroundColor: AppColors.oq,
            leadingWidth: 50,
            leading: Padding(
              padding: const EdgeInsets.only(left: 40),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.kulrang,
                  child: Icon(
                    Icons.arrow_back,
                    color: AppColors.qora,
                    size: 25,
                  ),
                ),
              ),
            ),
            title: Text(
              "Checkout",
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            centerTitle: true,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 39.5),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BasketScreen()),
                    );
                  },
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: AppColors.kulrang,
                    child: Image.asset(
                      "assets/images/bag.png",
                      height: 25,
                      width: 25,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 59),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Master Card",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                        },
                        icon: Icon(Icons.more_horiz, color: AppColors.qora),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 27),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Image.asset("assets/images/creditcard.png"),
                ),
                SizedBox(height: 29),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 59),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Choose Payment",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.more_horiz, color: AppColors.qora),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 29),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      4,
                      (index) => GestureDetector(
                        onTap: () {
                          currentIndex = index;
                          setState(() {});
                        },
                        child: Container(
                          height: 63,
                          width: 70,
                          margin: EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: currentIndex == index
                                ? AppColors.oq
                                : AppColors.kulrang,
                            border: Border.all(
                              color: currentIndex == index
                                  ? AppColors.qizil
                                  : Colors.transparent,
                            ),
                          ),
                          child: Image.asset(
                            icons[index]["name"],
                            height: 27.65,
                            width: 47,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 59),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Promo Or voucher",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.more_horiz, color: AppColors.qora),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 27),
                Container(
                  height: 55,
                  width: 316,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: AppColors.kulrang,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "ADD YOUR CODE",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 35),
                      SizedBox(
                        height: 32,
                        width: 88,
                        child: TextField(
                          controller: _promoCodeController,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.qora,
                          ),
                          cursorColor: AppColors.qora,
                          maxLength: 5,
                          textAlign: TextAlign.center,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 6),
                            counterText: "",
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.qizil),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.qizil),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),
                SummryPrice(
                  label: "Total",
                  value: "\$${total.toStringAsFixed(2)}",
                  isTotal: true,
                ),
                SizedBox(height: 45),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        ContinuousRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(AppColors.qizil),
                      fixedSize: WidgetStatePropertyAll(Size.fromHeight(55)),
                    ),
                    onPressed: () {
                      if (state is BasketStateLoaded &&
                          (state).items.isNotEmpty) {
                        _showPaymentConfirmation(context, total);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Your basket is empty"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "MAKE PAYMENT",
                          style: GoogleFonts.poppins(
                            fontSize: 14.43,
                            color: AppColors.oq,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 72),
                        Image.asset(
                          "assets/images/fullarrow.png",
                          height: 12.58,
                          width: 19,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPaymentConfirmation(BuildContext context, double total) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(child: Text("Confirm Payment")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("YOU SURE N*GG@ WANT THESE THINGS!?"),
            SizedBox(height: 10),
            Text(
              "Total Amount: \$${total.toStringAsFixed(2)}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Spacer(),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.red),
              fixedSize: WidgetStatePropertyAll(Size(100,40)),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)))
            ),
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel",style: TextStyle(color: Colors.white),),
          ),
          Spacer(),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.green),
              fixedSize: WidgetStatePropertyAll(Size(100,40)),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)))
            ),
            onPressed: () {
              Navigator.pop(context);
              _processPaymentWithLoading(context);
            },
            child: Text("Confirm",style: TextStyle(color: Colors.white)),
          ),
          Spacer(),
        ],
      ),
    );
  }

  Future<void> _processPaymentWithLoading(BuildContext context) async {
    final currentContext = context;
    final navigator = Navigator.of(currentContext);
    final basketCubit = currentContext.read<BasketCubit>();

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
              "Payment was successful! Await your order!",
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    });
  }
}
