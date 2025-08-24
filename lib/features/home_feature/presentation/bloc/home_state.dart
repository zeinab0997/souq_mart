part of 'home_bloc.dart';

enum RequestState { init, loading, success, error }

class HomeState {
  RequestState? getBrandsStatus;
  RequestState? getCategoriesStatus;
  RequestState? getSubCategoriesStatus;
  RequestState? getProductsStatus;
  RequestState? addProductToCartStatus;
  RequestState? removeProductFromCartStatus;
  RequestState? addProductToWishListStatus;
  RequestState? removeProductFromWishListStatus;
  RequestState? getCartStatus;
  RequestState? clearCartStatus;
  RequestState? getWishListStatus;

  int currentIndex;
  int catListIndex;
  int cartListLength;

  BrandsModel? brandsModel;
  CategoriesModel? categoriesModel;
  CategoriesModel? subCategoriesModel;
  ProductsModel? productsModel;
  AddCartProductModel? addProductToCartModel;
  RemoveFromCartModel? removeFromCartModel;
  AddRemoveWishlistProductModel? addProductToWishListModel;
  AddRemoveWishlistProductModel? removeProductFromWishListModel;
  CartProductsModel? cartProductsModel;
  ClearCartModel? clearCartModel;
  WishlistProductsModel? wishlistProductsModel;
  Failures? brandsFailure;
  Failures? categoriesFailure;
  Failures? subCategoriesFailure;
  Failures? productsFailure;
  Failures? getCartFailure;
  Failures? clearCartFailure;
  Failures? getWishListFailure;
  Failures? addProductToWishListFailure;
  Failures? removeProductFromWishListFailure;
  Failures? addProductToCartFailure;
  Failures? removeProductFromCartFailure;

  HomeState({
    this.productsModel,
    this.categoriesModel,
    this.addProductToCartModel,
    this.addProductToWishListModel,
    this.cartProductsModel,
    this.clearCartModel,
    this.removeFromCartModel,
    this.subCategoriesModel,
    this.wishlistProductsModel,
    this.removeProductFromWishListModel,
    this.brandsModel,
    this.currentIndex = 0,
    this.cartListLength = 0,
    this.catListIndex = -1,

    this.addProductToCartStatus,
    this.addProductToWishListStatus,
    this.clearCartStatus,
    this.getBrandsStatus,
    this.getCartStatus,
    this.getCategoriesStatus,
    this.getProductsStatus,
    this.getSubCategoriesStatus,
    this.getWishListStatus,
    this.removeProductFromCartStatus,
    this.removeProductFromWishListStatus,

    this.addProductToWishListFailure,
    this.addProductToCartFailure,
    this.brandsFailure,
    this.categoriesFailure,
    this.clearCartFailure,
    this.getCartFailure,
    this.getWishListFailure,
    this.productsFailure,
    this.removeProductFromCartFailure,
    this.removeProductFromWishListFailure,
    this.subCategoriesFailure,
  });

