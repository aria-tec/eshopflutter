//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PaginatedItemsOfCatalogItem {
  /// Returns a new [PaginatedItemsOfCatalogItem] instance.
  PaginatedItemsOfCatalogItem({
    required this.pageIndex,
    required this.pageSize,
    required this.count,
    this.data = const [],
  });

  BatchGetItemsIdsParameterInner pageIndex;

  BatchGetItemsIdsParameterInner pageSize;

  PaginatedItemsOfCatalogItemCount count;

  List<CatalogItem> data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PaginatedItemsOfCatalogItem &&
    other.pageIndex == pageIndex &&
    other.pageSize == pageSize &&
    other.count == count &&
    _deepEquality.equals(other.data, data);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (pageIndex.hashCode) +
    (pageSize.hashCode) +
    (count.hashCode) +
    (data.hashCode);

  @override
  String toString() => 'PaginatedItemsOfCatalogItem[pageIndex=$pageIndex, pageSize=$pageSize, count=$count, data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'pageIndex'] = this.pageIndex;
      json[r'pageSize'] = this.pageSize;
      json[r'count'] = this.count;
      json[r'data'] = this.data;
    return json;
  }

  /// Returns a new [PaginatedItemsOfCatalogItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PaginatedItemsOfCatalogItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'pageIndex'), 'Required key "PaginatedItemsOfCatalogItem[pageIndex]" is missing from JSON.');
        assert(json[r'pageIndex'] != null, 'Required key "PaginatedItemsOfCatalogItem[pageIndex]" has a null value in JSON.');
        assert(json.containsKey(r'pageSize'), 'Required key "PaginatedItemsOfCatalogItem[pageSize]" is missing from JSON.');
        assert(json[r'pageSize'] != null, 'Required key "PaginatedItemsOfCatalogItem[pageSize]" has a null value in JSON.');
        assert(json.containsKey(r'count'), 'Required key "PaginatedItemsOfCatalogItem[count]" is missing from JSON.');
        assert(json[r'count'] != null, 'Required key "PaginatedItemsOfCatalogItem[count]" has a null value in JSON.');
        assert(json.containsKey(r'data'), 'Required key "PaginatedItemsOfCatalogItem[data]" is missing from JSON.');
        assert(json[r'data'] != null, 'Required key "PaginatedItemsOfCatalogItem[data]" has a null value in JSON.');
        return true;
      }());

      return PaginatedItemsOfCatalogItem(
        pageIndex: BatchGetItemsIdsParameterInner.fromJson(json[r'pageIndex'])!,
        pageSize: BatchGetItemsIdsParameterInner.fromJson(json[r'pageSize'])!,
        count: PaginatedItemsOfCatalogItemCount.fromJson(json[r'count'])!,
        data: CatalogItem.listFromJson(json[r'data']),
      );
    }
    return null;
  }

  static List<PaginatedItemsOfCatalogItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PaginatedItemsOfCatalogItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PaginatedItemsOfCatalogItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PaginatedItemsOfCatalogItem> mapFromJson(dynamic json) {
    final map = <String, PaginatedItemsOfCatalogItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PaginatedItemsOfCatalogItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PaginatedItemsOfCatalogItem-objects as value to a dart map
  static Map<String, List<PaginatedItemsOfCatalogItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PaginatedItemsOfCatalogItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PaginatedItemsOfCatalogItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'pageIndex',
    'pageSize',
    'count',
    'data',
  };
}

