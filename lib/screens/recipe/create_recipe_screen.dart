import 'package:flutter/material.dart';
import '../../config.dart';

class CreateRecipeScreen extends StatelessWidget {
  const CreateRecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create recipe'), backgroundColor: Colors.transparent, elevation: 0, foregroundColor: AppColors.text),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add new recipe', style: AppTextStyles.heading),
            const SizedBox(height: 18),
            _buildField(label: 'Recipe name'),
            const SizedBox(height: 16),
            _buildField(label: 'Description', maxLines: 4),
            const SizedBox(height: 16),
            _buildField(label: 'Cook time (min)'),
            const SizedBox(height: 16),
            _buildField(label: 'Calories'),
            const SizedBox(height: 16),
            _buildField(label: 'Category'),
            const SizedBox(height: 16),
            _buildField(label: 'Ingredients'),
            const SizedBox(height: 16),
            _buildField(label: 'Instructions'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.large)), padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Save recipe', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({required String label, int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.medium), borderSide: BorderSide.none),
      ),
    );
  }
}
