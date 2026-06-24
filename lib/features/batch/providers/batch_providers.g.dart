// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$allBatchesWithDetailsHash() =>
    r'1f813b41a047ea347d2eae54d2d5a2f86382e794';

/// See also [allBatchesWithDetails].
@ProviderFor(allBatchesWithDetails)
final allBatchesWithDetailsProvider =
    AutoDisposeFutureProvider<List<BatchWithDetails>>.internal(
      allBatchesWithDetails,
      name: r'allBatchesWithDetailsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allBatchesWithDetailsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllBatchesWithDetailsRef =
    AutoDisposeFutureProviderRef<List<BatchWithDetails>>;
String _$batchDetailHash() => r'ce42f09987c1987b00f832e176524dec9f154a55';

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

/// See also [batchDetail].
@ProviderFor(batchDetail)
const batchDetailProvider = BatchDetailFamily();

/// See also [batchDetail].
class BatchDetailFamily extends Family<AsyncValue<BatchWithDetails?>> {
  /// See also [batchDetail].
  const BatchDetailFamily();

  /// See also [batchDetail].
  BatchDetailProvider call(int batchId) {
    return BatchDetailProvider(batchId);
  }

  @override
  BatchDetailProvider getProviderOverride(
    covariant BatchDetailProvider provider,
  ) {
    return call(provider.batchId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'batchDetailProvider';
}

/// See also [batchDetail].
class BatchDetailProvider extends AutoDisposeFutureProvider<BatchWithDetails?> {
  /// See also [batchDetail].
  BatchDetailProvider(int batchId)
    : this._internal(
        (ref) => batchDetail(ref as BatchDetailRef, batchId),
        from: batchDetailProvider,
        name: r'batchDetailProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$batchDetailHash,
        dependencies: BatchDetailFamily._dependencies,
        allTransitiveDependencies: BatchDetailFamily._allTransitiveDependencies,
        batchId: batchId,
      );

  BatchDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.batchId,
  }) : super.internal();

  final int batchId;

  @override
  Override overrideWith(
    FutureOr<BatchWithDetails?> Function(BatchDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BatchDetailProvider._internal(
        (ref) => create(ref as BatchDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        batchId: batchId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<BatchWithDetails?> createElement() {
    return _BatchDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BatchDetailProvider && other.batchId == batchId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, batchId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin BatchDetailRef on AutoDisposeFutureProviderRef<BatchWithDetails?> {
  /// The parameter `batchId` of this provider.
  int get batchId;
}

class _BatchDetailProviderElement
    extends AutoDisposeFutureProviderElement<BatchWithDetails?>
    with BatchDetailRef {
  _BatchDetailProviderElement(super.provider);

  @override
  int get batchId => (origin as BatchDetailProvider).batchId;
}

String _$bomForProductHash() => r'134a1bbc62602e860f0b4fa5c0bb41fdbd09da78';

/// See also [bomForProduct].
@ProviderFor(bomForProduct)
const bomForProductProvider = BomForProductFamily();

/// See also [bomForProduct].
class BomForProductFamily extends Family<AsyncValue<BomWithDetails?>> {
  /// See also [bomForProduct].
  const BomForProductFamily();

  /// See also [bomForProduct].
  BomForProductProvider call(int productId) {
    return BomForProductProvider(productId);
  }

  @override
  BomForProductProvider getProviderOverride(
    covariant BomForProductProvider provider,
  ) {
    return call(provider.productId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'bomForProductProvider';
}

/// See also [bomForProduct].
class BomForProductProvider extends AutoDisposeFutureProvider<BomWithDetails?> {
  /// See also [bomForProduct].
  BomForProductProvider(int productId)
    : this._internal(
        (ref) => bomForProduct(ref as BomForProductRef, productId),
        from: bomForProductProvider,
        name: r'bomForProductProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$bomForProductHash,
        dependencies: BomForProductFamily._dependencies,
        allTransitiveDependencies:
            BomForProductFamily._allTransitiveDependencies,
        productId: productId,
      );

  BomForProductProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.productId,
  }) : super.internal();

  final int productId;

  @override
  Override overrideWith(
    FutureOr<BomWithDetails?> Function(BomForProductRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BomForProductProvider._internal(
        (ref) => create(ref as BomForProductRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        productId: productId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<BomWithDetails?> createElement() {
    return _BomForProductProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BomForProductProvider && other.productId == productId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, productId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin BomForProductRef on AutoDisposeFutureProviderRef<BomWithDetails?> {
  /// The parameter `productId` of this provider.
  int get productId;
}

class _BomForProductProviderElement
    extends AutoDisposeFutureProviderElement<BomWithDetails?>
    with BomForProductRef {
  _BomForProductProviderElement(super.provider);

  @override
  int get productId => (origin as BomForProductProvider).productId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
