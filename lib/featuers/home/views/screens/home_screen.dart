import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/cubit/cart_cubit.dart';
import '../../../favorite/cubit/fav_state_cubit.dart';
import '../../cubit/lap_cubit.dart';
import '../../profile/cubit/profile_cubit.dart';
import '../../profile/views/screens/profile_screen.dart';
import 'cart_screen.dart';
import 'deatails_screen.dart';
import 'fav_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "💻 Laptops",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        elevation: 4,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              final favCubit = context.read<FavoritesCubit>();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: favCubit,
                    child: const FavScreen(),
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (_) => CartCubit()..getcartcubit(),
                    child: const CartScreen(),
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_rounded, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (_) => ProfileCubit()..getProfileCubit(),
                    child: const ProfileScreen(),
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: BlocBuilder<LapCubit, LapState>(
        builder: (context, state) {
          if (state is LapLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          } else if (state is LapSuccess) {
            final laptops = state.laptops;

            return RefreshIndicator(
              color: Colors.blueAccent,
              onRefresh: () async {
                await context.read<LapCubit>().fetchLapsCubit();
              },
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: laptops.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // عدد الأعمدة
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75, // تناسب العرض مع الارتفاع
                ),
                itemBuilder: (context, index) {
                  final lap = laptops[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(laptop: lap),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Hero(
                            tag: lap.image,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16),
                              ),
                              child: Image.network(
                                lap.image,
                                height: 130,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lap.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blueAccent,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "\$${lap.price}",
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.favorite_border,
                                        color: Colors.redAccent,
                                        size: 22,
                                      ),
                                      onPressed: () {
                                        context
                                            .read<FavoritesCubit>()
                                            .addFavCubit(productId: lap.id);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: const Text(
                                                "Added to favorites ❤️"),
                                            backgroundColor: Colors.redAccent
                                                .withOpacity(0.8),
                                          ),
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add_shopping_cart,
                                        color: Colors.green,
                                        size: 22,
                                      ),
                                      onPressed: () {
                                        context
                                            .read<CartCubit>()
                                            .addcartcubit(productId: lap.id);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content:
                                            const Text("Added to cart 🛒"),
                                            backgroundColor:
                                            Colors.green.withOpacity(0.8),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          } else if (state is LapFail) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "⚠️ Failed to load laptops.",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      context.read<LapCubit>().fetchLapsCubit();
                    },
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          } else {
            return const Center(
                child: Text(
                  "Start exploring laptops 💻",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ));
          }
        },
      ),
    );
  }
}
