// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'core/api/api_manager.dart' as _i237;
import 'features/auth/data/data_sources/remote/auth_ds.dart' as _i975;
import 'features/auth/data/data_sources/remote/auth_ds_impl.dart' as _i502;
import 'features/auth/data/repositories/auth_repo_impl.dart' as _i426;
import 'features/auth/domain/repositories/auth_repo.dart' as _i416;
import 'features/auth/domain/use_cases/forget_pass_usecase.dart' as _i990;
import 'features/auth/domain/use_cases/login_usecase.dart' as _i553;
import 'features/auth/domain/use_cases/reset_code_usecase.dart' as _i491;
import 'features/auth/domain/use_cases/reset_pass_usecase.dart' as _i582;
import 'features/auth/domain/use_cases/signup_usecase.dart' as _i224;
import 'features/auth/presentation/bloc/auth_bloc.dart' as _i363;
import 'features/home_feature/data/data_sources/remote/home_remote_ds.dart'
    as _i98;
import 'features/home_feature/data/data_sources/remote/home_remote_ds_impl.dart'
    as _i317;
import 'features/home_feature/data/repositories/home_repo_impl.dart' as _i772;
import 'features/home_feature/domain/repositories/home_repo.dart' as _i556;
import 'features/home_feature/domain/use_cases/add_product_to_cart.dart'
    as _i603;
import 'features/home_feature/domain/use_cases/add_product_to_wish_list_use_case.dart'
    as _i774;
import 'features/home_feature/domain/use_cases/clear_cart_use_case.dart'
    as _i349;
import 'features/home_feature/domain/use_cases/get_brands_use_case.dart'
    as _i1000;
import 'features/home_feature/domain/use_cases/get_cart_use_case.dart' as _i94;
import 'features/home_feature/domain/use_cases/get_categories_use_case.dart'
    as _i174;
import 'features/home_feature/domain/use_cases/get_products_use_case.dart'
    as _i990;
import 'features/home_feature/domain/use_cases/get_sub_categories_use_case.dart'
    as _i695;
import 'features/home_feature/domain/use_cases/get_wish_list_use_case.dart'
    as _i42;
import 'features/home_feature/domain/use_cases/remove_product_from_cart_use_case.dart'
    as _i138;
import 'features/home_feature/domain/use_cases/remove_product_from_wish_list_use_case.dart'
    as _i867;
import 'features/home_feature/presentation/bloc/home_bloc.dart' as _i741;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i237.ApiManager>(() => _i237.ApiManager());
    gh.factory<_i975.AuthDs>(() => _i502.AuthDsImpl(gh<_i237.ApiManager>()));
    gh.factory<_i416.AuthRepo>(() => _i426.AuthRepoImpl(gh<_i975.AuthDs>()));
    gh.factory<_i98.HomeRemoteDS>(
      () => _i317.HomeRemoteDSImpl(gh<_i237.ApiManager>()),
    );
    gh.factory<_i990.ForgetPassUseCase>(
      () => _i990.ForgetPassUseCase(gh<_i416.AuthRepo>()),
    );
    gh.factory<_i224.SignUpUseCase>(
      () => _i224.SignUpUseCase(gh<_i416.AuthRepo>()),
    );
    gh.factory<_i553.LoginUseCase>(
      () => _i553.LoginUseCase(gh<_i416.AuthRepo>()),
    );
    gh.factory<_i491.ResetCodeUseCase>(
      () => _i491.ResetCodeUseCase(gh<_i416.AuthRepo>()),
    );
    gh.factory<_i582.ResetPassUseCase>(
      () => _i582.ResetPassUseCase(gh<_i416.AuthRepo>()),
    );
    gh.factory<_i556.HomeRepo>(
      () => _i772.HomeRepoImpl(gh<_i98.HomeRemoteDS>()),
    );
    gh.factory<_i363.AuthBloc>(
      () => _i363.AuthBloc(
        gh<_i224.SignUpUseCase>(),
        gh<_i553.LoginUseCase>(),
        gh<_i990.ForgetPassUseCase>(),
        gh<_i491.ResetCodeUseCase>(),
        gh<_i582.ResetPassUseCase>(),
      ),
    );
    gh.factory<_i138.RemoveProductFromCartUseCase>(
      () => _i138.RemoveProductFromCartUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i174.GetCategoriesUseCase>(
      () => _i174.GetCategoriesUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i1000.GetBrandsUseCase>(
      () => _i1000.GetBrandsUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i42.GetWishListUseCase>(
      () => _i42.GetWishListUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i603.AddProductToCartUseCase>(
      () => _i603.AddProductToCartUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i349.ClearCartUseCase>(
      () => _i349.ClearCartUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i94.GetCartUseCase>(
      () => _i94.GetCartUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i867.RemoveProductFromWishListUseCase>(
      () => _i867.RemoveProductFromWishListUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i695.GetSubCategoriesUseCase>(
      () => _i695.GetSubCategoriesUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i774.AddProductToWishListUseCase>(
      () => _i774.AddProductToWishListUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i990.GetProductsUseCase>(
      () => _i990.GetProductsUseCase(gh<_i556.HomeRepo>()),
    );
    gh.factory<_i741.HomeBloc>(
      () => _i741.HomeBloc(
        getBrandsUseCase: gh<_i1000.GetBrandsUseCase>(),
        getCategoriesUseCase: gh<_i174.GetCategoriesUseCase>(),
        getProductsUseCase: gh<_i990.GetProductsUseCase>(),
        getSubCategoriesUseCase: gh<_i695.GetSubCategoriesUseCase>(),
        addProductToCartUseCase: gh<_i603.AddProductToCartUseCase>(),
        getCartUseCase: gh<_i94.GetCartUseCase>(),
        getWishListUseCase: gh<_i42.GetWishListUseCase>(),
        addProductToWishListUseCase: gh<_i774.AddProductToWishListUseCase>(),
        removeProductFromWishListUseCase:
            gh<_i867.RemoveProductFromWishListUseCase>(),
        removeProductFromCartUseCase: gh<_i138.RemoveProductFromCartUseCase>(),
        clearCartUseCase: gh<_i349.ClearCartUseCase>(),
      ),
    );
    return this;
  }
}
