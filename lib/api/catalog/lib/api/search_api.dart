//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SearchApi {
  SearchApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Search catalog for relevant items
  ///
  /// Search the catalog for items related to the specified text
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] text (required):
  ///   The text string to use when search for related items in the catalog
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<Response> getRelevantItemsWithHttpInfo(String text, String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/catalog/items/withsemanticrelevance/{text}'
      .replaceAll('{text}', text);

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

  /// Search catalog for relevant items
  ///
  /// Search the catalog for items related to the specified text
  ///
  /// Parameters:
  ///
  /// * [String] text (required):
  ///   The text string to use when search for related items in the catalog
  ///
  /// * [String] apiVersion (required):
  ///   The API version, in the format 'major.minor'.
  ///
  /// * [ListItemsPageSizeParameter] pageSize:
  ///   Number of items to return in a single page of results
  ///
  /// * [ListItemsPageIndexParameter] pageIndex:
  ///   The index of the page of results to return
  Future<PaginatedItemsOfCatalogItem?> getRelevantItems(String text, String apiVersion, { ListItemsPageSizeParameter? pageSize, ListItemsPageIndexParameter? pageIndex, }) async {
    final response = await getRelevantItemsWithHttpInfo(text, apiVersion,  pageSize: pageSize, pageIndex: pageIndex, );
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
}
