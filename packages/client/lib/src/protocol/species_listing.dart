/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:emergo_client/src/protocol/protocol.dart' as _iyxn3951;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'species_with_rmus.dart' as _iarca5an;

abstract class SpeciesListing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SpeciesListing._({required this.species});

  factory SpeciesListing({required List<_iarca5an.SpeciesWithRmus> species}) =
      _SpeciesListingImpl;

  factory SpeciesListing.fromJson(Map<String, dynamic> jsonSerialization) {
    return SpeciesListing(
      species: _iyxn3951.Protocol()
          .deserialize<List<_iarca5an.SpeciesWithRmus>>(
            jsonSerialization['species'],
          ),
    );
  }

  List<_iarca5an.SpeciesWithRmus> species;

  /// Returns a shallow copy of this [SpeciesListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SpeciesListing copyWith({List<_iarca5an.SpeciesWithRmus>? species});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SpeciesListing',
      'species': species.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SpeciesListing',
      'species': species.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SpeciesListingImpl extends SpeciesListing {
  _SpeciesListingImpl({required List<_iarca5an.SpeciesWithRmus> species})
    : super._(species: species);

  /// Returns a shallow copy of this [SpeciesListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SpeciesListing copyWith({List<_iarca5an.SpeciesWithRmus>? species}) {
    return SpeciesListing(
      species: species ?? this.species.map((e0) => e0.copyWith()).toList(),
    );
  }
}
