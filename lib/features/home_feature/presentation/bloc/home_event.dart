part of 'home_bloc.dart';

abstract class HomeEvent {}

class GetBrandsEvent extends HomeEvent {
  GetBrandsEvent();
}

class GetCategoriesEvent extends HomeEvent {
  GetCategoriesEvent();
}

class GetSubCategoriesEvent extends HomeEvent {
  String catId;
  GetSubCategoriesEvent(this.catId);
}

class GetProductsEvent extends HomeEvent {
  GetProductsEvent();
}

class ChangeCatListIndexEvent extends HomeEvent {
  int catIndex;
  ChangeCatListIndexEvent(this.catIndex);
}

class ChangeNavBarEvent extends HomeEvent {
  int index;
  ChangeNavBarEvent(this.index);
}

class AddProductToCartEvent extends HomeEvent {
  String prodId;
  AddProductToCartEvent(this.prodId);
}

class RemoveProductFromCartEvent extends HomeEvent {
  String prodId;
  RemoveProductFromCartEvent(this.prodId);
}

class AddProductToWishListEvent extends HomeEvent {
  String prodId;
  AddProductToWishListEvent(this.prodId);
}

class RemoveProductFromWishListEvent extends HomeEvent {
  String prodId;
  RemoveProductFromWishListEvent(this.prodId);
}

class GetCartEvent extends HomeEvent {
  GetCartEvent();
}

class ClearCartEvent extends HomeEvent {
  ClearCartEvent();
}

class GetWishListEvent extends HomeEvent {
  GetWishListEvent();
}

