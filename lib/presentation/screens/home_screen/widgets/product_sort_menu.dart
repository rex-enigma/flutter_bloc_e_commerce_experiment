import 'package:e_commerce_bloc_test/presentation/blocs/products/products_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsSortMenu extends StatelessWidget {
  const ProductsSortMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        SortType selectedSortType = SortType.nameAZ;

        if (state is ProductsSuccess) {
          selectedSortType = state.sortType;
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            PopupMenuButton<SortType>(
              icon: const Icon(Icons.sort_rounded, size: 28),
              initialValue: selectedSortType,
              onSelected: (value) {
                if (value != selectedSortType) {
                  context.read<ProductsBloc>().add(ProductsSortTypeChanged(sortType: value));
                }
              },
              itemBuilder: (context) {
                return SortType.values.map((sortType) {
                  return PopupMenuItem<SortType>(
                    value: sortType,
                    child: Row(
                      children: [
                        Text(sortType.toStr()),
                        if (sortType == selectedSortType) Spacer(),
                        if (sortType == selectedSortType) const Icon(Icons.check, color: Colors.blue, size: 18),
                      ],
                    ),
                  );
                }).toList();
              },
            ),
            SizedBox(width: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
                color: Colors.grey.shade300,
              ),
              child: Text(selectedSortType.toStr()),
            ),
          ],
        );
      },
    );
  }
}
