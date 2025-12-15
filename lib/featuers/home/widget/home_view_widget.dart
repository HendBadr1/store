import 'package:flutter/material.dart';
import '../models/lap_model.dart';

class HomeViewWidget extends StatelessWidget {
  final List<LapModel> laptops;

  const HomeViewWidget ({super.key, required this.laptops});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: laptops.length,
      itemBuilder: (context, index) {
        final lap = laptops[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Image.network(
              lap.image,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(lap.name),
            subtitle: Text("Price: \$${lap.price}"),
          ),
        );
      },
    );
  }
}
