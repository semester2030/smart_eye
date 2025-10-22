import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class ServicesEvent extends Equatable {
  const ServicesEvent();

  @override
  List<Object?> get props => [];
}

class LoadServicesEvent extends ServicesEvent {}

// States
abstract class ServicesState extends Equatable {
  const ServicesState();

  @override
  List<Object?> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<ServiceEntity> services;

  const ServicesLoaded(this.services);

  @override
  List<Object?> get props => [services];
}

class ServicesError extends ServicesState {
  final String message;

  const ServicesError(this.message);

  @override
  List<Object?> get props => [message];
}

// Entity
class ServiceEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final ServiceType type;
  final ServiceStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ServiceEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        type,
        status,
        createdAt,
        updatedAt,
      ];
}

enum ServiceType {
  foodService,
  cleaning,
  maintenance,
  customerSupport,
  delivery,
}

enum ServiceStatus {
  active,
  inactive,
  maintenance,
}

// Bloc
class ServicesBloc extends Bloc<ServicesEvent, ServicesState> {
  ServicesBloc() : super(ServicesInitial()) {
    on<LoadServicesEvent>(_onLoadServices);
  }

  Future<void> _onLoadServices(
    LoadServicesEvent event,
    Emitter<ServicesState> emit,
  ) async {
    emit(ServicesLoading());
    try {
      // TODO: Implement actual service loading logic
      final services = [
        ServiceEntity(
          id: '1',
          name: 'خدمة الطعام',
          description: 'إدارة تقديم الطعام والمشروبات',
          type: ServiceType.foodService,
          status: ServiceStatus.active,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        ServiceEntity(
          id: '2',
          name: 'خدمة النظافة',
          description: 'إدارة نظافة المطعم والمعدات',
          type: ServiceType.cleaning,
          status: ServiceStatus.active,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        ServiceEntity(
          id: '3',
          name: 'خدمة الصيانة',
          description: 'إدارة صيانة المعدات والأجهزة',
          type: ServiceType.maintenance,
          status: ServiceStatus.maintenance,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        ServiceEntity(
          id: '4',
          name: 'خدمة العملاء',
          description: 'إدارة طلبات وشكاوى العملاء',
          type: ServiceType.customerSupport,
          status: ServiceStatus.active,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        ServiceEntity(
          id: '5',
          name: 'خدمة التوصيل',
          description: 'إدارة طلبات التوصيل',
          type: ServiceType.delivery,
          status: ServiceStatus.active,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];
      emit(ServicesLoaded(services));
    } catch (e) {
      emit(ServicesError(e.toString()));
    }
  }
}

// Events
abstract class FoodServiceEvent extends Equatable {
  const FoodServiceEvent();

  @override
  List<Object?> get props => [];
}

class LoadFoodMenuEvent extends FoodServiceEvent {}
class AddFoodItemEvent extends FoodServiceEvent {
  final FoodItem item;
  const AddFoodItemEvent(this.item);

  @override
  List<Object?> get props => [item];
}

class UpdateFoodItemEvent extends FoodServiceEvent {
  final FoodItem item;
  const UpdateFoodItemEvent(this.item);

  @override
  List<Object?> get props => [item];
}

class DeleteFoodItemEvent extends FoodServiceEvent {
  final String itemId;
  const DeleteFoodItemEvent(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

// States
abstract class FoodServiceState extends Equatable {
  const FoodServiceState();

  @override
  List<Object?> get props => [];
}

class FoodServiceInitial extends FoodServiceState {}
class FoodServiceLoading extends FoodServiceState {}

class FoodServiceLoaded extends FoodServiceState {
  final List<FoodItem> menu;
  final List<FoodCategory> categories;

  const FoodServiceLoaded({
    required this.menu,
    required this.categories,
  });

  @override
  List<Object?> get props => [menu, categories];
}

class FoodServiceError extends FoodServiceState {
  final String message;
  const FoodServiceError(this.message);

  @override
  List<Object?> get props => [message];
}

// Models
class FoodItem extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String categoryId;
  final bool isAvailable;
  final String? imageUrl;
  final List<String> ingredients;
  final Map<String, double> nutritionalInfo;
  final double preparationTime;

  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    required this.isAvailable,
    this.imageUrl,
    required this.ingredients,
    required this.nutritionalInfo,
    required this.preparationTime,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    categoryId,
    isAvailable,
    imageUrl,
    ingredients,
    nutritionalInfo,
    preparationTime,
  ];

  FoodItem copyWith({
    String? name,
    String? description,
    double? price,
    String? categoryId,
    bool? isAvailable,
    String? imageUrl,
    List<String>? ingredients,
    Map<String, double>? nutritionalInfo,
    double? preparationTime,
  }) {
    return FoodItem(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      categoryId: categoryId ?? this.categoryId,
      isAvailable: isAvailable ?? this.isAvailable,
      imageUrl: imageUrl ?? this.imageUrl,
      ingredients: ingredients ?? this.ingredients,
      nutritionalInfo: nutritionalInfo ?? this.nutritionalInfo,
      preparationTime: preparationTime ?? this.preparationTime,
    );
  }
}

class FoodCategory extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;

  const FoodCategory({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, description, imageUrl];
}

// Bloc
class FoodServiceBloc extends Bloc<FoodServiceEvent, FoodServiceState> {
  FoodServiceBloc() : super(FoodServiceInitial()) {
    on<LoadFoodMenuEvent>(_onLoadFoodMenu);
    on<AddFoodItemEvent>(_onAddFoodItem);
    on<UpdateFoodItemEvent>(_onUpdateFoodItem);
    on<DeleteFoodItemEvent>(_onDeleteFoodItem);
  }

  Future<void> _onLoadFoodMenu(
    LoadFoodMenuEvent event,
    Emitter<FoodServiceState> emit,
  ) async {
    emit(FoodServiceLoading());
    try {
      // TODO: Implement actual API call
      final menu = [
        FoodItem(
          id: '1',
          name: 'برجر لحم',
          description: 'برجر لحم مشوي مع جبنة وخضروات',
          price: 45.0,
          categoryId: '1',
          isAvailable: true,
          ingredients: ['لحم', 'خبز', 'جبنة', 'خس', 'طماطم'],
          nutritionalInfo: {
            'سعرات': 650,
            'بروتين': 35,
            'دهون': 25,
          },
          preparationTime: 15,
        ),
      ];

      final categories = [
        FoodCategory(
          id: '1',
          name: 'برجر',
          description: 'تشكيلة متنوعة من البرجر',
        ),
      ];

      emit(FoodServiceLoaded(menu: menu, categories: categories));
    } catch (e) {
      emit(FoodServiceError('فشل في تحميل قائمة الطعام'));
    }
  }

  Future<void> _onAddFoodItem(
    AddFoodItemEvent event,
    Emitter<FoodServiceState> emit,
  ) async {
    if (state is FoodServiceLoaded) {
      final currentState = state as FoodServiceLoaded;
      try {
        // TODO: Implement actual API call
        final updatedMenu = List<FoodItem>.from(currentState.menu)
          ..add(event.item);
        emit(FoodServiceLoaded(
          menu: updatedMenu,
          categories: currentState.categories,
        ));
      } catch (e) {
        emit(FoodServiceError('فشل في إضافة العنصر'));
      }
    }
  }

  Future<void> _onUpdateFoodItem(
    UpdateFoodItemEvent event,
    Emitter<FoodServiceState> emit,
  ) async {
    if (state is FoodServiceLoaded) {
      final currentState = state as FoodServiceLoaded;
      try {
        // TODO: Implement actual API call
        final updatedMenu = List<FoodItem>.from(currentState.menu);
        final index = updatedMenu.indexWhere((item) => item.id == event.item.id);
        if (index != -1) {
          updatedMenu[index] = event.item;
          emit(FoodServiceLoaded(
            menu: updatedMenu,
            categories: currentState.categories,
          ));
        }
      } catch (e) {
        emit(FoodServiceError('فشل في تحديث العنصر'));
      }
    }
  }

  Future<void> _onDeleteFoodItem(
    DeleteFoodItemEvent event,
    Emitter<FoodServiceState> emit,
  ) async {
    if (state is FoodServiceLoaded) {
      final currentState = state as FoodServiceLoaded;
      try {
        // TODO: Implement actual API call
        final updatedMenu = List<FoodItem>.from(currentState.menu)
          ..removeWhere((item) => item.id == event.itemId);
        emit(FoodServiceLoaded(
          menu: updatedMenu,
          categories: currentState.categories,
        ));
      } catch (e) {
        emit(FoodServiceError('فشل في حذف العنصر'));
      }
    }
  }
}