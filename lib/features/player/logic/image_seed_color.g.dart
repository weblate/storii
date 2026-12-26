// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_seed_color.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(imageSeedColor)
final imageSeedColorProvider = ImageSeedColorFamily._();

final class ImageSeedColorProvider
    extends $FunctionalProvider<AsyncValue<Color?>, Color?, FutureOr<Color?>>
    with $FutureModifier<Color?>, $FutureProvider<Color?> {
  ImageSeedColorProvider._({
    required ImageSeedColorFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'imageSeedColorProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$imageSeedColorHash();

  @override
  String toString() {
    return r'imageSeedColorProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Color?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Color?> create(Ref ref) {
    final argument = this.argument as String;
    return imageSeedColor(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ImageSeedColorProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$imageSeedColorHash() => r'ea38ea97d9621af0b46955adffb7a84a44213cc6';

final class ImageSeedColorFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Color?>, String> {
  ImageSeedColorFamily._()
    : super(
        retry: null,
        name: r'imageSeedColorProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ImageSeedColorProvider call(String coverUrl) =>
      ImageSeedColorProvider._(argument: coverUrl, from: this);

  @override
  String toString() => r'imageSeedColorProvider';
}
