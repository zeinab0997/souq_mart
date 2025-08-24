import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/add_cart_product_model.dart';
import 'package:souq_mart/features/home_feature/data/models/add_remove_wishlist_product_model.dart';
import 'package:souq_mart/features/home_feature/data/models/brands_model.dart';
import 'package:souq_mart/features/home_feature/data/models/cart_products_model.dart';
import 'package:souq_mart/features/home_feature/data/models/categories_model.dart';
import 'package:souq_mart/features/home_feature/data/models/clear_cart_model.dart';
import 'package:souq_mart/features/home_feature/data/models/products_model.dart';
import 'package:souq_mart/features/home_feature/data/models/remove_from_cart_model.dart';
import 'package:souq_mart/features/home_feature/data/models/wishlist_products_model.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/add_product_to_cart.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/add_product_to_wish_list_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/clear_cart_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/get_brands_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/get_cart_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/get_categories_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/get_products_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/get_sub_categories_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/get_wish_list_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/remove_product_from_cart_use_case.dart';
import 'package:souq_mart/features/home_feature/domain/use_cases/remove_product_from_wish_list_use_case.dart';

part 'home_event.dart';

part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  GetBrandsUseCase getBrandsUseCase;
  GetCategoriesUseCase getCategoriesUseCase;
  GetSubCategoriesUseCase getSubCategoriesUseCase;
  GetProductsUseCase getProductsUseCase;
  AddProductToCartUseCase addProductToCartUseCase;
  RemoveProductFromCartUseCase removeProductFromCartUseCase;
  GetCartUseCase getCartUseCase;
  GetWishListUseCase getWishListUseCase;
  AddProductToWishListUseCase addProductToWishListUseCase;
  RemoveProductFromWishListUseCase removeProductFromWishListUseCase;
  ClearCartUseCase clearCartUseCase;

  HomeBloc({
    required this.getBrandsUseCase,
    required this.getCategoriesUseCase,
    required this.getProductsUseCase,
    required this.getSubCategoriesUseCase,
    required this.addProductToCartUseCase,
    required this.getCartUseCase,
    required this.getWishListUseCase,
    required this.addProductToWishListUseCase,
    required this.removeProductFromWishListUseCase,
    required this.removeProductFromCartUseCase,
    required this.clearCartUseCase,
  }) : super( HomeState()) {
    on<GetBrandsEvent>((event, emit) async {
      emit(state.copyWith(getBrandsStatus: RequestState.loading));
      var result = await getBrandsUseCase();
      result.fold(
        (l) {
          emit(
            state.copyWith(
              getBrandsStatus: RequestState.error,
              brandsFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              getBrandsStatus: RequestState.success,
              brandsModel: r,
            ),
          );
        },
      );
    });

    on<GetCategoriesEvent>((event, emit) async {
      emit(state.copyWith(getCategoriesStatus: RequestState.loading));
      var result = await getCategoriesUseCase();

      result.fold(
        (l) {
          emit(
            state.copyWith(
              getCategoriesStatus: RequestState.error,
              categoriesFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              getCategoriesStatus: RequestState.success,
              categoriesModel: r,
            ),
          );
        },
      );
    });

    on<GetSubCategoriesEvent>((event, emit) async {
      emit(state.copyWith(getSubCategoriesStatus: RequestState.loading));
      var result = await getSubCategoriesUseCase(event.catId);

      result.fold(
        (l) {
          emit(
            state.copyWith(
              getSubCategoriesStatus: RequestState.error,
              subCategoriesFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              getSubCategoriesStatus: RequestState.success,
              subCategoriesModel: r,
              getCategoriesStatus: RequestState.init,
            ),
          );
        },
      );
    });

    on<GetProductsEvent>((event, emit) async {
      emit(state.copyWith(getProductsStatus: RequestState.loading));
      var result = await getProductsUseCase();

      result.fold(
        (l) {
          emit(
            state.copyWith(
              getProductsStatus: RequestState.error,
              productsFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              getProductsStatus: RequestState.success,
              productsModel: r,
            ),
          );
        },
      );
    });

    on<AddProductToCartEvent>((event, emit) async {
      emit(state.copyWith(addProductToCartStatus: RequestState.loading));
      var result = await addProductToCartUseCase(event.prodId);

      result.fold(
        (l) {
          emit(
            state.copyWith(
              addProductToCartStatus: RequestState.error,
              addProductToCartFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              addProductToCartStatus: RequestState.success,
              addProductToCartModel: r,
            ),
          );
        },
      );
    });

    on<GetCartEvent>((event, emit) async {
      emit(
        state.copyWith(
          getCartStatus: RequestState.loading,
          addProductToCartStatus: RequestState.init,
          removeProductFromCartStatus: RequestState.init,
          clearCartStatus: RequestState.init,
        ),
      );
      var result = await getCartUseCase();

      result.fold(
        (l) {
          emit(
            state.copyWith(
              getCartStatus: RequestState.error,
              getCartFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              getCartStatus: RequestState.success,
              cartListLength: r.numOfCartItems,
              cartProductsModel: r,
            ),
          );
        },
      );
    });

    on<ClearCartEvent>((event, emit) async {
      emit(state.copyWith(clearCartStatus: RequestState.loading));
      var result = await clearCartUseCase();

      result.fold(
        (l) {
          emit(
            state.copyWith(
              clearCartStatus: RequestState.error,
              clearCartFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              clearCartStatus: RequestState.success,
              clearCartModel: r,
            ),
          );
        },
      );
    });

    on<GetWishListEvent>((event, emit) async {
      emit(
        state.copyWith(
          getCartStatus: RequestState.loading,
          addProductToWishListStatus: RequestState.init,
          removeProductFromWishListStatus: RequestState.init,
        ),
      );
      var result = await getWishListUseCase();

      result.fold(
        (l) {
          emit(
            state.copyWith(
              getWishListStatus: RequestState.error,
              getWishListFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              getWishListStatus: RequestState.success,
              wishlistProductsModel: r,
            ),
          );
        },
      );
    });

    on<AddProductToWishListEvent>((event, emit) async {
      emit(state.copyWith(addProductToWishListStatus: RequestState.loading));
      var result = await addProductToWishListUseCase(event.prodId);

      result.fold(
        (l) {
          emit(
            state.copyWith(
              addProductToWishListStatus: RequestState.error,
              addProductToWishListFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              addProductToWishListStatus: RequestState.success,
              addProductToWishListModel: r,
            ),
          );
        },
      );
    });

    on<RemoveProductFromWishListEvent>((event, emit) async {
      emit(
        state.copyWith(removeProductFromWishListStatus: RequestState.loading),
      );
      var result = await removeProductFromWishListUseCase(event.prodId);

      result.fold(
        (l) {
          emit(
            state.copyWith(
              removeProductFromWishListStatus: RequestState.error,
              removeProductFromWishListFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              removeProductFromWishListStatus: RequestState.success,
              removeProductFromWishListModel: r,
            ),
          );
        },
      );
    });

    on<RemoveProductFromCartEvent>((event, emit) async {
      emit(state.copyWith(removeProductFromCartStatus: RequestState.loading));
      var result = await removeProductFromCartUseCase(event.prodId);

      result.fold(
        (l) {
          emit(
            state.copyWith(
              removeProductFromCartStatus: RequestState.error,
              removeProductFromCartFailure: l,
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(removeProductFromCartStatus: RequestState.success),
          );
        },
      );
    });

    on<ChangeNavBarEvent>((event, emit) {
      emit(state.copyWith(currentIndex: event.index));
    });

    on<ChangeCatListIndexEvent>((event, emit) {
      emit(state.copyWith(catListIndex: event.catIndex));
    });
  }
}
