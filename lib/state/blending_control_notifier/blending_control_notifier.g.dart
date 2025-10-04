// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blending_control_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BlendingControlNotifier)
const blendingControlProvider = BlendingControlNotifierProvider._();

final class BlendingControlNotifierProvider
    extends $NotifierProvider<BlendingControlNotifier, BlendingState> {
  const BlendingControlNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blendingControlProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blendingControlNotifierHash();

  @$internal
  @override
  BlendingControlNotifier create() => BlendingControlNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BlendingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BlendingState>(value),
    );
  }
}

String _$blendingControlNotifierHash() =>
    r'8768db38b7f1ebb7eebc759f7aee87b0d322270b';

abstract class _$BlendingControlNotifier extends $Notifier<BlendingState> {
  BlendingState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<BlendingState, BlendingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BlendingState, BlendingState>,
              BlendingState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
