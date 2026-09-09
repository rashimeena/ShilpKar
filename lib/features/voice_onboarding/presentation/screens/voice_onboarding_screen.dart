import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../providers/voice_onboarding_provider.dart';

/// Screen 3: Artisan Voice Onboarding Screen
/// Takes inputs by voice, auto-fills profile fields, allows editing/confirmation, then proceeds to Dashboard.
class VoiceOnboardingScreen extends ConsumerStatefulWidget {
  const VoiceOnboardingScreen({super.key});

  @override
  ConsumerState<VoiceOnboardingScreen> createState() => _VoiceOnboardingScreenState();
}

class _VoiceOnboardingScreenState extends ConsumerState<VoiceOnboardingScreen> {
  late TextEditingController _nameController;
  late TextEditingController _craftController;
  late TextEditingController _locationController;
  late TextEditingController _expController;
  bool _isInitialized = false;
  Locale? _lastLocale;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _craftController = TextEditingController();
    _locationController = TextEditingController();
    _expController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentLocale = Localizations.localeOf(context);
    final l10n = context.l10n;
    final state = ref.read(voiceOnboardingProvider);

    if (!_isInitialized || _lastLocale != currentLocale) {
      if (!state.hasSpoken) {
        _nameController.text = l10n.demoArtisanName;
        _craftController.text = l10n.demoCraft;
        _locationController.text = l10n.demoLocation;
        _expController.text = l10n.demoExperience;
      }
      _lastLocale = currentLocale;
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _craftController.dispose();
    _locationController.dispose();
    _expController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(voiceOnboardingProvider);
    final l10n = context.l10n;

    // Sync state if voice updated values
    if (state.hasSpoken) {
      if (_nameController.text != state.artisanName && state.artisanName.isNotEmpty) {
        _nameController.text = state.artisanName;
      }
      if (_craftController.text != state.craftCategory && state.craftCategory.isNotEmpty) {
        _craftController.text = state.craftCategory;
      }
      if (_locationController.text != state.location && state.location.isNotEmpty) {
        _locationController.text = state.location;
      }
      if (_expController.text != state.experience && state.experience.isNotEmpty) {
        _expController.text = state.experience;
      }
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.warmCream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.warmCream,
        appBar: ShilpkaarTopBar(
          screenLabel: l10n.voiceOnboardingTitle,
          subtitle: l10n.voiceOnboardingSubtitle,
        ),
        body: Container(
          color: AppColors.warmCream,
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              // Subtle artisan texture canvas background
              Positioned.fill(
                child: Container(
                  color: AppColors.warmCream,
                  child: Opacity(
                    opacity: 0.06,
                    child: Image.asset(
                      'assets/images/artisan_texture.jpg',
                      fit: BoxFit.cover,
                      repeat: ImageRepeat.repeat,
                      errorBuilder: (context, error, _) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),

              // Main scrollable content
              SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(18.0, 16.0, 18.0, 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── 1. Hero Voice Mic Card ──
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF521C0E), // Deep dark rust
                              Color(0xFF3B1208), // Dark maroon
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.deepRust.withValues(alpha: 0.2),
                              blurRadius: 14,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Glowing Mic Button
                            GestureDetector(
                              onTap: () {
                                final langCode = Localizations.localeOf(context).languageCode;
                                ref.read(voiceOnboardingProvider.notifier).toggleListening(languageCode: langCode);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  color: state.isListening ? AppColors.error : AppColors.warmTerracotta,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: (state.isListening ? AppColors.error : AppColors.warmTerracotta)
                                          .withValues(alpha: 0.45),
                                      blurRadius: 20,
                                      spreadRadius: 4,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  state.isListening ? Icons.stop : Icons.mic,
                                  color: AppColors.surfaceWhite,
                                  size: 34,
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Title
                            Text(
                              state.isListening
                                  ? l10n.voiceProfileTitleListening
                                  : (state.hasSpoken ? l10n.voiceProfileTitleRecorded : l10n.voiceProfileTitle),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppColors.warmSand,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 4),

                            // Subtitle instruction
                            Text(
                              state.isListening
                                  ? l10n.voiceProfileHintListening
                                  : l10n.voiceProfileHint,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.warmCream.withValues(alpha: 0.85),
                              ),
                            ),

                            if (state.transcription.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: AppColors.warmSand.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.3)),
                                ),
                                child: Text(
                                  '"${state.transcription}"',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontStyle: FontStyle.italic,
                                    color: AppColors.warmCream,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Section Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.voiceAutoFilledHeader,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.deepRust,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.forestGreen.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle, size: 13, color: AppColors.forestGreen),
                                const SizedBox(width: 4),
                                Text(
                                  l10n.autoFilledCheck,
                                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.forestGreen),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // ── 2. Profile Input Fields ──
                      _ProfileInputField(
                        label: l10n.artisanNameLabel,
                        icon: Icons.person_outline_rounded,
                        controller: _nameController,
                        onChanged: (v) => ref.read(voiceOnboardingProvider.notifier).updateArtisanName(v),
                      ),
                      const SizedBox(height: 12),

                      _ProfileInputField(
                        label: l10n.craftAndArtformLabel,
                        icon: Icons.palette_outlined,
                        controller: _craftController,
                        onChanged: (v) => ref.read(voiceOnboardingProvider.notifier).updateCraftCategory(v),
                      ),
                      const SizedBox(height: 12),

                      _ProfileInputField(
                        label: l10n.cityAndStateLabel,
                        icon: Icons.location_on_outlined,
                        controller: _locationController,
                        onChanged: (v) => ref.read(voiceOnboardingProvider.notifier).updateLocation(v),
                      ),
                      const SizedBox(height: 12),

                      _ProfileInputField(
                        label: l10n.craftExperienceLabel,
                        icon: Icons.workspace_premium_outlined,
                        controller: _expController,
                        onChanged: (v) => ref.read(voiceOnboardingProvider.notifier).updateExperience(v),
                      ),
                      const SizedBox(height: 22),

                      // ── 3. Confirmation CTA Button ──
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.warmTerracotta,
                            foregroundColor: AppColors.surfaceWhite,
                            elevation: 4,
                            shadowColor: AppColors.warmTerracotta.withValues(alpha: 0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {
                            context.go('/dashboard');
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  l10n.yesCorrectCta,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.surfaceWhite,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward_rounded, size: 20),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Single profile input field item with label & icon
class _ProfileInputField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _ProfileInputField({
    required this.label,
    required this.icon,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.deepRust.withValues(alpha: 0.3),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: AppColors.deepRust),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepBronze.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          TextField(
            controller: controller,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.deepRust,
            ),
            decoration: const InputDecoration(
              isDense: true,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              contentPadding: EdgeInsets.only(top: 4, bottom: 4),
            ),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

