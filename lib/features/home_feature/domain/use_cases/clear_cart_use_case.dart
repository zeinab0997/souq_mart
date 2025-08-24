import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/clear_cart_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class ClearCartUseCase {
  HomeRepo repo;

  ClearCartUseCase(this.repo);

  Future<Either<Failures, ClearCartModel>> call() => repo.clearCart();
}
