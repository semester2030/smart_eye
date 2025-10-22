import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import '../bloc/subscription_bloc.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String _selectedMethod = 'بطاقة ائتمان';
  final List<String> _methods = ['بطاقة ائتمان', 'مدى', 'Apple Pay', 'تحويل بنكي'];

  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _cardHolderController = TextEditingController();

  final _bankNameController = TextEditingController();
  final _ibanController = TextEditingController();
  final _accountHolderController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _cardHolderController.dispose();
    _bankNameController.dispose();
    _ibanController.dispose();
    _accountHolderController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final amount = double.tryParse(_amountController.text) ?? 0;
      context.read<SubscriptionBloc>().add(MakePayment(amount, _selectedMethod));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: BlocProvider.of<SubscriptionBloc>(context),
      child: Scaffold(
        appBar: AppBar(
          title: Text('دفع الاشتراك', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
        ),
        body: BlocConsumer<SubscriptionBloc, SubscriptionState>(
          listener: (context, state) {
            if (state is PaymentSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('تم الدفع بنجاح!', style: AppTextStyles.bodyLargeStyle)),
              );
              _amountController.clear();
              _cardNumberController.clear();
              _expiryController.clear();
              _cvvController.clear();
              _cardHolderController.clear();
              _bankNameController.clear();
              _ibanController.clear();
              _accountHolderController.clear();
            }
            if (state is SubscriptionError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('فشل الدفع: ${state.message}', style: AppTextStyles.bodyLargeStyle.copyWith(color: AppColors.error))),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    Text('المبلغ', style: AppTextStyles.titleMediumStyle),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'أدخل المبلغ (ر.س)',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'الرجاء إدخال المبلغ';
                        if (double.tryParse(value) == null) return 'الرجاء إدخال رقم صحيح';
                        if (double.parse(value) <= 0) return 'المبلغ يجب أن يكون أكبر من صفر';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    Text('طريقة الدفع', style: AppTextStyles.titleMediumStyle),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedMethod,
                      items: _methods.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                      onChanged: (v) => setState(() => _selectedMethod = v!),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_selectedMethod == 'بطاقة ائتمان' || _selectedMethod == 'مدى') ...[
                      Text('بيانات البطاقة', style: AppTextStyles.titleMediumStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _cardNumberController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'رقم البطاقة',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) {
                          if ((_selectedMethod == 'بطاقة ائتمان' || _selectedMethod == 'مدى') && (value == null || value.length < 12)) {
                            return 'الرجاء إدخال رقم البطاقة بشكل صحيح';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _expiryController,
                              keyboardType: TextInputType.datetime,
                              decoration: InputDecoration(
                                hintText: 'MM/YY',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              validator: (value) {
                                if ((_selectedMethod == 'بطاقة ائتمان' || _selectedMethod == 'مدى') && (value == null || value.isEmpty)) {
                                  return 'تاريخ الانتهاء مطلوب';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: _cvvController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'CVV',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              validator: (value) {
                                if ((_selectedMethod == 'بطاقة ائتمان' || _selectedMethod == 'مدى') && (value == null || value.length < 3)) {
                                  return 'CVV غير صحيح';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _cardHolderController,
                        decoration: InputDecoration(
                          hintText: 'اسم حامل البطاقة',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) {
                          if ((_selectedMethod == 'بطاقة ائتمان' || _selectedMethod == 'مدى') && (value == null || value.isEmpty)) {
                            return 'اسم حامل البطاقة مطلوب';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (_selectedMethod == 'تحويل بنكي') ...[
                      Text('بيانات التحويل البنكي', style: AppTextStyles.titleMediumStyle),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _bankNameController,
                        decoration: InputDecoration(
                          hintText: 'اسم البنك',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) {
                          if (_selectedMethod == 'تحويل بنكي' && (value == null || value.isEmpty)) {
                            return 'اسم البنك مطلوب';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _ibanController,
                        decoration: InputDecoration(
                          hintText: 'رقم الآيبان',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) {
                          if (_selectedMethod == 'تحويل بنكي' && (value == null || value.length < 10)) {
                            return 'رقم الآيبان غير صحيح';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _accountHolderController,
                        decoration: InputDecoration(
                          hintText: 'اسم صاحب الحساب',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) {
                          if (_selectedMethod == 'تحويل بنكي' && (value == null || value.isEmpty)) {
                            return 'اسم صاحب الحساب مطلوب';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          textStyle: AppTextStyles.titleMediumStyle.copyWith(color: AppColors.white),
                        ),
                        onPressed: state is SubscriptionLoading ? null : _submit,
                        child: state is SubscriptionLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('دفع'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        backgroundColor: AppColors.background,
      ),
    );
  }
}
