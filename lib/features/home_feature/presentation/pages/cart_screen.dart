
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/assets_manager.dart';
import 'package:souq_mart/core/resources/color_manager.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/core/routes_manager/routes.dart';
import 'package:souq_mart/core/stripe_payment/payment_manager.dart';
import 'package:souq_mart/di.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/cart_product_item.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isSuccess = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeBloc>()..add(GetCartEvent()),
      child: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state.removeProductFromCartStatus == RequestState.success) {
            BlocProvider.of<HomeBloc>(context).add(GetCartEvent());
            const snackBar = SnackBar(
              content: Text('Product removed successfully!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          if (state.removeProductFromCartStatus == RequestState.error) {
            const snackBar = SnackBar(
              content: Text('Failed To Remove product!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            print(state.removeProductFromWishListFailure?.message);
          }
          if (state.clearCartStatus == RequestState.success) {
            BlocProvider.of<HomeBloc>(context).add(GetCartEvent());
            const snackBar = SnackBar(
              content: Text('Done!'),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);

            Navigator.pushReplacementNamed(context, Routes.homeRoute);
            setState(() {});
          }
          if (state.clearCartStatus == RequestState.error) {
            var snackBar = SnackBar(
              content: Text(state.clearCartFailure?.message ?? ""),
              backgroundColor: (Colors.black87),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                "Cart",
                style: TextStylesManager.titleMedium.copyWith(color: ColorManager.text_color, fontWeight: FontWeight.w500),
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
                    )),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Badge(
                    alignment: Alignment.topCenter,
                    label: Text(state.cartListLength! <= 9
                        ? state.cartListLength.toString()
                        : "+9"),
                    child: IconButton(
                        onPressed: null,
                        icon: Image.asset(
                          IconAssets.ic_cart,
                          width: 35.w,
                          height: 35.h,
                        )),
                  ),
                ),
              ],
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Column(
                children: [
                  Expanded(
                    child: state.getCartStatus == RequestState.loading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : state.cartProductsModel?.numOfCartItems == 0 ||
                                state.cartProductsModel == null
                            ? Center(
                                child: Text(
                                  "No Products added!",
                                  style: TextStylesManager.bodyLarge.copyWith(fontWeight: FontWeight.w400, color: ColorManager.text_color),
                                ),
                              )
                            : ListView.builder(
                                itemBuilder: (context, index) {
                                  return CartProductItem(
                                    cartItemData: state.cartProductsModel?.data
                                        ?.products?[index],
                                  );
                                },
                                itemCount: state
                                    .cartProductsModel?.data?.products?.length,
                              ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: state.cartProductsModel?.numOfCartItems == 0 ||
                            state.cartProductsModel == null
                        ?null : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Total price",
                                    style: TextStylesManager.titleSmall.copyWith(
                                        color: ColorManager.text_color
                                            .withOpacity(0.6)),
                                  ),
                                  Text(
                                    "EGP ${state.cartProductsModel?.data?.totalCartPrice.toString() ?? ""}",
                                    style: TextStylesManager.titleSmall.copyWith(
                                        color:ColorManager.text_color),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 48.h,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    // bool payed =
                                    //     await PaymentManager.makePayment(
                                    //         state.cartProductsModel?.data
                                    //                 ?.totalCartPrice ??
                                    //             20,
                                    //         "EGP",
                                    //         context);
                                    if (true) {
                                      BlocProvider.of<HomeBloc>(context)
                                          .add(ClearCartEvent());
                                    } else {}
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:ColorManager.main_color,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12.h, horizontal: 32.w)),
                                  child: Row(
                                    children: [
                                      Text(
                                        "Check Out",
                                        style: TextStylesManager.titleMedium.copyWith(
                                          fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        width: 8.w,
                                      ),
                                      const Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ],
                                  ),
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
      ),
    );
  }
}
