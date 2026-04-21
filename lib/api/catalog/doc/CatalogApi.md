# openapi.api.CatalogApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:5222*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createItem**](CatalogApi.md#createitem) | **POST** /api/catalog/items | Create a catalog item
[**deleteItem**](CatalogApi.md#deleteitem) | **DELETE** /api/catalog/items/{id} | Delete catalog item


# **createItem**
> createItem(apiVersion, catalogItem)

Create a catalog item

Create a new item in the catalog

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = CatalogApi();
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.
final catalogItem = CatalogItem(); // CatalogItem | 

try {
    api_instance.createItem(apiVersion, catalogItem);
} catch (e) {
    print('Exception when calling CatalogApi->createItem: $e\n');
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
 - **Accept**: application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteItem**
> deleteItem(id, apiVersion)

Delete catalog item

Delete the specified catalog item

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = CatalogApi();
final id = 56; // int | The id of the catalog item to delete
final apiVersion = 1.0; // String | The API version, in the format 'major.minor'.

try {
    api_instance.deleteItem(id, apiVersion);
} catch (e) {
    print('Exception when calling CatalogApi->deleteItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**| The id of the catalog item to delete | 
 **apiVersion** | **String**| The API version, in the format 'major.minor'. | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

