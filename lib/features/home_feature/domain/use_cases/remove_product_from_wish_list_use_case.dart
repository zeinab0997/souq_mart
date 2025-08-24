import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/add_remove_wishlist_product_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class RemoveProductFromWishListUseCase {
  HomeRepo repo;

  RemoveProductFromWishListUseCase(this.repo);

  Future<Either<Failures, AddRemoveWishlistProductModel>> call(String prodId) =>
      repo.removeProductFromWishList(prodId);
}
