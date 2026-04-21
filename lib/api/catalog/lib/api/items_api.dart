//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemsApi {
  ItemsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Batch get catalog items
  ///
  /// Get multiple items from the catalog
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [List<BatchGetItemsIdsParameterInner>] ids (required):
  ///   List of ids for catalog items to return
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<Response> batchGetItemsWithHttpInfo(List<BatchGetItemsIdsParameterInner> ids, String apiVersion,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items/by';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('multi', 'ids', ids));
      queryParams.addAll(_queryParams('', 'api-version', apiVersion));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Batch get catalog items
  ///
  /// Get multiple items from the catalog
  ///
  /// Parameters:
  ///
  /// * [List<BatchGetItemsIdsParameterInner>] ids (required):
  ///   List of ids for catalog items to return
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<List<CatalogItem>?> batchGetItems(List<BatchGetItemsIdsParameterInner> ids, String apiVersion,) async {
    final response = await batchGetItemsWithHttpInfo(ids, apiVersion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<CatalogItem>') as List)
        .cast<CatalogItem>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get catalog item
  ///
  /// Get an item from the catalog
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///   The catalog item id
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<Response> getItemWithHttpInfo(int id, String apiVersion,) async {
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
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get catalog item
  ///
  /// Get an item from the catalog
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///   The catalog item id
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<CatalogItem?> getItem(int id, String apiVersion,) async {
    final response = await getItemWithHttpInfo(id, apiVersion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CatalogItem',) as CatalogItem;
    
    }
    return null;
  }

  /// Get catalog item picture
  ///
  /// Get the picture for a catalog item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///   The catalog item id
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<Response> getItemPictureWithHttpInfo(int id, String apiVersion,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items/{id}/pic'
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
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get catalog item picture
  ///
  /// Get the picture for a catalog item
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///   The catalog item id
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<String?> getItemPicture(int id, String apiVersion,) async {
    final response = await getItemPictureWithHttpInfo(id, apiVersion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }

  /// Get catalog items by name
  ///
  /// Get a paginated list of catalog items with the specified name.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///   The name of the item to return
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<Response> getItemsByNameWithHttpInfo(String name, String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items/by/{name}'
      .replaceAll('{name}', name);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (pageSize != null) {
      queryParams.addAll(_queryParams('', 'PageSize', pageSize));
    }
    if (pageIndex != null) {
      queryParams.addAll(_queryParams('', 'PageIndex', pageIndex));
    }
      queryParams.addAll(_queryParams('', 'api-version', apiVersion));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get catalog items by name
  ///
  /// Get a paginated list of catalog items with the specified name.
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///   The name of the item to return
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<PaginatedItemsOfCatalogItem?> getItemsByName(String name, String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    final response = await getItemsByNameWithHttpInfo(name, apiVersion,  pageSize: pageSize, pageIndex: pageIndex, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'PaginatedItemsOfCatalogItem',) as PaginatedItemsOfCatalogItem;
    
    }
    return null;
  }

  /// List catalog items
  ///
  /// Get a paginated list of items in the catalog.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<Response> listItemsWithHttpInfo(String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (pageSize != null) {
      queryParams.addAll(_queryParams('', 'PageSize', pageSize));
    }
    if (pageIndex != null) {
      queryParams.addAll(_queryParams('', 'PageIndex', pageIndex));
    }
      queryParams.addAll(_queryParams('', 'api-version', apiVersion));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// List catalog items
  ///
  /// Get a paginated list of items in the catalog.
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<PaginatedItemsOfCatalogItem?> listItems(String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    final response = await listItemsWithHttpInfo(apiVersion,  pageSize: pageSize, pageIndex: pageIndex, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'PaginatedItemsOfCatalogItem',) as PaginatedItemsOfCatalogItem;
    
    }
    return null;
  }

  /// Create or replace a catalog item
  ///
  /// Create or replace a catalog item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [CatalogItem] catalogItem (required):
  Future<Response> updateItemWithHttpInfo(String apiVersion, CatalogItem catalogItem,) async {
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
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create or replace a catalog item
  ///
  /// Create or replace a catalog item
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [CatalogItem] catalogItem (required):
  Future<void> updateItem(String apiVersion, CatalogItem catalogItem,) async {
    final response = await updateItemWithHttpInfo(apiVersion, catalogItem,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }
}
