import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/remove_from_cart_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class RemoveProductFromCartUseCase {
  HomeRepo repo;

  RemoveProductFromCartUseCase(this.repo);

  Future<Either<Failures, RemoveFromCartModel>> call(String prodId) =>
      repo.removeFromCart(prodId);
}
