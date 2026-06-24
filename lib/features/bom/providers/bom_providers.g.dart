// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bom_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$bomsWithDetailsHash() => r'2824977e8b6eaedfa96cf04e2ed581174d115ab0';

/// See also [bomsWithDetails].
@ProviderFor(bomsWithDetails)
final bomsWithDetailsProvider =
    AutoDisposeStreamProvider<List<BomWithDetails>>.internal(
      bomsWithDetails,
      name: r'bomsWithDetailsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$bomsWithDetailsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef BomsWithDetailsRef = AutoDisposeStreamProviderRef<List<BomWithDetails>>;
String _$bomDetailHash() => r'35ab8a70ca04e5552c15c2710904dd868ea9ef73';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [bomDetail].
@ProviderFor(bomDetail)
const bomDetailProvider = BomDetailFamily();

/// See also [bomDetail].
class BomDetailFamily extends Family<AsyncValue<BomWithDetails?>> {
  /// See also [bomDetail].
  const BomDetailFamily();

  /// See also [bomDetail].
  BomDetailProvider call(int bomId) {
    return BomDetailProvider(bomId);
  }

  @override
  BomDetailProvider getProviderOverride(covariant BomDetailProvider provider) {
    return call(provider.bomId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'bomDetailProvider';
}

/// See also [bomDetail].
class BomDetailProvider extends AutoDisposeFutureProvider<BomWithDetails?> {
  /// See also [bomDetail].
  BomDetailProvider(int bomId)
    : this._internal(
        (ref) => bomDetail(ref as BomDetailRef, bomId),
        from: bomDetailProvider,
        name: r'bomDetailProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$bomDetailHash,
        dependencies: BomDetailFamily._dependencies,
        allTransitiveDependencies: BomDetailFamily._allTransitiveDependencies,
        bomId: bomId,
      );

  BomDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.bomId,
  }) : super.internal();

  final int bomId;

  @override
  Override overrideWith(
    FutureOr<BomWithDetails?> Function(BomDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BomDetailProvider._internal(
        (ref) => create(ref as BomDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        bomId: bomId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<BomWithDetails?> createElement() {
    return _BomDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BomDetailProvider && other.bomId == bomId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, bomId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin BomDetailRef on AutoDisposeFutureProviderRef<BomWithDetails?> {
  /// The parameter `bomId` of this provider.
  int get bomId;
}

class _BomDetailProviderElement
    extends AutoDisposeFutureProviderElement<BomWithDetails?>
    with BomDetailRef {
  _BomDetailProviderElement(super.provider);

  @override
  int get bomId => (origin as BomDetailProvider).bomId;
}

String _$allProductsHash() => r'858280c307df92075abb0a3b10fe1bf3425669b7';

/// See also [allProducts].
@ProviderFor(allProducts)
final allProductsProvider = AutoDisposeFutureProvider<List<Product>>.internal(
  allProducts,
  name: r'allProductsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allProductsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllProductsRef = AutoDisposeFutureProviderRef<List<Product>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
