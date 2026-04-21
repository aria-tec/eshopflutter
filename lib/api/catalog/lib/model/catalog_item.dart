//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CatalogItem {
  /// Returns a new [CatalogItem] instance.
  CatalogItem({
    this.id,
    required this.name,
    this.description,
    this.price,
    this.pictureFileName,
    this.catalogTypeId,
    this.catalogType,
    this.catalogBrandId,
    this.catalogBrand,
    this.availableStock,
    this.restockThreshold,
    this.maxStockThreshold,
    this.onReorder,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? id;

  String name;

  String? description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  CatalogItemPrice? price;

  String? pictureFileName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? catalogTypeId;

  CatalogType? catalogType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? catalogBrandId;

  CatalogBrand? catalogBrand;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? availableStock;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? restockThreshold;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BatchGetItemsIdsParameterInner? maxStockThreshold;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? onReorder;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CatalogItem &&
    other.id == id &&
    other.name == name &&
    other.description == description &&
    other.price == price &&
    other.pictureFileName == pictureFileName &&
    other.catalogTypeId == catalogTypeId &&
    other.catalogType == catalogType &&
    other.catalogBrandId == catalogBrandId &&
    other.catalogBrand == catalogBrand &&
    other.availableStock == availableStock &&
    other.restockThreshold == restockThreshold &&
    other.maxStockThreshold == maxStockThreshold &&
    other.onReorder == onReorder;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (name.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (pictureFileName == null ? 0 : pictureFileName!.hashCode) +
    (catalogTypeId == null ? 0 : catalogTypeId!.hashCode) +
    (catalogType == null ? 0 : catalogType!.hashCode) +
    (catalogBrandId == null ? 0 : catalogBrandId!.hashCode) +
    (catalogBrand == null ? 0 : catalogBrand!.hashCode) +
    (availableStock == null ? 0 : availableStock!.hashCode) +
    (restockThreshold == null ? 0 : restockThreshold!.hashCode) +
    (maxStockThreshold == null ? 0 : maxStockThreshold!.hashCode) +
    (onReorder == null ? 0 : onReorder!.hashCode);

  @override
  String toString() => 'CatalogItem[id=$id, name=$name, description=$description, price=$price, pictureFileName=$pictureFileName, catalogTypeId=$catalogTypeId, catalogType=$catalogType, catalogBrandId=$catalogBrandId, catalogBrand=$catalogBrand, availableStock=$availableStock, restockThreshold=$restockThreshold, maxStockThreshold=$maxStockThreshold, onReorder=$onReorder]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
      json[r'name'] = this.name;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.pictureFileName != null) {
      json[r'pictureFileName'] = this.pictureFileName;
    } else {
      json[r'pictureFileName'] = null;
    }
    if (this.catalogTypeId != null) {
      json[r'catalogTypeId'] = this.catalogTypeId;
    } else {
      json[r'catalogTypeId'] = null;
    }
    if (this.catalogType != null) {
      json[r'catalogType'] = this.catalogType;
    } else {
      json[r'catalogType'] = null;
    }
    if (this.catalogBrandId != null) {
      json[r'catalogBrandId'] = this.catalogBrandId;
    } else {
      json[r'catalogBrandId'] = null;
    }
    if (this.catalogBrand != null) {
      json[r'catalogBrand'] = this.catalogBrand;
    } else {
      json[r'catalogBrand'] = null;
    }
    if (this.availableStock != null) {
      json[r'availableStock'] = this.availableStock;
    } else {
      json[r'availableStock'] = null;
    }
    if (this.restockThreshold != null) {
      json[r'restockThreshold'] = this.restockThreshold;
    } else {
      json[r'restockThreshold'] = null;
    }
    if (this.maxStockThreshold != null) {
      json[r'maxStockThreshold'] = this.maxStockThreshold;
    } else {
      json[r'maxStockThreshold'] = null;
    }
    if (this.onReorder != null) {
      json[r'onReorder'] = this.onReorder;
    } else {
      json[r'onReorder'] = null;
    }
    return json;
  }

  /// Returns a new [CatalogItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CatalogItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "CatalogItem[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "CatalogItem[name]" has a null value in JSON.');
        return true;
      }());

      return CatalogItem(
        id: BatchGetItemsIdsParameterInner.fromJson(json[r'id']),
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        price: CatalogItemPrice.fromJson(json[r'price']),
        pictureFileName: mapValueOfType<String>(json, r'pictureFileName'),
        catalogTypeId: BatchGetItemsIdsParameterInner.fromJson(json[r'catalogTypeId']),
        catalogType: CatalogType.fromJson(json[r'catalogType']),
        catalogBrandId: BatchGetItemsIdsParameterInner.fromJson(json[r'catalogBrandId']),
        catalogBrand: CatalogBrand.fromJson(json[r'catalogBrand']),
        availableStock: BatchGetItemsIdsParameterInner.fromJson(json[r'availableStock']),
        restockThreshold: BatchGetItemsIdsParameterInner.fromJson(json[r'restockThreshold']),
        maxStockThreshold: BatchGetItemsIdsParameterInner.fromJson(json[r'maxStockThreshold']),
        onReorder: mapValueOfType<bool>(json, r'onReorder'),
      );
    }
    return null;
  }

  static List<CatalogItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CatalogItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CatalogItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CatalogItem> mapFromJson(dynamic json) {
    final map = <String, CatalogItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CatalogItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CatalogItem-objects as value to a dart map
  static Map<String, List<CatalogItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CatalogItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CatalogItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

