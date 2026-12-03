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
import 'package:emergo_server/src/generated/protocol.dart' as _iyi2voh1;
import 'package:serverpod/serverpod.dart' as _is;
import 'rmu_info.dart' as _i325s35g;

abstract class SpeciesWithRmus
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SpeciesWithRmus._({
    required this.species,
    required this.rmus,
  });

  factory SpeciesWithRmus({
    required String species,
    required List<_i325s35g.RmuInfo> rmus,
  }) = _SpeciesWithRmusImpl;

  factory SpeciesWithRmus.fromJson(Map<String, dynamic> jsonSerialization) {
    return SpeciesWithRmus(
      species: jsonSerialization['species'] as String,
      rmus: _iyi2voh1.Protocol()
          .deserialize<List<_i325s35g.RmuInfo>>(jsonSerialization['rmus']),
    );
  }

  String species;

  List<_i325s35g.RmuInfo> rmus;

  /// Returns a shallow copy of this [SpeciesWithRmus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SpeciesWithRmus copyWith({
    String? species,
    List<_i325s35g.RmuInfo>? rmus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SpeciesWithRmus',
      'species': species,
      'rmus': rmus.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SpeciesWithRmus',
      'species': species,
      'rmus': rmus.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _SpeciesWithRmusImpl extends SpeciesWithRmus {
  _SpeciesWithRmusImpl({
    required String species,
    required List<_i325s35g.RmuInfo> rmus,
  }) : super._(
          species: species,
          rmus: rmus,
        );

  /// Returns a shallow copy of this [SpeciesWithRmus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SpeciesWithRmus copyWith({
    String? species,
    List<_i325s35g.RmuInfo>? rmus,
  }) {
    return SpeciesWithRmus(
      species: species ?? this.species,
      rmus: rmus ?? this.rmus.map((e0) => e0.copyWith()).toList(),
    );
  }
}
