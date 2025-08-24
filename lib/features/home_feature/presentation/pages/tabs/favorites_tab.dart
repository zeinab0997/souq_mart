import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souq_mart/core/resources/text_styles_manager.dart';
import 'package:souq_mart/features/home_feature/presentation/bloc/home_bloc.dart';
import 'package:souq_mart/features/home_feature/presentation/widgets/wish_list_product_item.dart';

class FavoritesTab extends StatefulWidget {
  const FavoritesTab({super.key});

  @override
  State<FavoritesTab> createState() => _FavoritesTabState();
}

class _FavoritesTabState extends State<FavoritesTab> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.removeProductFromWishListStatus == RequestState.success) {
          BlocProvider.of<HomeBloc>(context).add(GetWishListEvent());
          const snackBar = SnackBar(
            content: Text('Product removed successfully!'),
            backgroundColor: (Colors.black87),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
        if (state.removeProductFromWishListStatus == RequestState.error) {
          const snackBar = SnackBar(
            content: Text('Failed To Remove product!'),
            backgroundColor: (Colors.black87),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          print(state.removeProductFromWishListFailure?.message);
        }
      },
      builder: (context, state) {
        return state.wishlistProductsModel != null
            ? Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                width: double.infinity,
                height: double.infinity,
                child: state.getWishListStatus == RequestState.loading
                    ? const Center(child: CircularProgressIndicator())
                    : state.getWishListStatus == RequestState.error
                    ? Center(
                        child: Text(
                          "Something went wrong!",
                          style: TextStylesManager.bodyLarge.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      )
                    : state.wishlistProductsModel?.data?.length == 0
                    ? Center(
                        child: Text(
                          "No Products added!",
                          style: TextStylesManager.bodyLarge.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemBuilder: (context, index) {
                          return WishListProductItem(
                            wishListData:
                                state.wishlistProductsModel?.data?[index],
                          );
                        },
                        itemCount: state.wishlistProductsModel?.data?.length,
                      ),
              )
            : const Center(child: CircularProgressIndicator());
      },
    );
  }
}
