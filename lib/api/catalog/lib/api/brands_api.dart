//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BrandsApi {
  BrandsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// List catalog items by brand
  ///
  /// Get a list of catalog items for the specified brand
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [BatchGetItemsIdsParameterInner] brandId (required):
  ///   The brand of items to return
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<Response> getItemsByBrandWithHttpInfo(BatchGetItemsIdsParameterInner brandId, String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items/type/all/brand/{brandId}'
      .replaceAll('{brandId}', brandId.toString());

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

  /// List catalog items by brand
  ///
  /// Get a list of catalog items for the specified brand
  ///
  /// Parameters:
  ///
  /// * [BatchGetItemsIdsParameterInner] brandId (required):
  ///   The brand of items to return
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<PaginatedItemsOfCatalogItem?> getItemsByBrand(BatchGetItemsIdsParameterInner brandId, String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    final response = await getItemsByBrandWithHttpInfo(brandId, apiVersion,  pageSize: pageSize, pageIndex: pageIndex, );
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

  /// List catalog item brands
  ///
  /// Get a list of the brands of catalog items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<Response> listItemBrandsWithHttpInfo(String apiVersion,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/catalogbrands';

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

  /// List catalog item brands
  ///
  /// Get a list of the brands of catalog items
  ///
  /// Parameters:
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  Future<List<CatalogBrand>?> listItemBrands(String apiVersion,) async {
    final response = await listItemBrandsWithHttpInfo(apiVersion,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<CatalogBrand>') as List)
        .cast<CatalogBrand>()
        .toList(growable: false);

    }
    return null;
  }
}
