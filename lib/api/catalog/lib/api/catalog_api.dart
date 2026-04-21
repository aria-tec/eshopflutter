//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class CatalogApi {
  CatalogApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create a catalog item
  ///
  /// Create a new item in the catalog
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [CatalogItem] catalogItem (required):
  Future<Response> createItemWithHttpInfo(String apiVersion, CatalogItem catalogItem,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items';

    // ignore: prefer_final_locals
    Object? postBody = catalogItem;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'api-version', apiVersion));

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create a catalog item
  ///
  /// Create a new item in the catalog
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [CatalogItem] catalogItem (required):
  Future<void> createItem(String apiVersion, CatalogItem catalogItem,) async {
    final response = await createItemWithHttpInfo(apiVersion, catalogItem,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Delete catalog item
  ///
  /// Delete the specified catalog item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///   The id of the catalog item to delete
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<Response> deleteItemWithHttpInfo(int id, String apiVersion,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items/{id}'
      .replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'api-version', apiVersion));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Delete catalog item
  ///
  /// Delete the specified catalog item
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///   The id of the catalog item to delete
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<void> deleteItem(int id, String apiVersion,) async {
    final response = await deleteItemWithHttpInfo(id, apiVersion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }
}
