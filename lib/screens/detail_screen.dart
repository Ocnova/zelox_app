import 'package:http/http.dart';
import 'package:zelox_app/colors/app_colors.dart';
import 'package:zelox_app/cubit/basket_cubit/basket_cubit_cubit.dart';
import 'package:zelox_app/cubit/detail_cubit/detail_cubit.dart';
import 'package:zelox_app/cubit/detail_cubit/detail_state.dart'
    hide DetailStateInitial, DetailState, DetailStateLoaded;
import 'package:zelox_app/model/basket_item.dart';
import 'package:zelox_app/screens/basket_screens.dart';
import 'package:zelox_app/screens/home_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailScreen extends StatefulWidget {
  final String img;
  final String title;
  final String cost;
  const DetailScreen({
    super.key,
    required this.img,
    required this.title,
    required this.cost,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late DetailCubit _detailCubit;

  @override
  void initState() {
    super.initState();
    _detailCubit = DetailCubit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _detailCubit.loadProduct(widget.img, widget.title);
    });
  }

  @override
  void dispose() {
    _detailCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final basketCubit = context.read<BasketCubit>();

    return BlocProvider.value(
      value: _detailCubit,
      child: Scaffold(
        backgroundColor: AppColors.oq,
        appBar: AppBar(
          backgroundColor: AppColors.oq,
          leadingWidth: 50,
          leading: Padding(
            padding: const EdgeInsets.only(left: 40),
            child: CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.kulrang,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back, color: AppColors.qora, size: 25),
              ),
            ),
          ),
          title: Image.asset(
            "assets/images/zeloxlogo.png",
            height: 18.97,
            width: 92.47,
            fit: BoxFit.contain,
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
        body: BlocBuilder<DetailCubit, DetailState>(
          builder: (context, state) {
            if (state is DetailStateInitial) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is DetailStateLoaded) {
              return _buildLoadedUI(context, state, basketCubit);
            }

            if (state is DetailStateError) {
              return Center(child: Text(state.message));
            }

            return Center(child: Text("Xatolik yuz berdi"));
          },
        ),
      ),
    );
  }

  Widget _buildLoadedUI(
    BuildContext context,
    DetailStateLoaded state,
    BasketCubit basketCubit,
  ) {
    final cubit = context.read<DetailCubit>();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 40, right: 36, bottom: 40),
        child: Column(
          children: [
            Container(
              height: 350,
              width: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.kulrang,
              ),
              child: Stack(
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        state.imageUrl,
                        height: 350,
                        width: 350,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 20,
                    top: 20,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 7,vertical: 2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: AppColors.oq,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          SizedBox(width: 5),
                          Text(
                            "4.7",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff9F9F9F),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Text(
                    _formatTitle(state.title),
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 3,
                  ),
                ),
                SizedBox(width: 10),

                GestureDetector(
                  onTap: () => cubit.toggleSave(),
                  child: Icon(
                    state.isSaved
                        ? Icons.bookmark : Icons.bookmark_outline,size: 40,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildColorSelector(context, state),

                _buildSizeSelector(context, state),
              ],
            ),
            SizedBox(height: 40),


            _buildCheckoutButton(basketCubit),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSelector(BuildContext context, DetailStateLoaded state) {
    final cubit = context.read<DetailCubit>();

    return GestureDetector(
      onTap: () {
        _showColorBottomSheet(context, cubit, state.selectedColor);
      },
      child: Container(
        height: 122,
        width: 169,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.grey.shade200,
        ),
        child: Stack(
          children: [
            Positioned(
              top: 21,
              left: 19,
              child: Text(
                "CHOOSE\nCOLOR",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Positioned(
              top: 66,
              left: 19,
              child: Container(
                height: 30,
                width: 129,
                decoration: BoxDecoration(color: AppColors.qora,borderRadius: BorderRadius.circular(6)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.selectedColor,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.oq,
                      ),
                    ),
                    SizedBox(width: 9),
                    Container(
                      height: 16,
                      width: 37,
                      decoration: BoxDecoration(
                        color: _getColorValue(state.selectedColor),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    SizedBox(width: 9),
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: AppColors.oq,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 71,
              left: 20.7,
              child: Image.asset(
                "assets/images/zeloxlogo.png",
                height: 72,
                width: 190,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeSelector(BuildContext context, DetailStateLoaded state) {
    final cubit = context.read<DetailCubit>();

    return GestureDetector(
      onTap: () {
        _showSizeBottomSheet(context, cubit, state.selectedSize);
      },
      child: Container(
        height: 122,
        width: 169,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.qora,
        ),
        child: Stack(
          children: [
            Positioned(
              top: 21,
              left: 19,
              child: Text(
                "CHOOSE\nSIZE",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.oq,
                ),
              ),
            ),
            Positioned(
              top: 66,
              left: 19,
              child: Container(
                height: 28,
                width: 101,
                decoration: BoxDecoration(color: AppColors.oq,borderRadius: BorderRadius.circular(6)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Spacer(),
                    SizedBox(
                      width: 70,
                      child: Text(
                        state.selectedSize,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.qora,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Spacer(),
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: AppColors.qora,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 71,
              left: 20.7,
              child: Image.asset(
                "assets/images/zeloxlogo.png",
                height: 72,
                width: 190,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckoutButton(BasketCubit basketCubit) {
    return BlocBuilder<DetailCubit, DetailState>(
      builder: (context, state) {
        if (state is! DetailStateLoaded) return SizedBox();

        return ElevatedButton(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              ContinuousRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            backgroundColor: WidgetStatePropertyAll(AppColors.qizil),
            fixedSize: WidgetStatePropertyAll(Size(350, 55)),
          ),
          onPressed: () {
            _showCheckoutDialog(context, state, basketCubit);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "CHECKOUT",
                    style: GoogleFonts.poppins(
                      fontSize: 14.43,
                      color: AppColors.oq,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(width: 11),
                  Image.asset(
                    "assets/images/fullarrow.png",
                    height: 12.58,
                    width: 19,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
              Text(
                widget.cost,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.oq,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatTitle(String title) {
    final words = title.split(' ');
    return switch (words.length) {
      > 4 =>
        '${words.take(2).join(' ')}\n${words.skip(2).take(2).join(' ')}\n${words.skip(4).join(' ')}',
      > 2 => '${words.take(2).join(' ')}\n${words.skip(2).join(' ')}',
      _ => title,
    };
  }

  Color _getColorValue(String colorName) {
    switch (colorName) {
      case "BEIGE":
        return Color(0xFFF5F5DC);
      case "BLACK":
        return AppColors.qora;
      case "WHITE":
        return Colors.white;
      case "RED":
        return AppColors.qizil;
      default:
        return AppColors.kulrang;
    }
  }

  void _showCheckoutDialog(
    BuildContext context,
    DetailStateLoaded state,
    BasketCubit basketCubit,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add to Basket"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Name: ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    state.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text("Color: ",style: TextStyle(fontWeight: FontWeight.bold)),
                Text(state.selectedColor),
              ],
            ),
            Row(
              children: [
                Text("Size: ",style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 150,child: Text(state.selectedSize,maxLines: 1,
                    overflow: TextOverflow.ellipsis,)),
              ],
            ),
            Row(
              children: [
                Text("Price: ",style: TextStyle(fontWeight: FontWeight.bold)),
                Text(widget.cost.toString()),
              ],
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
              String priceString = widget.cost
                  .replaceAll('\$', '')
                  .replaceAll(',', '');
              double price = double.tryParse(priceString) ?? 0.0;
          
              final basketItem = BasketItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: state.title,
                imageUrl: state.imageUrl,
                size: state.selectedSize,
                color: state.selectedColor,
                price: price,
                quantity: 1,
              );
          
              basketCubit.addItemToBasket(basketItem);
          
              Navigator.pop(context);
          
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreens()),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.green,
                  content: Text(
                    "Succesfully Added to Basket",
                    style: GoogleFonts.poppins(color: AppColors.oq),
                  ),
                ),
              );
            },
            child: Text("Add to Basket",style: TextStyle(color: Colors.white),),
          ),
          Spacer(),
        ],
      ),
    );
  }

  void _showColorBottomSheet(
    BuildContext context,
    DetailCubit cubit,
    String currentColor,
  ) {
    final colors = ["BEIGE", "BLACK", "WHITE", "RED"];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.oq,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          height: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Choose Color",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: colors.length,
                  itemBuilder: (context, index) {
                    final color = colors[index];
                    return ListTile(
                      leading: Container(
                        width: 120,
                        height: 35,
                        decoration: BoxDecoration(
                          color: _getColorValue(color),
                          borderRadius: BorderRadius.circular(7)
                        ),
                      ),
                      title: Text(color),
                      trailing: currentColor == color
                          ? Icon(Icons.check, color: Colors.green)
                          : null,
                      onTap: () {
                        cubit.changeColor(color);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSizeBottomSheet(
    BuildContext context,
    DetailCubit cubit,
    String currentSize,
  ) {
    final sizes = ["XS", "S", "M", "L", "XL (in USA BLACK people usual cloth size)", "XXL"];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.oq,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          height: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Choose Size",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: sizes.length,
                  itemBuilder: (context, index) {
                    final size = sizes[index];
                    return ListTile(
                      title: SizedBox(width: 30,child: Text(size,maxLines: 1,overflow: TextOverflow.ellipsis,)),
                      trailing: currentSize == size
                          ? Icon(Icons.check, color: Colors.green)
                          : null,
                      onTap: () {
                        cubit.changeSize(size);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