  HomeState copyWith({
    RequestState? getBrandsStatus,
    RequestState? getCategoriesStatus,
    RequestState? getSubCategoriesStatus,
    RequestState? getProductsStatus,
    RequestState? addProductToCartStatus,
    RequestState? removeProductFromCartStatus,
    RequestState? addProductToWishListStatus,
    RequestState? removeProductFromWishListStatus,
    RequestState? getCartStatus,
    RequestState? clearCartStatus,
    RequestState? getWishListStatus,

    int? currentIndex,
    int? catListIndex,
    int? cartListLength,

    BrandsModel? brandsModel,
    CategoriesModel? categoriesModel,
    CategoriesModel? subCategoriesModel,
    ProductsModel? productsModel,
    AddCartProductModel? addProductToCartModel,
    RemoveFromCartModel? removeFromCartModel,
    AddRemoveWishlistProductModel? addProductToWishListModel,
    AddRemoveWishlistProductModel? removeProductFromWishListModel,
    CartProductsModel? cartProductsModel,
    ClearCartModel? clearCartModel,
    WishlistProductsModel? wishlistProductsModel,
    Failures? brandsFailure,
    Failures? categoriesFailure,
    Failures? subCategoriesFailure,
    Failures? productsFailure,
    Failures? getCartFailure,
    Failures? clearCartFailure,
    Failures? getWishListFailure,
    Failures? addProductToWishListFailure,
    Failures? removeProductFromWishListFailure,
    Failures? addProductToCartFailure,
    Failures? removeProductFromCartFailure,
  }) {
    return HomeState(
      productsModel: productsModel ?? this.productsModel,
      addProductToCartModel:
          addProductToCartModel ?? this.addProductToCartModel,
      addProductToWishListModel:
          addProductToWishListModel ?? this.addProductToWishListModel,
      wishlistProductsModel:
          wishlistProductsModel ?? this.wishlistProductsModel,
      subCategoriesModel: subCategoriesModel ?? this.subCategoriesModel,
      removeProductFromWishListModel:
          removeProductFromWishListModel ?? this.removeProductFromWishListModel,
      removeFromCartModel: removeFromCartModel ?? this.removeFromCartModel,
      clearCartModel: clearCartModel ?? this.clearCartModel,
      categoriesModel: categoriesModel ?? this.categoriesModel,
      brandsModel: brandsModel ?? this.brandsModel,
      cartProductsModel: cartProductsModel ?? this.cartProductsModel,
      catListIndex: catListIndex ?? this.catListIndex,
      currentIndex: currentIndex ?? this.currentIndex,
      cartListLength: cartListLength ?? this.cartListLength,
      addProductToCartStatus:
          addProductToCartStatus ?? this.addProductToCartStatus,
      addProductToWishListStatus:
          addProductToWishListStatus ?? this.addProductToWishListStatus,
      clearCartStatus: clearCartStatus ?? this.clearCartStatus,
      removeProductFromWishListStatus:
          removeProductFromWishListStatus ??
          this.removeProductFromWishListStatus,
      removeProductFromCartStatus:
          removeProductFromCartStatus ?? this.removeProductFromCartStatus,
      getWishListStatus: getWishListStatus ?? this.getWishListStatus,
      getSubCategoriesStatus:
          getSubCategoriesStatus ?? this.getSubCategoriesStatus,
      getProductsStatus: getProductsStatus ?? this.getProductsStatus,
      getCategoriesStatus: getCategoriesStatus ?? this.getCategoriesStatus,
      getBrandsStatus: getBrandsStatus ?? this.getBrandsStatus,
      getCartStatus: getCartStatus ?? this.getCartStatus,
      addProductToCartFailure:
          addProductToCartFailure ?? this.addProductToCartFailure,
      addProductToWishListFailure:
          addProductToWishListFailure ?? this.addProductToWishListFailure,
      brandsFailure: brandsFailure ?? this.brandsFailure,
      categoriesFailure: categoriesFailure ?? this.categoriesFailure,
      clearCartFailure: clearCartFailure ?? this.clearCartFailure,
      getCartFailure: getCartFailure ?? this.getCartFailure,
      getWishListFailure: getWishListFailure ?? this.getWishListFailure,
      productsFailure: productsFailure ?? this.productsFailure,
      removeProductFromCartFailure:
          removeProductFromCartFailure ?? this.removeProductFromCartFailure,
      removeProductFromWishListFailure:
          removeProductFromWishListFailure ??
          this.removeProductFromWishListFailure,
      subCategoriesFailure: subCategoriesFailure ?? this.subCategoriesFailure,
    );
  }
}

final class HomeInitial extends HomeState {
  HomeInitial()
    : super(
        addProductToCartStatus: RequestState.init,
        addProductToWishListStatus: RequestState.init,
        clearCartStatus: RequestState.init,
        removeProductFromWishListStatus: RequestState.init,
        removeProductFromCartStatus: RequestState.init,
        getWishListStatus: RequestState.init,
        getSubCategoriesStatus: RequestState.init,
        getProductsStatus: RequestState.init,
        getCategoriesStatus: RequestState.init,
        getBrandsStatus: RequestState.init,
        getCartStatus: RequestState.init,
      );
}
