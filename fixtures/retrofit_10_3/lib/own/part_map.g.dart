// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'part_map.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _PartMaps implements PartMaps {
  _PartMaps(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<void> files(
    File a,
    File b,
    File? c,
    Map<String, dynamic>? info, [
    File? d,
  ]) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    final _a_fileName =
        (info?['a_fileName'] as String?) ??
        a.path.split(Platform.pathSeparator).last;
    final DioMediaType? _a_contentType =
        (info?['a_contentType'] as String?) != null
        ? DioMediaType.parse(info!['a_contentType'] as String)
        : null;
    _data.files.add(
      MapEntry(
        'a',
        MultipartFile.fromFileSync(
          a.path,
          filename: _a_fileName,
          contentType: _a_contentType,
        ),
      ),
    );
    final _renamed_fileName = (info?['renamed_fileName'] as String?) ?? 'x.png';
    final _renamed_contentType =
        (info?['renamed_contentType'] as String?) != null
        ? DioMediaType.parse(info!['renamed_contentType'] as String)
        : DioMediaType.parse('image/png');
    _data.files.add(
      MapEntry(
        'renamed',
        MultipartFile.fromFileSync(
          b.path,
          filename: _renamed_fileName,
          contentType: _renamed_contentType,
        ),
      ),
    );
    if (c != null) {
      final _c_fileName =
          (info?['c_fileName'] as String?) ??
          c.path.split(Platform.pathSeparator).last;
      final DioMediaType? _c_contentType =
          (info?['c_contentType'] as String?) != null
          ? DioMediaType.parse(info!['c_contentType'] as String)
          : null;
      _data.files.add(
        MapEntry(
          'c',
          MultipartFile.fromFileSync(
            c.path,
            filename: _c_fileName,
            contentType: _c_contentType,
          ),
        ),
      );
    }
    if (d != null) {
      final _d_fileName =
          (info?['d_fileName'] as String?) ??
          d.path.split(Platform.pathSeparator).last;
      final DioMediaType? _d_contentType =
          (info?['d_contentType'] as String?) != null
          ? DioMediaType.parse(info!['d_contentType'] as String)
          : null;
      _data.files.add(
        MapEntry(
          'd',
          MultipartFile.fromFileSync(
            d.path,
            filename: _d_fileName,
            contentType: _d_contentType,
          ),
        ),
      );
    }
    final _options = _setStreamType<void>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/files',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> bytes(
    List<int> a,
    List<int> b,
    List<List<int>> c,
    List<List<int>> d,
    List<File> e,
    List<File>? f,
    Map<String, dynamic> info, [
    List<int> g = const [1],
  ]) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    final _a_fileName = info?['a_fileName'] as String?;
    final DioMediaType? _a_contentType =
        (info?['a_contentType'] as String?) != null
        ? DioMediaType.parse(info!['a_contentType'] as String)
        : null;
    _data.files.add(
      MapEntry(
        'a',
        MultipartFile.fromBytes(
          a,
          filename: _a_fileName,
          contentType: _a_contentType,
        ),
      ),
    );
    final _b_fileName = (info?['b_fileName'] as String?) ?? 'b';
    final _b_contentType = (info?['b_contentType'] as String?) != null
        ? DioMediaType.parse(info!['b_contentType'] as String)
        : DioMediaType.parse('image/png');
    _data.files.add(
      MapEntry(
        'b',
        MultipartFile.fromBytes(
          b,
          filename: _b_fileName,
          contentType: _b_contentType,
        ),
      ),
    );
    final _c_fileName = info?['c_fileName'] as String?;
    final DioMediaType? _c_contentType =
        (info?['c_contentType'] as String?) != null
        ? DioMediaType.parse(info!['c_contentType'] as String)
        : null;
    _data.files.addAll(
      c.map(
        (i) => MapEntry(
          'c',
          MultipartFile.fromBytes(
            i,
            filename: _c_fileName,
            contentType: _c_contentType,
          ),
        ),
      ),
    );
    final _d_fileName = (info?['d_fileName'] as String?) ?? 'd';
    final _d_contentType = (info?['d_contentType'] as String?) != null
        ? DioMediaType.parse(info!['d_contentType'] as String)
        : DioMediaType.parse('image/png');
    _data.files.addAll(
      d.map(
        (i) => MapEntry(
          'd',
          MultipartFile.fromBytes(
            i,
            filename: _d_fileName,
            contentType: _d_contentType,
          ),
        ),
      ),
    );
    final DioMediaType? _e_contentType =
        (info?['e_contentType'] as String?) != null
        ? DioMediaType.parse(info!['e_contentType'] as String)
        : null;
    _data.files.addAll(
      e.map(
        (i) => MapEntry(
          'e',
          MultipartFile.fromFileSync(
            i.path,
            filename: i.path.split(Platform.pathSeparator).last,
            contentType: _e_contentType,
          ),
        ),
      ),
    );
    final _f_contentType = (info?['f_contentType'] as String?) != null
        ? DioMediaType.parse(info!['f_contentType'] as String)
        : DioMediaType.parse('image/png');
    if (f != null) {
      _data.files.addAll(
        f.map(
          (i) => MapEntry(
            'f',
            MultipartFile.fromFileSync(
              i.path,
              filename: i.path.split(Platform.pathSeparator).last,
              contentType: _f_contentType,
            ),
          ),
        ),
      );
    }
    final _g_fileName = info?['g_fileName'] as String?;
    final DioMediaType? _g_contentType =
        (info?['g_contentType'] as String?) != null
        ? DioMediaType.parse(info!['g_contentType'] as String)
        : null;
    if (g != null) {
      _data.files.add(
        MapEntry(
          'g',
          MultipartFile.fromBytes(
            g,
            filename: _g_fileName,
            contentType: _g_contentType,
          ),
        ),
      );
    }
    final _options = _setStreamType<void>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/bytes',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> values(
    Map<String, dynamic>? info,
    Entry a,
    Entry? b,
    String c, {
    Entry? d,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    final DioMediaType? _a_contentType =
        (info?['a_contentType'] as String?) != null
        ? DioMediaType.parse(info!['a_contentType'] as String)
        : null;
    if (_a_contentType != null) {
      _data.files.add(
        MapEntry(
          'a',
          MultipartFile.fromString(jsonEncode(a), contentType: _a_contentType),
        ),
      );
    } else {
      _data.fields.add(MapEntry('a', jsonEncode(a)));
    }
    final _b_contentType = (info?['b_contentType'] as String?) != null
        ? DioMediaType.parse(info!['b_contentType'] as String)
        : DioMediaType.parse('application/json');
    if (_b_contentType != null) {
      _data.files.add(
        MapEntry(
          'b',
          MultipartFile.fromString(
            jsonEncode(b ?? <String, dynamic>{}),
            contentType: _b_contentType,
          ),
        ),
      );
    } else {
      _data.fields.add(MapEntry('b', jsonEncode(b ?? <String, dynamic>{})));
    }
    _data.fields.add(MapEntry('c', c));
    final _d_contentType = (info?['d_contentType'] as String?) != null
        ? DioMediaType.parse(info!['d_contentType'] as String)
        : DioMediaType.parse('application/json');
    if (_d_contentType != null) {
      if (d != null) {
        _data.files.add(
          MapEntry(
            'd',
            MultipartFile.fromString(
              jsonEncode(d ?? <String, dynamic>{}),
              contentType: _d_contentType,
            ),
          ),
        );
      }
    } else {
      _data.fields.add(MapEntry('d', jsonEncode(d ?? <String, dynamic>{})));
    }
    final _options = _setStreamType<void>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/values',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
