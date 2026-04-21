//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CatalogBrand {
  /// Returns a new [CatalogBrand] instance.
  CatalogBrand({
    this.id,
    required this.brand,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? id;

  String brand;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CatalogBrand &&
    other.id == id &&
    other.brand == brand;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (brand.hashCode);

  @override
  String toString() => 'CatalogBrand[id=$id, brand=$brand]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
      json[r'brand'] = this.brand;
    return json;
  }

  /// Returns a new [CatalogBrand] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CatalogBrand? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'brand'), 'Required key "CatalogBrand[brand]" is missing from JSON.');
        assert(json[r'brand'] != null, 'Required key "CatalogBrand[brand]" has a null value in JSON.');
        return true;
      }());

      return CatalogBrand(
        id: BatchGetItemsIdsParameterInner.fromJson(json[r'id']),
        brand: mapValueOfType<String>(json, r'brand')!,
      );
    }
    return null;
  }

  static List<CatalogBrand> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CatalogBrand>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CatalogBrand.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CatalogBrand> mapFromJson(dynamic json) {
    final map = <String, CatalogBrand>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CatalogBrand.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CatalogBrand-objects as value to a dart map
  static Map<String, List<CatalogBrand>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CatalogBrand>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CatalogBrand.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'brand',
  };
}

