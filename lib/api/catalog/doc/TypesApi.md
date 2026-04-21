# openapi.api.TypesApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:5222*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getItemsByTypeAndBrand**](TypesApi.md#getitemsbytypeandbrand) | **GET** /api/catalog/items/type/{typeId}/brand/{brandId} | Get catalog items by type and brand
[**listItemTypes**](TypesApi.md#listitemtypes) | **GET** /api/catalog/catalogtypes | List catalog item types


# **getItemsByTypeAndBrand**
> PaginatedItemsOfCatalogItem getItemsByTypeAndBrand(typeId, brandId, apiVersion, pageSize, pageIndex)

Get catalog items by type and brand

Get catalog items of the specified type and brand

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = TypesApi();
final typeId = 56; // BatchGetItemsIdsParameterInner | The type of items to return
final brandId = 56; // BatchGetItemsIdsParameterInner | The brand of items to return
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final pageSize = 56; // ListItemsPageSizeParameter | Number of items to return in a single page of results
final pageIndex = 56; // ListItemsPageIndexParameter | The index of the page of results to return

try {
    final result = api_instance.getItemsByTypeAndBrand(typeId, brandId, apiVersion, pageSize, pageIndex);
    print(result);
} catch (e) {
    print('Exception when calling TypesApi->getItemsByTypeAndBrand: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **typeId** | **BatchGetItemsIdsParameterInner**| The type of items to return | 
 **brandId** | **BatchGetItemsIdsParameterInner**| The brand of items to return | 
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

# **listItemTypes**
> List<CatalogType> listItemTypes(apiVersion)

List catalog item types

Get a list of the types of catalog items

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = TypesApi();
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.

try {
    final result = api_instance.listItemTypes(apiVersion);
    print(result);
} catch (e) {
    print('Exception when calling TypesApi->listItemTypes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 

### Return type

[**List<CatalogType>**](CatalogType.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

