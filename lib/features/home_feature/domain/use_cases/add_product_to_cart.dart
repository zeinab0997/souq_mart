import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/add_cart_product_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class AddProductToCartUseCase {
  HomeRepo repo;

  AddProductToCartUseCase(this.repo);

  Future<Either<Failures, AddCartProductModel>> call(String prodId) => repo.addProductToCart(prodId);

}