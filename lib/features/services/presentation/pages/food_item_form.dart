import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../bloc/services_bloc.dart';

class FoodItemForm extends StatefulWidget {
  final FoodItem? item;
  final List<FoodCategory> categories;

  const FoodItemForm({
    super.key,
    this.item,
    required this.categories,
  });

  @override
  State<FoodItemForm> createState() => _FoodItemFormState();
}

class _FoodItemFormState extends State<FoodItemForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _preparationTimeController;
  late String _selectedCategoryId;
  late bool _isAvailable;
  final List<String> _ingredients = [];
  final Map<String, double> _nutritionalInfo = {};

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item?.name);
    _descriptionController = TextEditingController(text: widget.item?.description);
    _priceController = TextEditingController(
      text: widget.item?.price.toString() ?? '',
    );
    _preparationTimeController = TextEditingController(
      text: widget.item?.preparationTime.toString() ?? '',
    );
    _selectedCategoryId = widget.item?.categoryId ?? widget.categories.first.id;
    _isAvailable = widget.item?.isAvailable ?? true;
    if (widget.item != null) {
      _ingredients.addAll(widget.item!.ingredients);
      _nutritionalInfo.addAll(widget.item!.nutritionalInfo);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _preparationTimeController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final item = FoodItem(
        id: widget.item?.id ?? DateTime.now().toString(),
        name: _nameController.text,
        description: _descriptionController.text,
        price: double.parse(_priceController.text),
        categoryId: _selectedCategoryId,
        isAvailable: _isAvailable,
        ingredients: _ingredients,
        nutritionalInfo: _nutritionalInfo,
        preparationTime: double.parse(_preparationTimeController.text),
      );

      if (widget.item == null) {
        context.read<FoodServiceBloc>().add(AddFoodItemEvent(item));
      } else {
        context.read<FoodServiceBloc>().add(UpdateFoodItemEvent(item));
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.item == null ? 'إضافة عنصر جديد' : 'تعديل العنصر',
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'اسم العنصر',
                  hintText: 'أدخل اسم العنصر',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال اسم العنصر';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'الوصف',
                  hintText: 'أدخل وصف العنصر',
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال وصف العنصر';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _priceController,
                      decoration: const InputDecoration(
                        labelText: 'السعر',
                        hintText: 'أدخل السعر',
                        prefixText: 'ريال ',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال السعر';
                        }
                        if (double.tryParse(value) == null) {
                          return 'الرجاء إدخال رقم صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _preparationTimeController,
                      decoration: const InputDecoration(
                        labelText: 'وقت التحضير',
                        hintText: 'أدخل وقت التحضير',
                        suffixText: ' دقيقة',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال وقت التحضير';
                        }
                        if (double.tryParse(value) == null) {
                          return 'الرجاء إدخال رقم صحيح';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategoryId,
                decoration: const InputDecoration(
                  labelText: 'الصنف',
                ),
                items: widget.categories.map((category) {
                  return DropdownMenuItem(
                    value: category.id,
                    child: Text(category.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategoryId = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('متوفر'),
                value: _isAvailable,
                onChanged: (value) {
                  setState(() {
                    _isAvailable = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              Text(
                'المكونات',
                style: AppTextStyles.titleMediumStyle,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  ..._ingredients.map((ingredient) {
                    return Chip(
                      label: Text(ingredient),
                      onDeleted: () {
                        setState(() {
                          _ingredients.remove(ingredient);
                        });
                      },
                    );
                  }),
                  ActionChip(
                    label: const Text('إضافة'),
                    onPressed: () {
                      // TODO: Implement add ingredient dialog
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'القيم الغذائية',
                style: AppTextStyles.titleMediumStyle,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  ..._nutritionalInfo.entries.map((entry) {
                    return Chip(
                      label: Text('${entry.key}: ${entry.value}'),
                      onDeleted: () {
                        setState(() {
                          _nutritionalInfo.remove(entry.key);
                        });
                      },
                    );
                  }),
                  ActionChip(
                    label: const Text('إضافة'),
                    onPressed: () {
                      // TODO: Implement add nutritional info dialog
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: _submitForm,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: Text(
            widget.item == null ? 'إضافة' : 'حفظ التغييرات',
            style: AppTextStyles.buttonStyle.copyWith(
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
} 