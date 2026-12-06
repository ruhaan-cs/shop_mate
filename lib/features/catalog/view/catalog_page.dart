import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/di/injection.dart';
import 'package:shop_mate/features/catalog/cubit/catalog_cubit.dart';
import 'package:shop_mate/features/catalog/view/catalog_view.dart';

/// Provides the [CatalogCubit] and loads the catalog. Embedded in Home.
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = CatalogCubit(getIt());
        unawaited(cubit.load());
        return cubit;
      },
      child: const CatalogView(),
    );
  }
}
