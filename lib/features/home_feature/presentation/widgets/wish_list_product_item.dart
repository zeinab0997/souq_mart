import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/features/home_feature/data/models/products_model.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';

class WishListProductItem extends StatefulWidget {
  ProductData? wishListData;

  WishListProductItem({super.key, required this.wishListData});

  @override
  State<WishListProductItem> createState() => _CartProductItemState();
}

class _CartProductItemState extends State<WishListProductItem> {
  int prodCount = 1;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.addProductToCartStatus == RequestState.success) {
          BlocProvider.of<HomeBloc>(context).add(GetCartEvent());
          const snackBar = SnackBar(
            content: Text('Product added successfully!'),
            backgroundColor: (Colors.black87),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
        if (state.addProductToCartStatus == RequestState.error) {
          const snackBar = SnackBar(
              content: Text('Failed to add the product!'),
              backgroundColor: (Colors.black87));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      },
      builder: (context, state) {
        return Slidable(
          startActionPane: ActionPane(
              motion: const ScrollMotion(),
              extentRatio: 0.20,
              children: [
                Builder(
                  builder: (context) {
                    return ElevatedButton(
                        onPressed: () {
                          BlocProvider.of<HomeBloc>(context).add(
                              RemoveProductFromWishListEvent(
                                  widget.wishListData?.id ?? ""));
                        },
                        style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.all(10),
                        ),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                        ));
                  },
                )
              ]),
          child: Container(
            height: 145.h,
            margin: EdgeInsets.only(bottom: 24.h),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                    width: 1, color: ColorManager.main_color.withOpacity(0.3))),
            child: Row(
              children: [
                Container(
                  width: 132.w,
                  height: 145.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                          width: 1,
                          color: ColorManager.main_color.withOpacity(0.3))),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: CachedNetworkImage(
                      imageUrl: widget.wishListData?.imageCover ?? "",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  width: 8.w,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                              width: 140.w,
                              child: Text(
                                widget.wishListData?.title ?? "",
                                style: TextStylesManager.titleSmall
                                    .copyWith(color: ColorManager.text_color),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              )),
                          IconButton(
                              onPressed: () {},
                              icon: Container(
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
                                      )
                                    ]),
                                child: Padding(
                                  padding: const EdgeInsets.all(1.5),
                                  child: Image.asset(
                                    IconAssets.ic_faved,
                                    width: 14.w,
                                    height: 14.h,
                                  ),
                                ),
                              ))
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            width: 15.w,
                            height: 15.h,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0XFF2F2929)),
                          ),
                          SizedBox(
                            width: 8.w,
                          ),
                          Text(
                            "Orange",
                            style: TextStylesManager.bodyMedium.copyWith(
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("EGP ${widget.wishListData?.price}",
                                    style: TextStylesManager.titleSmall.copyWith(
                                      color: ColorManager.text_color,
                                    )),
                                Text("EGP ${widget.wishListData!.price! + 200}",
                                    style: TextStylesManager.bodyMedium.copyWith(
                                        color: ColorManager.main_color
                                            .withOpacity(0.6),
                                        fontSize: 11.sp,
                                        decoration: TextDecoration.lineThrough))
                              ],
                            ),
                            SizedBox(
                              height: 36.h,
                              child: ElevatedButton(
                                  onPressed: () {
                                    BlocProvider.of<HomeBloc>(context).add(
                                        AddProductToCartEvent(
                                            widget.wishListData?.id ?? ""));
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorManager.main_color,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15)),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 10.w)),
                                  child: Text(
                                    "Add to Cart",
                                    style: TextStylesManager.bodyMedium.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500),
                                  )),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
