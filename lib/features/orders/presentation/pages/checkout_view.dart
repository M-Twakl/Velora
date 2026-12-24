import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/price_row.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../cubit/orders_cubit.dart';
import 'order_confirmation_view.dart';

class CheckoutScreen extends StatefulWidget {
  final List<CartItemEntity> items;
  final double subtotal;
  final double shippingFee;
  final double tax;
  final double total;
  final bool clearCartOnOrder;
  final VoidCallback? onBackToHome;

  const CheckoutScreen({
    super.key,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.tax,
    required this.total,
    this.clearCartOnOrder = false,
    this.onBackToHome,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();
  final _streetController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthAuthenticated) {
      _nameController.text = authState.user.displayName;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _streetController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OrdersCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text('checkout.title'.tr(context: context))),
        body: BlocConsumer<OrdersCubit, OrdersState>(
          listener: (context, state) {
            if (state is OrdersError) {
              showSnackBar(
                msg: state.message,
                type: AnimatedSnackBarType.error,
                context: context,
              );
            } else if (state is OrderPlaced) {
              if (widget.clearCartOnOrder) {
                context.read<CartCubit>().clearCart();
              }
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) => OrderConfirmationScreen(
                    order: state.order,
                    onBackToHome: widget.onBackToHome,
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is OrdersLoading;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'checkout.shipping_address'.tr(context: context),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    AppFormField(
                      hintText: 'checkout.full_name'.tr(context: context),
                      controller: _nameController,
                      validator: AppValidators.validateRequired,
                    ),
                    const SizedBox(height: 12),
                    AppFormField(
                      hintText: 'checkout.phone'.tr(context: context),
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      validator: AppValidators.validatePhone,
                    ),
                    const SizedBox(height: 12),
                    AppFormField(
                      hintText: 'checkout.city'.tr(context: context),
                      controller: _cityController,
                      validator: AppValidators.validateRequired,
                    ),
                    const SizedBox(height: 12),
                    AppFormField(
                      hintText: 'checkout.street_address'.tr(context: context),
                      controller: _streetController,
                      validator: AppValidators.validateRequired,
                    ),
                    const SizedBox(height: 12),
                    AppFormField(
                      hintText: 'checkout.notes'.tr(context: context),
                      controller: _notesController,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'checkout.payment_method'.tr(context: context),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.payments_outlined,
                          color: AppColors.primaryColor,
                        ),
                        title: Text('checkout.cod'.tr(context: context)),
                        subtitle: Text('checkout.cod_subtitle'.tr(context: context)),
                        trailing: const Icon(
                          Icons.check_circle,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'checkout.order_summary'.tr(context: context),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            PriceRow(
                              title: 'cart.subtotal'.tr(context: context),
                              amount: '\$${widget.subtotal.toStringAsFixed(2)}',
                            ),
                            PriceRow(
                              title: 'cart.shipping_fee'.tr(context: context),
                              amount: widget.shippingFee == 0
                                  ? 'cart.free'.tr(context: context)
                                  : '\$${widget.shippingFee.toStringAsFixed(2)}',
                            ),
                            PriceRow(
                              title: 'cart.estimated_tax'.tr(context: context),
                              amount: '\$${widget.tax.toStringAsFixed(2)}',
                            ),
                            const Divider(height: 16),
                            PriceRow(
                              title: 'cart.total'.tr(context: context),
                              amount: '\$${widget.total.toStringAsFixed(2)}',
                              isBold: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    AppButton(
                      text: 'checkout.place_order'.tr(context: context),
                      isLoading: isLoading,
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.read<OrdersCubit>().placeOrder(
                            items: widget.items,
                            subtotal: widget.subtotal,
                            shippingFee: widget.shippingFee,
                            tax: widget.tax,
                            total: widget.total,
                            fullName: _nameController.text,
                            phone: _phoneController.text,
                            city: _cityController.text,
                            streetAddress: _streetController.text,
                            notes: _notesController.text,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
