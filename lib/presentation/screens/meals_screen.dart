import 'package:flutter/material.dart';

import '../../core/widgets/system_widgets.dart';
import '../../data/seed/seed_data.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Meals', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const Wrap(spacing: 8, runSpacing: 8, children: [Pill('2050 kcal'), Pill('160g protein'), Pill('190-210g carbs'), Pill('60-65g fat'), Pill('3.5-4 L water')]),
        const SectionHeader('Meal Options'),
        for (final meal in SeedData.meals)
          AppListCard(title: '${meal.meal}: ${meal.name}', subtitle: '${meal.items.join(', ')}\n${meal.protein}${meal.notes == null ? '' : ' | ${meal.notes}'}', icon: Icons.restaurant_menu_outlined),
        const SectionHeader('Hydration'),
        const AppListCard(title: 'Daily water schedule', subtitle: 'Wake 500 ml, breakfast 300 ml, lunch 500 ml, workout 750 ml, dinner 500 ml, before bed 300 ml.', icon: Icons.water_drop_outlined),
        const SectionHeader('Grocery List'),
        Wrap(spacing: 8, runSpacing: 8, children: [for (final item in SeedData.grocery) Pill(item)]),
        const SectionHeader('Restaurant Rules'),
        const AppListCard(title: 'Good choices', subtitle: 'Grilled chicken, chicken tikka, tandoori chicken, shawarma plate, paneer tikka, fish grill, egg curry, dal, roti.', icon: Icons.thumb_up_alt_outlined),
        const AppListCard(title: 'Avoid', subtitle: 'Biryani, butter chicken, cream curries, pizza, burgers, fries, soft drinks, desserts.', icon: Icons.block_outlined),
      ],
    );
  }
}
