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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

/// Master data destinasi wisata Minahasa.
abstract class Destination implements _i1.SerializableModel {
  Destination._({
    this.id,
    required this.name,
    this.description,
    required this.latitude,
    required this.longitude,
    this.district,
    this.category,
    this.source,
    required this.createdAt,
  });

  factory Destination({
    int? id,
    required String name,
    String? description,
    required double latitude,
    required double longitude,
    String? district,
    String? category,
    String? source,
    required DateTime createdAt,
  }) = _DestinationImpl;

  factory Destination.fromJson(Map<String, dynamic> jsonSerialization) {
    return Destination(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      district: jsonSerialization['district'] as String?,
      category: jsonSerialization['category'] as String?,
      source: jsonSerialization['source'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Nama destinasi.
  String name;

  /// Deskripsi singkat.
  String? description;

  /// Latitude (WGS84).
  double latitude;

  /// Longitude (WGS84).
  double longitude;

  /// Kecamatan / area administratif (opsional dulu).
  String? district;

  /// Kategori (alam, budaya, kuliner, dll).
  String? category;

  /// Sumber data (mis. "excel_2026_01", "manual", dll).
  String? source;

  /// Waktu dibuat.
  DateTime createdAt;

  /// Returns a shallow copy of this [Destination]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Destination copyWith({
    int? id,
    String? name,
    String? description,
    double? latitude,
    double? longitude,
    String? district,
    String? category,
    String? source,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Destination',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'latitude': latitude,
      'longitude': longitude,
      if (district != null) 'district': district,
      if (category != null) 'category': category,
      if (source != null) 'source': source,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DestinationImpl extends Destination {
  _DestinationImpl({
    int? id,
    required String name,
    String? description,
    required double latitude,
    required double longitude,
    String? district,
    String? category,
    String? source,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         description: description,
         latitude: latitude,
         longitude: longitude,
         district: district,
         category: category,
         source: source,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Destination]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Destination copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    double? latitude,
    double? longitude,
    Object? district = _Undefined,
    Object? category = _Undefined,
    Object? source = _Undefined,
    DateTime? createdAt,
  }) {
    return Destination(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      district: district is String? ? district : this.district,
      category: category is String? ? category : this.category,
      source: source is String? ? source : this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
