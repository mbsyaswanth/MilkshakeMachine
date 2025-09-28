// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blend_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(_blendProfileRepository)
const _blendProfileRepositoryProvider = _BlendProfileRepositoryProvider._();

final class _BlendProfileRepositoryProvider
    extends
        $FunctionalProvider<
          BlendProfileRepository,
          BlendProfileRepository,
          BlendProfileRepository
        >
    with $Provider<BlendProfileRepository> {
  const _BlendProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_blendProfileRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_blendProfileRepositoryHash();

  @$internal
  @override
  $ProviderElement<BlendProfileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BlendProfileRepository create(Ref ref) {
    return _blendProfileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BlendProfileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BlendProfileRepository>(value),
    );
  }
}

String _$_blendProfileRepositoryHash() =>
    r'98d9cb11157feff3318b4fa9900790b3879f21f5';

@ProviderFor(BlendProfileNotifier)
const blendProfileProvider = BlendProfileNotifierProvider._();

final class BlendProfileNotifierProvider
    extends $NotifierProvider<BlendProfileNotifier, List<BlendProfile>> {
  const BlendProfileNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blendProfileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blendProfileNotifierHash();

  @$internal
  @override
  BlendProfileNotifier create() => BlendProfileNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<BlendProfile> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<BlendProfile>>(value),
    );
  }
}

String _$blendProfileNotifierHash() =>
    r'3ad747c52a5b6a95bf9aa29a43c6c8c352bff9e0';

abstract class _$BlendProfileNotifier extends $Notifier<List<BlendProfile>> {
  List<BlendProfile> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<BlendProfile>, List<BlendProfile>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<BlendProfile>, List<BlendProfile>>,
              List<BlendProfile>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
