import 'package:zelox_app/colors/app_colors.dart';
import 'package:zelox_app/cubit/basket_cubit/basket_cubit_cubit.dart';
import 'package:zelox_app/model/basket_item.dart';
import 'package:zelox_app/screens/checkout_screens.dart';
import 'package:zelox_app/widgets/empty_basket_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {});
  }

  @override
  Widget build(BuildContext context) {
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
            child: Icon(Icons.arrow_back, color: AppColors.qora, size: 25),
          ),
        ),
        title: Text(
          "Basket",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.qora,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 39.5),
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
        ],
      ),
      body: BlocBuilder<BasketCubit, BasketState>(
        builder: (context, state) {
          if (state is BasketStateInitial) {
            return EmptyBasketWidget(context: context);
          }

          if (state is BasketStateLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is BasketStateLoaded) {
            if (state.items.isEmpty) {
              return EmptyBasketWidget(context: context);
            }

            return _buildBasketContent(context, state);
          }

          if (state is BasketStateError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Xatolik yuz berdi",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    state.message,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      context.read<BasketCubit>().loadBasket();
                    },
                    child: Text("Qayta urinish"),
                  ),
                ],
              ),
            );
          }

          return EmptyBasketWidget(context: context);
        },
      ),
    );
  }

  Widget _buildBasketContent(BuildContext context, BasketStateLoaded state) {
    final basketCubit = context.read<BasketCubit>();
    final items = state.items;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: items.length,
              separatorBuilder: (context, index) => SizedBox(height: 20),
              itemBuilder: (context, index) {
                final item = items[index];
                return _buildBasketItem(context, item, basketCubit);
              },
            ),

            SizedBox(height: 30),

            Container(
              width: double.infinity,
              height: 240,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.kulrang,
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Payment",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.qora,
                    ),
                  ),
                  SizedBox(height: 20),

                  _buildPaymentRow(
                    "Sub Total",

                    "\$${basketCubit.calculateSubtotal().toStringAsFixed(2)}",
                  ),
                  SizedBox(height: 15),

                  _buildPaymentRow(
                    "Shipping Fee",
                    _calculateShippingFee(basketCubit),
                  ),
                  SizedBox(height: 15),

                  Divider(color: Colors.grey[400], thickness: 1),
                  SizedBox(height: 15),

                  _buildPaymentRow(
                    "Total",
                    _calculateTotal(basketCubit),
                    isTotal: true,
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    ContinuousRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(AppColors.qizil),
                  fixedSize: WidgetStatePropertyAll(Size.fromHeight(50)),
                ),
                onPressed: () {
                  _showCheckoutConfirmation(context, basketCubit);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Spacer(),
                    Text(
                      "CHECKOUT",
                      style: GoogleFonts.poppins(
                        fontSize: 14.43,
                        color: AppColors.oq,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Spacer(),
                    Image.asset(
                      "assets/images/fullarrow.png",
                      height: 12.58,
                      width: 19,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 20,),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBasketItem(
    BuildContext context,
    BasketItem item,
    BasketCubit cubit,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 163,
            height: 163,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              color: AppColors.kulrang,
            ),
            child: item.imageUrl.isNotEmpty
                ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                      item.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(Icons.image, size: 50, color: Colors.grey),
                        );
                      },
                    ),
                )
                : Center(
                    child: Icon(Icons.image, size: 50, color: Colors.grey),
                  ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.qora,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  ),

                  SizedBox(height: 5),

                  Row(
                    children: [
                      Text(
                        "Size: ",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          item.size,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 5),

                  Text(
                    "\$${(item.price * item.quantity).toStringAsFixed(2)}",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.qizil,
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 73,
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppColors.qizil,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap: () {
                                cubit.decreaseQuantity(item.id);
                              },
                              child: Icon(
                                Icons.remove,
                                size: 18,
                                color: AppColors.oq,
                              ),
                            ),
                            Text(
                              item.quantity.toString(),
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.oq,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                cubit.increaseQuantity(item.id);
                              },
                              child: Icon(
                                Icons.add,
                                size: 18,
                                color: AppColors.oq,
                              ),
                            ),
                          ],
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          cubit.removeItemFromBasket(item.id);
                        },
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.qizil,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.close,
                              color: AppColors.oq,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: isTotal ? 16 : 16,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w700,
            color: Color(0xff505050),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: isTotal ? 18 : 18,
            fontWeight: isTotal ? FontWeight.w800 : FontWeight.w800,
            color: isTotal ? AppColors.qora : AppColors.qora,
          ),
        ),
      ],
    );
  }

  
  String _calculateShippingFee(BasketCubit cubit) {
    final subtotal = cubit.calculateSubtotal();
    if (subtotal > 2250) {
      return "FREE";
    } else {
      return "\$20.00";
    }
  }

  String _calculateTotal(BasketCubit cubit) {
    final subtotal = cubit.calculateSubtotal();
    final shippingFee = subtotal > 2250 ? 0.0 : 20.0;
    final total = subtotal + shippingFee;
    return "\$${total.toStringAsFixed(2)}";
  }

  void _showCheckoutConfirmation(BuildContext context, BasketCubit cubit) {
    final subtotal = cubit.calculateSubtotal();
    final shippingFeeText = _calculateShippingFee(cubit);
    final shippingFee = shippingFeeText == "FREE" ? 0.0 : 20.0;
    final total = subtotal + shippingFee;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(child: Text("Confirm Checkout")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Items: ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "${cubit.state is BasketStateLoaded ? (cubit.state as BasketStateLoaded).items.length : 0}",
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Sub Total: ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$${subtotal.toStringAsFixed(2)}",
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Shipping Fee: ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  shippingFeeText,
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "Total: \$${total.toStringAsFixed(2)}",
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
            child: Text("Cancel",style: TextStyle(color: Colors.white,fontSize: 12),),
          ),
          Spacer(),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.green),
              fixedSize: WidgetStatePropertyAll(Size(100,40)),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)))
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CheckoutScreens(),
                ),
              );
            },
            child: Text("Continue",style: TextStyle(color: Colors.white,fontSize: 12),),
          ),
          Spacer(),
        ],
      ),
    );
  }
}

