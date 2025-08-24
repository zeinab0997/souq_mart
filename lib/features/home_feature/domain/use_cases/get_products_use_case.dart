import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/products_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class GetProductsUseCase {
  HomeRepo homeRepo;

  GetProductsUseCase(this.homeRepo);

  Future<Either<Failures, ProductsModel>> call() => homeRepo.getProducts();
}
