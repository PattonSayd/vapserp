// import 'package:freezed_annotation/freezed_annotation.dart';

// part 'response_wrapper.freezed.dart';
// part 'response_wrapper.g.dart';

// @Freezed(genericArgumentFactories: true, toJson: false)
// abstract class ResponseWrapper<T> with _$ResponseWrapper<T> {
//   const factory ResponseWrapper({
//     required bool success,
//     T? data,
//     ErrorPayload? error,
//     String? message,
//   }) = _ResponseWrapper<T>;

//   factory ResponseWrapper.fromJson(
//     Map<String, dynamic> json,
//     T Function(Object?) fromJsonT,
//   ) => _$ResponseWrapperFromJson(json, fromJsonT);
// }

// @Freezed(genericArgumentFactories: true, toJson: false)
// abstract class ErrorPayload with _$ErrorPayload {
//   const factory ErrorPayload({
//     String? type,
//     String? title,
//     int? code,
//     List<String>? detail,
//     String? instance,
//     DateTime? timestamp,
//   }) = _ErrorPayload;

//   factory ErrorPayload.fromJson(Map<String, dynamic> json) =>
//       _$ErrorPayloadFromJson(json);
// }

// @Freezed(genericArgumentFactories: true, toJson: false)
// abstract class DataPayload<T> with _$DataPayload<T> {
//   const factory DataPayload({
//     required List<T> content,
//     Pagination? pagination,
//   }) = _DataPayload<T>;

//   factory DataPayload.fromJson(
//     Map<String, dynamic> json,
//     T Function(Object?) fromJsonT,
//   ) => _$DataPayloadFromJson(json, fromJsonT);
// }

// @Freezed(toJson: false)
// abstract class Pagination with _$Pagination {
//   const factory Pagination({
//     required int size,
//     required int number,
//     required int totalElements,
//     required int totalPages,
//   }) = _Pagination;

//   factory Pagination.fromJson(Map<String, dynamic> json) =>
//       _$PaginationFromJson(json);
// }
