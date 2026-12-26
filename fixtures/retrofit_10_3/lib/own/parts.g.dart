// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parts.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _Parts implements Parts {
  _Parts(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<void> files(File a, File b, File? c, [File? d]) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.add(
      MapEntry(
        'a',
        MultipartFile.fromFileSync(
          a.path,
          filename: a.path.split(Platform.pathSeparator).last,
        ),
      ),
    );
    _data.files.add(
      MapEntry(
        'renamed',
        MultipartFile.fromFileSync(
          b.path,
          filename: 'x.png',
          contentType: DioMediaType.parse('image/png'),
        ),
      ),
    );
    if (c != null) {
      _data.files.add(
        MapEntry(
          'c',
          MultipartFile.fromFileSync(
            c.path,
            filename: c.path.split(Platform.pathSeparator).last,
          ),
        ),
      );
    }
    if (d != null) {
      _data.files.add(
        MapEntry(
          'd',
          MultipartFile.fromFileSync(
            d.path,
            filename: d.path.split(Platform.pathSeparator).last,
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
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.add(MapEntry('a', MultipartFile.fromBytes(a, filename: null)));
    _data.files.add(
      MapEntry(
        'b',
        MultipartFile.fromBytes(
          b,

          filename: 'b',
          contentType: DioMediaType.parse('image/png'),
        ),
      ),
    );
    _data.files.addAll(
      c.map((i) => MapEntry('c', MultipartFile.fromBytes(i, filename: null))),
    );
    _data.files.addAll(
      d.map(
        (i) => MapEntry(
          'd',
          MultipartFile.fromBytes(
            i,
            filename: 'd',
            contentType: DioMediaType.parse('image/png'),
          ),
        ),
      ),
    );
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
  Future<void> lists(
    List<File> a,
    List<File>? b,
    List<MultipartFile> c,
    List<MultipartFile>? d,
    List<String> e,
    List<int>? f,
    List<double?> g,
    List<Map<String, int>> j,
    List<Entry> k,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.addAll(
      a.map(
        (i) => MapEntry(
          'a',
          MultipartFile.fromFileSync(
            i.path,
            filename: i.path.split(Platform.pathSeparator).last,
          ),
        ),
      ),
    );
    if (b != null) {
      _data.files.addAll(
        b.map(
          (i) => MapEntry(
            'b',
            MultipartFile.fromFileSync(
              i.path,
              filename: i.path.split(Platform.pathSeparator).last,
              contentType: DioMediaType.parse('image/png'),
            ),
          ),
        ),
      );
    }
    _data.files.addAll(c.map((i) => MapEntry('c', i)));
    if (d != null) {
      _data.files.addAll(d.map((i) => MapEntry('d', i)));
    }
    e.forEach((i) {
      _data.fields.add(MapEntry('e', i));
    });
    _data.files.add(MapEntry('f', MultipartFile.fromBytes(f, filename: null)));
    g.forEach((i) {
      _data.fields.add(MapEntry('g', i.toString()));
    });
    j.forEach((i) {
      _data.fields.add(MapEntry('j', jsonEncode(i)));
    });
    _data.fields.add(MapEntry('k', jsonEncode(k)));
    final _options = _setStreamType<void>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/lists',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> values(
    Shade a,
    Shade? b,
    Tone c,
    Tone? d,
    String e,
    int? f,
    Map<String, int> g,
    Entry h,
    Entry? i, {
    Entry? j,
    bool k = true,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry('a', a.toString()));
    if (b != null) {
      _data.fields.add(MapEntry('b', b.toString()));
    }
    _data.fields.add(MapEntry('c', c.toJson()));
    if (d != null) {
      _data.fields.add(MapEntry('d', d.toJson()));
    }
    _data.fields.add(MapEntry('e', e));
    if (f != null) {
      _data.fields.add(MapEntry('f', f.toString()));
    }
    _data.fields.add(MapEntry('g', jsonEncode(g)));
    _data.fields.add(MapEntry('h', jsonEncode(h)));
    _data.files.add(
      MapEntry(
        'i',
        MultipartFile.fromString(
          jsonEncode(i ?? <String, dynamic>{}),
          contentType: DioMediaType.parse('application/json'),
        ),
      ),
    );
    if (j != null) {
      _data.files.add(
        MapEntry(
          'j',
          MultipartFile.fromString(
            jsonEncode(j ?? <String, dynamic>{}),
            contentType: DioMediaType.parse('application/json'),
          ),
        ),
      );
    }
    _data.fields.add(MapEntry('k', k.toString()));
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

  @override
  Future<void> map(Map<String, dynamic> map) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData.fromMap(map);
    final _options = _setStreamType<void>(
      Options(
            method: 'POST',
            headers: _headers,
            extra: _extra,
            contentType: 'multipart/form-data',
          )
          .compose(
            _dio.options,
            '/map',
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
