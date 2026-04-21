# openapi.api.ItemsApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:5222*

Method | HTTP request | Description
------------- | ------------- | -------------
[**batchGetItems**](ItemsApi.md#batchgetitems) | **GET** /api/catalog/items/by | Batch get catalog items
[**getItem**](ItemsApi.md#getitem) | **GET** /api/catalog/items/{id} | Get catalog item
[**getItemPicture**](ItemsApi.md#getitempicture) | **GET** /api/catalog/items/{id}/pic | Get catalog item picture
[**getItemsByName**](ItemsApi.md#getitemsbyname) | **GET** /api/catalog/items/by/{name} | Get catalog items by name
[**listItems**](ItemsApi.md#listitems) | **GET** /api/catalog/items | List catalog items
[**updateItem**](ItemsApi.md#updateitem) | **PUT** /api/catalog/items | Create or replace a catalog item


# **batchGetItems**
> List<CatalogItem> batchGetItems(ids, apiVersion)

Batch get catalog items

Get multiple items from the catalog

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ItemsApi();
final ids = []; // List<BatchGetItemsIdsParameterInner> | List of ids for catalog items to return
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.

try {
    final result = api_instance.batchGetItems(ids, apiVersion);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->batchGetItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ids** | [**List<BatchGetItemsIdsParameterInner>**](BatchGetItemsIdsParameterInner.md)| List of ids for catalog items to return | [default to const []]
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 

### Return type

[**List<CatalogItem>**](CatalogItem.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getItem**
> CatalogItem getItem(id, apiVersion)

Get catalog item

Get an item from the catalog

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ItemsApi();
final id = 56; // int | The catalog item id
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.

try {
    final result = api_instance.getItem(id, apiVersion);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->getItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**| The catalog item id | 
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 

### Return type

[**CatalogItem**](CatalogItem.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getItemPicture**
> String getItemPicture(id, apiVersion)

Get catalog item picture

Get the picture for a catalog item

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ItemsApi();
final id = 56; // int | The catalog item id
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.

try {
    final result = api_instance.getItemPicture(id, apiVersion);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->getItemPicture: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**| The catalog item id | 
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/octet-stream, image/png, image/gif, image/jpeg, image/bmp, image/tiff, image/wmf, image/jp2, image/svg+xml, image/webp

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getItemsByName**
> PaginatedItemsOfCatalogItem getItemsByName(name, apiVersion, pageSize, pageIndex)

Get catalog items by name

Get a paginated list of catalog items with the specified name.

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ItemsApi();
final name = name_example; // String | The name of the item to return
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final pageSize = 56; // ListItemsPageSizeParameter | Number of items to return in a single page of results
final pageIndex = 56; // ListItemsPageIndexParameter | The index of the page of results to return

try {
    final result = api_instance.getItemsByName(name, apiVersion, pageSize, pageIndex);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->getItemsByName: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String**| The name of the item to return | 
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

# **listItems**
> PaginatedItemsOfCatalogItem listItems(apiVersion, pageSize, pageIndex)

List catalog items

Get a paginated list of items in the catalog.

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ItemsApi();
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final pageSize = 56; // ListItemsPageSizeParameter | Number of items to return in a single page of results
final pageIndex = 56; // ListItemsPageIndexParameter | The index of the page of results to return

try {
    final result = api_instance.listItems(apiVersion, pageSize, pageIndex);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->listItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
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

# **updateItem**
> updateItem(apiVersion, catalogItem)

Create or replace a catalog item

Create or replace a catalog item

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ItemsApi();
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final catalogItem = CatalogItem(); // CatalogItem | 

try {
    api_instance.updateItem(apiVersion, catalogItem);
} catch (e) {
    print('Exception when calling ItemsApi->updateItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 
 **catalogItem** | [**CatalogItem**](CatalogItem.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

