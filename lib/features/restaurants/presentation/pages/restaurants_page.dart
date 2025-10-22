import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/restaurant_bloc.dart';
import '../bloc/restaurant_event.dart';
import '../bloc/restaurant_state.dart';
import '../../../../injection_container.dart' as di;

class RestaurantsPage extends StatelessWidget {
  const RestaurantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<RestaurantBloc>()..add(GetRestaurantsEvent()),
      child: const RestaurantsView(),
    );
  }
}

class RestaurantsView extends StatelessWidget {
  const RestaurantsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة المطاعم والفروع'),
      ),
      body: BlocConsumer<RestaurantBloc, RestaurantState>(
        listener: (context, state) {
          if (state is RestaurantError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is RestaurantLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is RestaurantsLoaded) {
            if (state.restaurants.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.restaurant_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'لا توجد مطاعم حالياً',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        // إضافة مطعم جديد
                      },
                      child: const Text('إضافة مطعم جديد'),
                    ),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                context.read<RestaurantBloc>().add(GetRestaurantsEvent());
              },
              child: ListView.builder(
                itemCount: state.restaurants.length,
                padding: const EdgeInsets.all(8),
                itemBuilder: (context, index) {
                  final restaurant = state.restaurants[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(
                        restaurant.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.location_on, size: 16),
                              const SizedBox(width: 4),
                              Expanded(child: Text(restaurant.address)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.restaurant_menu, size: 16),
                              const SizedBox(width: 4),
                              Text(restaurant.cuisineType),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, size: 16),
                              const SizedBox(width: 4),
                              Text('${restaurant.rating} (${restaurant.reviewCount} تقييم)'),
                            ],
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Switch(
                            value: restaurant.isActive,
                            onChanged: (value) {
                              context.read<RestaurantBloc>().add(
                                    ToggleRestaurantStatusEvent(
                                      id: restaurant.id,
                                      isActive: value,
                                    ),
                                  );
                            },
                          ),
                          Text(
                            restaurant.isActive ? 'نشط' : 'غير نشط',
                            style: TextStyle(
                              color: restaurant.isActive ? Colors.green : Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/restaurant-dashboard',
                          arguments: restaurant.id,
                        );
                      },
                    ),
                  );
                },
              ),
            );
          }
          return const Center(
            child: Text('حدث خطأ في تحميل البيانات'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // إضافة مطعم جديد
        },
        child: const Icon(Icons.add),
      ),
    );
  }
} 