# openapi.api.BrandsApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:5222*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getItemsByBrand**](BrandsApi.md#getitemsbybrand) | **GET** /api/catalog/items/type/all/brand/{brandId} | List catalog items by brand
[**listItemBrands**](BrandsApi.md#listitembrands) | **GET** /api/catalog/catalogbrands | List catalog item brands


# **getItemsByBrand**
> PaginatedItemsOfCatalogItem getItemsByBrand(brandId, apiVersion, pageSize, pageIndex)

List catalog items by brand

Get a list of catalog items for the specified brand

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = BrandsApi();
final brandId = 56; // BatchGetItemsIdsParameterInner | The brand of items to return
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final pageSize = 56; // ListItemsPageSizeParameter | Number of items to return in a single page of results
final pageIndex = 56; // ListItemsPageIndexParameter | The index of the page of results to return

try {
    final result = api_instance.getItemsByBrand(brandId, apiVersion, pageSize, pageIndex);
    print(result);
} catch (e) {
    print('Exception when calling BrandsApi->getItemsByBrand: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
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

# **listItemBrands**
> List<CatalogBrand> listItemBrands(apiVersion)

List catalog item brands

Get a list of the brands of catalog items

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = BrandsApi();
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.

try {
    final result = api_instance.listItemBrands(apiVersion);
    print(result);
} catch (e) {
    print('Exception when calling BrandsApi->listItemBrands: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 

### Return type

[**List<CatalogBrand>**](CatalogBrand.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

