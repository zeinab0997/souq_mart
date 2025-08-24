import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/wishlist_products_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class GetWishListUseCase {
  HomeRepo repo;

  GetWishListUseCase(this.repo);

  Future<Either<Failures, WishlistProductsModel>> call() => repo.getWishList();
}
