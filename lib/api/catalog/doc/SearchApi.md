# openapi.api.SearchApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:5222*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getRelevantItems**](SearchApi.md#getrelevantitems) | **GET** /api/catalog/items/withsemanticrelevance/{text} | Search catalog for relevant items


# **getRelevantItems**
> PaginatedItemsOfCatalogItem getRelevantItems(text, apiVersion, pageSize, pageIndex)

Search catalog for relevant items

Search the catalog for items related to the specified text

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = SearchApi();
final text = text_example; // String | The text string to use when search for related items in the catalog
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final pageSize = 56; // ListItemsPageSizeParameter | Number of items to return in a single page of results
final pageIndex = 56; // ListItemsPageIndexParameter | The index of the page of results to return

try {
    final result = api_instance.getRelevantItems(text, apiVersion, pageSize, pageIndex);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->getRelevantItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **text** | **String**| The text string to use when search for related items in the catalog | 
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 
 **pageSize** | **ListItemsPageSizeParameter**| Number of items to return in a single page of results | [optional] [default to 10]
 **pageIndex** | **ListItemsPageIndexParameter**| The index of the page of results to return | [optional] [default to 0]

### Return type

[**PaginatedItemsOfCatalogItem**](PaginatedItemsOfCatalogItem.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

