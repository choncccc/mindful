import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';
import '../widgets/photo_picker.dart';
import 'home_shell.dart';

/// Welcome, then name, then profile photo.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _name = TextEditingController();
  int _step = 0;
  String? _nameError;
  String? _photo;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _go(int step) {
    FocusScope.of(context).unfocus();
    setState(() => _step = step);
  }

  void _submitName() {
    if (_name.text.trim().isEmpty) {
      setState(() => _nameError = 'Please enter your name');
      return;
    }
    _go(2);
  }

  Future<void> _pick(ImageSource source) async {
    final path = await pickProfilePhoto(context, source);
    if (path != null && mounted) setState(() => _photo = path);
  }

  Future<void> _finish() async {
    setState(() => _saving = true);
    await AppScope.read(
      context,
    ).finishSetup(name: _name.text, pickedPhoto: _photo);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(fadeRoute(const HomeShell()));
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: _step == 0,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _go(_step - 1);
    },
    child: Backdrop(
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(28, 56, 28, 24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedSize(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                          alignment: Alignment.topCenter,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 450),
                            transitionBuilder: fadeThrough,
                            // Only the new step sets the height.
                            layoutBuilder: (current, previous) => Stack(
                              clipBehavior: Clip.none,
                              children: [
                                for (final old in previous)
                                  Positioned(
                                    top: 0,
                                    left: 0,
                                    right: 0,
                                    child: IgnorePointer(child: old),
                                  ),
                                ?current,
                              ],
                            ),
                            child: Column(
                              key: ValueKey(_step),
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: switch (_step) {
                                0 => _welcome(context),
                                1 => _nameStep(context),
                                _ => _photoStep(context),
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        _Dots(step: _step),
                      ],
                    ),
                  ),
                ),
              ),
              if (_step > 0)
                Positioned(
                  left: 8,
                  top: 4,
                  child: IconButton(
                    onPressed: _saving ? null : () => _go(_step - 1),
                    tooltip: 'Back',
                    color: AppColors.navy,
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );

  List<Widget> _heading(BuildContext context, String title, String subtitle) {
    final text = Theme.of(context).textTheme;
    return [
      Text(title, textAlign: TextAlign.center, style: text.headlineLarge),
      const SizedBox(height: 10),
      Text(subtitle, textAlign: TextAlign.center, style: text.bodyLarge),
      const SizedBox(height: 26),
    ];
  }

  List<Widget> _welcome(BuildContext context) => [
    const Center(
      child: SizedBox(
        width: 300,
        height: 270,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Art('mat', width: 270),
            Positioned(
              left: 0,
              bottom: 34,
              child: Art('sprig_left', width: 88),
            ),
            Positioned(
              right: 0,
              bottom: 34,
              child: Art('sprig_right', width: 88),
            ),
            Positioned(left: 52, top: 26, child: Art('heart', width: 26)),
            Positioned(right: 46, top: 44, child: Art('heart', width: 28)),
            Positioned(
              bottom: 14,
              child: Floating(child: Art('mom_sitting', height: 252)),
            ),
          ],
        ),
      ),
    ),
    const SizedBox(height: 16),
    ..._heading(
      context,
      'Welcome,\nMindful Mom,\nMindful Baby',
      'A safe space to support your mental well-being during pregnancy.',
    ),
    FilledButton(onPressed: () => _go(1), child: const Text('Get Started')),
  ];

  List<Widget> _nameStep(BuildContext context) => [
    const Center(child: Art('logo', width: 150)),
    const SizedBox(height: 24),
    ..._heading(
      context,
      'What should we call you?',
      "We'll use your name to make this space yours.",
    ),
    TextField(
      controller: _name,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.givenName],
      maxLength: 40,
      onChanged: (_) {
        if (_nameError != null) setState(() => _nameError = null);
      },
      onSubmitted: (_) => _submitName(),
      decoration: InputDecoration(
        labelText: 'Your name',
        counterText: '',
        errorText: _nameError,
        prefixIcon: const Icon(Icons.person_outline_rounded),
      ),
    ),
    const SizedBox(height: 18),
    FilledButton(onPressed: _submitName, child: const Text('Continue')),
    const SizedBox(height: 14),
    Text(
      'No account needed. Everything stays on this phone.',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodySmall,
    ),
  ];

  List<Widget> _photoStep(BuildContext context) => [
    Center(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: popIn,
        child: ProfileAvatar(key: ValueKey(_photo), path: _photo, radius: 78),
      ),
    ),
    const SizedBox(height: 24),
    ..._heading(
      context,
      _photo == null ? 'Add a profile photo' : 'Looking lovely!',
      _photo == null
          ? 'Hi ${_name.text.trim()}! Choose a photo that makes you smile.'
          : 'You can change this anytime in your profile.',
    ),
    if (_photo != null) ...[
      FilledButton(
        onPressed: _saving ? null : _finish,
        child: const Text('Continue'),
      ),
      const SizedBox(height: 12),
    ],
    OutlinedButton.icon(
      onPressed: _saving ? null : () => _pick(ImageSource.gallery),
      icon: const Icon(Icons.photo_library_outlined),
      label: const Text('Choose from gallery'),
    ),
    const SizedBox(height: 12),
    OutlinedButton.icon(
      onPressed: _saving ? null : () => _pick(ImageSource.camera),
      icon: const Icon(Icons.photo_camera_outlined),
      label: const Text('Take a photo'),
    ),
    if (_photo == null)
      TextButton(
        onPressed: _saving ? null : _finish,
        child: const Text('Skip for now'),
      ),
  ];
}

class _Dots extends StatelessWidget {
  const _Dots({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Step ${step + 1} of 3',
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 3; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            width: i == step ? 26 : 11,
            height: 11,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: i == step ? AppColors.purple : const Color(0xFFD9CBEA),
            ),
          ),
      ],
    ),
  );
}
