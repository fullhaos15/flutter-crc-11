import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:clean_shop/components/empty_view.dart';
import 'package:clean_shop/components/error_view.dart';
import 'package:clean_shop/components/loading_view.dart';
import 'package:clean_shop/src/presentation/bloc/products/product_bloc.dart';
import 'package:clean_shop/src/presentation/widgets/product_card.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Товары'),
        actions: [
          IconButton(
            tooltip: 'Обновить',
            icon: const Icon(Icons.refresh),
            onPressed: () => context
                .read<ProductBloc>()
                .add(const ProductsRequested(force: true)),
          ),
        ],
      ),
      body: BlocConsumer<ProductBloc, ProductState>(
        listenWhen: (_, current) =>
            current is ProductLoaded && current.actionError != null,
        listener: (context, state) {
          final message = (state as ProductLoaded).actionError!;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(message)));
        },
        builder: (context, state) {
          return switch (state) {
            ProductInitial() || ProductLoading() => const LoadingView(),
            ProductError(:final message) => ErrorView(
                message: message,
                onRetry: () => context
                    .read<ProductBloc>()
                    .add(const ProductsRequested(force: true)),
              ),
            ProductEmpty() => const EmptyView(message: 'Товаров пока нет'),
            ProductLoaded(:final products) => ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    onFavoritePressed: () => context
                        .read<ProductBloc>()
                        .add(ProductFavoriteToggled(product)),
                  );
                },
              ),
          };
        },
      ),
    );
  }
}
