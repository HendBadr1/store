import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../favorite/cubit/fav_state_cubit.dart';
import '../../../favorite/cubit/fav_state_state.dart';

class FavScreen extends StatefulWidget {
  const FavScreen({super.key});

  @override
  State<FavScreen> createState() => _FavScreenState();
}

class _FavScreenState extends State<FavScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().getfavcubit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        centerTitle: true,
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FavSucessState) {
            if (state.list.isEmpty) {
              return const Center(
                  child: Text("Your favorites list is empty 💤"));
            }

            return RefreshIndicator(
              onRefresh: () async {
                await context.read<FavoritesCubit>().getfavcubit();
              },
              child: ListView.builder(
                itemCount: state.list.length,
                itemBuilder: (context, index) {
                  final item = state.list[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(item.image,
                          width: 60, height: 60, fit: BoxFit.cover),
                      title: Text(item.name),
                      subtitle: Text(item.status),
                    ),
                  );
                },
              ),
            );
          }

          if (state is FavFailureState) {
            return const Center(
                child:
                    Text("❌ Failed to load favorites or your list is empty."));
          }

          return const Center(child: Text("Something went wrong 😢"));
        },
      ),
    );
  }
}
