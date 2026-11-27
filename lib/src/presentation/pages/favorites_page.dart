import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:clean_shop/components/empty_view.dart';
import 'package:clean_shop/components/error_view.dart';
import 'package:clean_shop/components/loading_view.dart';
import 'package:clean_shop/src/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:clean_shop/src/presentation/bloc/products/product_bloc.dart';
import 'package:clean_shop/src/presentation/widgets/product_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    // Чтение из локального хранилища: дёшево, сетевых запросов нет.
    context.read<FavoritesCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          return switch (state) {
            FavoritesInitial() || FavoritesLoading() => const LoadingView(),
            FavoritesError(:final message) => ErrorView(
                message: message,
                onRetry: () => context.read<FavoritesCubit>().load(),
              ),
            FavoritesEmpty() => const EmptyView(
                message: 'В избранном пока пусто',
                icon: Icons.favorite_border,
              ),
            FavoritesLoaded(:final products) => ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    onFavoritePressed: () async {
                      final productBloc = context.read<ProductBloc>();
                      final removed =
                          await context.read<FavoritesCubit>().remove(product);
                      if (removed) {
                        productBloc.add(
                          ProductFavoriteRemovedExternally(product.id),
                        );
                      }
                    },
                  );
                },
              ),
          };
        },
      ),
    );
  }
}
