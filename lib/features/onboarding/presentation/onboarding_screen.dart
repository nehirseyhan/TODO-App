import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/avatar_model.dart';
import '../../../core/providers/avatar_provider.dart';
import '../../dashboard/presentation/app_shell.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  String _gender = 'Neutral';
  String _skinColor = 'Light';
  String _eyeColor = 'Brown';
  String _hairColor = 'Black';

  final List<String> genders = ['Male', 'Female', 'Neutral'];
  final List<String> skinColors = ['Light', 'Medium', 'Dark'];
  final List<String> eyeColors = ['Brown', 'Blue', 'Green', 'Hazel'];
  final List<String> hairColors = ['Black', 'Brown', 'Blonde', 'Red'];

  Future<void> _saveAvatar() async {
    final newAvatar = AvatarModel(
      gender: _gender,
      skinColor: _skinColor,
      eyeColor: _eyeColor,
      hairColor: _hairColor,
    );
    await ref.read(avatarProvider.notifier).saveAvatar(newAvatar);

    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => AppShell()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Your Avatar')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customize your companion!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            _buildDropdown(
              'Gender',
              genders,
              _gender,
              (v) => setState(() => _gender = v!),
            ),
            const SizedBox(height: 16),
            _buildDropdown(
              'Skin Color',
              skinColors,
              _skinColor,
              (v) => setState(() => _skinColor = v!),
            ),
            const SizedBox(height: 16),
            _buildDropdown(
              'Eye Color',
              eyeColors,
              _eyeColor,
              (v) => setState(() => _eyeColor = v!),
            ),
            const SizedBox(height: 16),
            _buildDropdown(
              'Hair Color',
              hairColors,
              _hairColor,
              (v) => setState(() => _hairColor = v!),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saveAvatar,
                child: const Text('Save and Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      value: value,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
