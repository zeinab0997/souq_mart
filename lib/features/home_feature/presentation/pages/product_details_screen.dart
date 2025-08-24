import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/di.dart';
import 'package:souq_mart/features/home_feature/data/models/products_model.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';
import 'package:souq_mart/main.dart';

class ProductDetailsScreen extends StatefulWidget {
  ProductData productData;

  ProductDetailsScreen({super.key, required this.productData});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int currentIndex = 0;
  bool isFav = false;
  List<int> sizes = [38, 39, 40, 41, 42];
  List<Color> colors = [
    const Color(0XFF2F2929),
    const Color(0XFFBC3018),
    const Color(0XFF0973DD),
    const Color(0XFF02B935),
    const Color(0XFFFF645A),
  ];
  int selectedSizeIndex = 0;
  int selectedColorIndex = 0;
  int prodCount = 1;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeBloc>()
        ..add(GetCartEvent())
        ..add(GetWishListEvent()),
      child: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state.getWishListStatus == RequestState.loading) {
            showDialog(
              context: context,
              builder: (context) => const AlertDialog(
                title: Center(child: CircularProgressIndicator()),
              ),
            );
          }
          if (state.addProductToCartStatus == RequestState.success) {
            BlocProvider.of<HomeBloc>(context).add(GetCartEvent());
            const snackBar = SnackBar(
              content: Text('Product added successfully!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            Navigator.pushReplacementNamed(context, Routes.homeRoute);
          }
          if (state.addProductToCartStatus == RequestState.error) {
            const snackBar = SnackBar(
              content: Text('Failed to add the product!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          if (state.addProductToWishListStatus == RequestState.success) {
            BlocProvider.of<HomeBloc>(context).add(GetWishListEvent());
            const snackBar = SnackBar(
              content: Text('Product added successfully!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          if (state.addProductToWishListStatus == RequestState.error) {
            const snackBar = SnackBar(
              content: Text('Failed to add the product!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          if (state.removeProductFromWishListStatus == RequestState.success) {
            BlocProvider.of<HomeBloc>(context).add(GetWishListEvent());
            isFav = false;
            setState(() {});
            const snackBar = SnackBar(
              content: Text('Product removed successfully!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          if (state.removeProductFromWishListStatus == RequestState.error) {
            const snackBar = SnackBar(
              content: Text('Failed to remove the product!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                "Product Details",
                style: TextStylesManager.titleMedium.copyWith(
                  fontWeight: FontWeight.w500,
                  color: ColorManager.text_color,
                ),
              ),
              centerTitle: true,
              leading: IconButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Routes.homeRoute);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: ColorManager.main_color,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.search,
                    color: ColorManager.main_color,
                    size: 32.r,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Badge(
                    alignment: Alignment.topCenter,
                    label: Text(
                      state.cartListLength! <= 9
                          ? state.cartListLength.toString()
                          : "+9",
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, Routes.cartRoute);
                      },
                      icon: Image.asset(
                        IconAssets.ic_cart,
                        width: 35.w,
                        height: 35.h,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            body: Padding(
              padding: EdgeInsets.only(
                top: 8.0.h,
                bottom: 4.h,
                left: 16.w,
                right: 12.w,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        CarouselSlider(
                          items: widget.productData.images?.map((path) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 4.h, right: 4.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 1.0,
                                    spreadRadius: 1.0,
                                    offset: Offset(2.0, 2.0),
                                    // shadow direction: bottom right
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: CachedNetworkImage(
                                  width: double.infinity,
                                  height: 300.h,
                                  imageUrl: path,
                                  fit: BoxFit.fill,
                                  placeholder: (context, url) {
                                    return Container(
                                      color: ColorManager.greyColor,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  },
                                  errorWidget: (context, url, error) {
                                    return Container(
                                      color: ColorManager.greyColor,
                                      child: const Center(
                                        child: Icon(
                                          Icons.image_not_supported_rounded,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          }).toList(),
                          options: CarouselOptions(
                            height: 300.h,
                            aspectRatio: 16 / 9,
                            viewportFraction: 1,
                            initialPage: 0,
                            enableInfiniteScroll: true,
                            reverse: false,
                            enlargeCenterPage: true,
                            enlargeFactor: 0.2,
                            scrollDirection: Axis.horizontal,
                            onPageChanged: (index, reason) {
                              setState(() {
                                currentIndex = index;
                              });
                            },
                          ),
                        ),
                        Positioned(
                          bottom: 24.h,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: widget.productData.images!
                                .asMap()
                                .entries
                                .map((e) {
                                  int index = e.key;
                                  return Container(
                                    width: 10.w,
                                    height: 10.h,
                                    margin: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                    ),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: currentIndex == index
                                          ? ColorManager.main_color
                                          : Colors.white,
                                    ),
                                  );
                                })
                                .toList(),
                          ),
                        ),
                        Positioned(
                          right: 24.w,
                          top: 8.h,
                          child: InkWell(
                            onTap: () {
                              isFavItem(state)
                                  ? BlocProvider.of<HomeBloc>(context).add(
                                      RemoveProductFromWishListEvent(
                                        widget.productData?.id ?? "",
                                      ),
                                    )
                                  : BlocProvider.of<HomeBloc>(context).add(
                                      AddProductToWishListEvent(
                                        widget.productData?.id ?? "",
                                      ),
                                    );
                            },
                            child: Container(
                              width: 32.w,
                              height: 32.h,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 1.0,
                                    spreadRadius: 1.0,
                                    offset: Offset(2.0, 2.0),
                                    // shadow direction: bottom right
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(1.5),
                                child: Image.asset(
                                  isFavItem(state)
                                      ? IconAssets.ic_faved
                                      : IconAssets.ic_fav,
                                  width: 14.w,
                                  height: 14.h,
                                  color: ColorManager.main_color,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 160.w,
                          child: Text(
                            widget.productData.title ?? "",
                            style: TextStylesManager.titleSmall.copyWith(
                              color: ColorManager.text_color,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          "EGP ${widget.productData.price ?? ""}",
                          style: TextStylesManager.titleSmall.copyWith(
                            color: ColorManager.text_color,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              width: 1,
                              color: ColorManager.main_color.withOpacity(0.3),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 8.h,
                              horizontal: 16.w,
                            ),
                            child: Text(
                              "${widget.productData.sold ?? ""} Sold",
                              style: TextStylesManager.bodyMedium.copyWith(
                                fontWeight: FontWeight.w500,
                                color: ColorManager.text_color,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        const Icon(Icons.star, color: ColorManager.yellowColor),
                        Text(
                          "${widget.productData.ratingsAverage.toString() ?? ""} (${widget.productData.quantity.toString() ?? ""})",
                          style: TextStylesManager.bodyMedium.copyWith(
                            color: ColorManager.text_color,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: ColorManager.main_color,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 10.h,
                              horizontal: 16.w,
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    if (prodCount > 1) {
                                      prodCount--;
                                    }
                                    setState(() {});
                                  },
                                  child: Container(
                                    width: 20.w,
                                    height: 20.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        width: 2.w,
                                        color: Colors.white,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 22.w),
                                Text(
                                  prodCount.toString(),
                                  style: TextStylesManager.titleSmall.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 22.w),
                                InkWell(
                                  onTap: () {
                                    if (prodCount < 10) {
                                      prodCount++;
                                    }
                                    setState(() {});
                                  },
                                  child: Container(
                                    width: 20.w,
                                    height: 20.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        width: 2.w,
                                        color: Colors.white,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Description",
                      style: TextStylesManager.titleSmall.copyWith(
                        color: ColorManager.text_color,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      widget.productData.description ?? "",
                      style: TextStylesManager.bodyMedium,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Size",
                      style: TextStylesManager.titleSmall.copyWith(
                        color: ColorManager.text_color,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    SizedBox(
                      width: double.infinity,
                      height: 35.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedSizeIndex = index;
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              margin: EdgeInsets.only(right: 8.w),
                              width: 35.w,
                              height: 35.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: index == selectedSizeIndex
                                    ? ColorManager.main_color
                                    : Colors.white,
                              ),
                              child: Text(
                                sizes[index].toString(),
                                style: TextStylesManager.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: index == selectedSizeIndex
                                      ? Colors.white
                                      : ColorManager.text_color,
                                ),
                              ),
                            ),
                          );
                        },
                        itemCount: sizes.length,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Color",
                      style: TextStylesManager.titleSmall.copyWith(
                        color: ColorManager.text_color,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    SizedBox(
                      width: double.infinity,
                      height: 35.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedColorIndex = index;
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              margin: EdgeInsets.only(right: 8.w),
                              width: 35.w,
                              height: 35.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors[index],
                              ),
                              child: selectedColorIndex == index
                                  ? const Icon(
                                      Icons.done,
                                      color: Colors.white,
                                      size: 18,
                                    )
                                  : null,
                            ),
                          );
                        },
                        itemCount: sizes.length,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total price",
                              style: TextStylesManager.titleSmall.copyWith(
                                color: ColorManager.text_color.withOpacity(0.5),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              "EGP ${widget.productData.price ?? ""}",
                              style: TextStylesManager.titleSmall.copyWith(
                                color: ColorManager.text_color,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            BlocProvider.of<HomeBloc>(context).add(
                              AddProductToCartEvent(
                                widget.productData.id ?? "",
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorManager.main_color,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: 12.h,
                              horizontal: 32.w,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.add_shopping_cart,
                                color: Colors.white,
                                size: 24,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                "Add to cart",
                                style: TextStylesManager.titleMedium.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  bool isFavItem(HomeState state) {
    for (int i = 0; i < (state.wishlistProductsModel?.data?.length ?? 0); i++) {
      if (state.wishlistProductsModel!.data![i].id == widget.productData?.id) {
        return true;
      }
    }
    return false;
  }
}
