import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/cart_products_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class GetCartUseCase {
  HomeRepo repo;

  GetCartUseCase(this.repo);

  Future<Either<Failures, CartProductsModel>> call() => repo.getCart();
}
