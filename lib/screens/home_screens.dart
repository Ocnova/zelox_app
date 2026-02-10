import 'package:zelox_app/colors/app_colors.dart';
import 'package:zelox_app/cubit/home_cubit.dart';
import 'package:zelox_app/cubit/home_state.dart';
import 'package:zelox_app/model/clothes_models.dart';
import 'package:zelox_app/screens/basket_screens.dart';
import 'package:zelox_app/screens/detail_screen.dart';
import 'package:zelox_app/service/api_service.dart';
import 'package:zelox_app/widgets/custom_trend_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(ApiService())..fetchClothes(),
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
              child: Icon(
                Icons.grid_view_outlined,
                color: AppColors.qora,
                size: 25,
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
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeScreensLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is HomeStateError) {
              return Center(child: Text(state.message));
            }
            if (state is HomeStateSuccesfully) {
              final post = state.getClothes;
              final products = post.data.products;

              if (products.isEmpty) {
                return Center(child: Text("Hech qanday mahsulot topilmadi"));
              }

              print("Mahsulotlar soni: ${products.length}");

              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 40, right: 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      Row(
                        children: [
                          CustomTrendContainer(
                            text: 'TRENDING\nPRODUCTS',
                            color: AppColors.sariq,
                            icon: 'assets/images/fullarrow.png',
                          ),
                          SizedBox(width: 13.4),
                          CustomTrendContainer(
                            text: 'SALE\nPRODUCTS',
                            color: AppColors.qizil,
                            icon: 'assets/images/arrow.png',
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      Text(
                        "POPULAR PRODUCTS",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          color: AppColors.qora,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 22),

                      GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisExtent: 200,mainAxisSpacing: 10,crossAxisSpacing: 10),
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          DataProduct product = products[index];

                          String imageUrl = product.imageUrl;
                          if (!imageUrl.startsWith('http')) {
                            imageUrl = 'https://$imageUrl';
                          }

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailScreen(
                                    img: imageUrl,
                                    title: product.name,
                                    cost: product.price.current.text,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              height: 273,
                              width: 350,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.kulrang,
                              ),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Center(
                                      child: Image.network(
                                        imageUrl,
                                        height: 250,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        loadingBuilder:
                                            (context, child, loadingProgress) {
                                              if (loadingProgress == null) {
                                                return child;
                                              }
                                              return Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              );
                                            },
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              print("Rasm yuklanmadi: $error");
                                    
                                              if (product
                                                  .additionalImageUrls
                                                  .isNotEmpty) {
                                                String altUrl = product
                                                    .additionalImageUrls
                                                    .first;
                                                if (!altUrl.startsWith('http')) {
                                                  altUrl = 'https://$altUrl';
                                                }
                                                return Image.network(
                                                  altUrl,
                                                  height: 200,
                                                  width: 200,
                                                  fit: BoxFit.contain,
                                                );
                                              }
                                    
                                              return Center(
                                                child: Icon(
                                                  Icons.error,
                                                  size: 50,
                                                  color: Colors.red,
                                                ),
                                              );
                                            },
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    bottom: 60,
                                    left: 20,
                                    right: 20,
                                    child: SizedBox(
                                      width: 100,
                                      child: Text(
                                        () {
                                          List<String> words = product.name.split(
                                            ' ',
                                          );
                                          if (words.length <= 2) {
                                            return product.name;
                                          }
                                          if (words.length <= 4) {
                                            return '${words.take(2).join(' ')}\n${words.skip(2).join(' ')}';
                                          }
                                          return '${words.take(3).join(' ')}\n${words.skip(3).join(' ')}';
                                        }(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    bottom: 20,
                                    left: 20,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: Colors.white,
                                      ),
                                      child: Center(
                                        child: Text(
                                          product.price.current.text,
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: AppColors.qizil,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    bottom: 20,
                                    right: 20,
                                    child: Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: AppColors.qizil,
                                      ),
                                      child: Center(
                                        child: Icon(Icons.shopping_bag,color: Colors.white,size: 18,)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                            size: 16,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            "9.9",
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
                          );
                        },
                      ),

                      SizedBox(height: 30),
                    ],
                  ),
                ),
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
