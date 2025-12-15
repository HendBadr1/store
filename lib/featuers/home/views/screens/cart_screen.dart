import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/cubit/cart_cubit.dart';
import '../../../cart/cubit/cubit_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CartCubit>().getcartcubit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(" My Cart")),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CartSuccess) {
            if (state.carts.isEmpty) {
              return const Center(child: Text("Your cart is empty 💤"));
            }

            return RefreshIndicator(
              onRefresh: () async {
                await context.read<CartCubit>().getcartcubit();
              },
              child: ListView.builder(
                itemCount: state.carts.length,
                itemBuilder: (context, index) {
                  final item = state.carts[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(item.image,
                          width: 60, height: 60, fit: BoxFit.cover),
                      title: Text(item.name),
                      subtitle: Text(
                        "Price: ${item.price}\nQuantity: ${item.quantity}",
                      ),
                    ),
                  );
                },
              ),
            );
          }

          if (state is CartFail) {
            return const Center(
                child: Text("❌ Failed to load cart or cart is empty."));
          }

          return const Center(child: Text("Something went wrong 😢"));
        },
      ),
    );
  }
}
