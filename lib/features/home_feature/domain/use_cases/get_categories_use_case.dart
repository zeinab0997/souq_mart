import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/home_feature/data/models/categories_model.dart';
import 'package:souq_mart/features/home_feature/domain/repositories/home_repo.dart';

@injectable
class GetCategoriesUseCase {
  HomeRepo repo;

  GetCategoriesUseCase(this.repo);

  Future<Either<Failures, CategoriesModel>> call() => repo.getCategories();
}
