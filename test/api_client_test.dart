import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:cambodia_travel_ai_mobile/core/network/api_client.dart';
import 'package:cambodia_travel_ai_mobile/core/network/api_exception.dart';

void main() {
  const baseUrl = 'https://example.test';

  ApiClient buildClient(MockClient mock) =>
      ApiClient(client: mock, baseUrl: baseUrl);

  http.Response jsonResponse(Object? body, int status) => http.Response(
    body == null ? '' : jsonEncode(body),
    status,
    headers: {'content-type': 'application/json'},
  );

  group('ApiClient.get', () {
    test('returns decoded JSON on a successful GET', () async {
      final mock = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.toString(), '$baseUrl/api/destinations');
        expect(request.headers['Accept'], 'application/json');
        return jsonResponse({
          'data': [
            {'id': 1, 'name': 'Angkor Wat'},
          ],
        }, 200);
      });

      final result = await buildClient(mock).get('destinations');

      expect(result, {
        'data': [
          {'id': 1, 'name': 'Angkor Wat'},
        ],
      });
    });

    test('appends query parameters for GET', () async {
      final mock = MockClient((request) async {
        expect(request.url.queryParameters['page'], '2');
        expect(request.url.queryParameters['per_page'], '10');
        expect(request.url.path, '/api/destinations');
        return jsonResponse({'ok': true}, 200);
      });

      final result = await buildClient(mock)
          .get('destinations', queryParameters: {'page': 2, 'per_page': 10});

      expect(result, {'ok': true});
    });
  });

  group('ApiClient write methods', () {
    test('POST sends JSON body and returns decoded JSON', () async {
      final mock = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.headers['Content-Type'], contains('application/json'));
        expect(jsonDecode(request.body), {'name': 'Angkor Wat'});
        return jsonResponse({'id': 5}, 201);
      });

      final result = await buildClient(mock)
          .post('destinations', body: {'name': 'Angkor Wat'});

      expect(result, {'id': 5});
    });

    test('PUT sends JSON body and returns decoded JSON', () async {
      final mock = MockClient((request) async {
        expect(request.method, 'PUT');
        expect(jsonDecode(request.body), {'name': 'Updated'});
        return jsonResponse({'updated': true}, 200);
      });

      final result = await buildClient(mock)
          .put('destinations/1', body: {'name': 'Updated'});

      expect(result, {'updated': true});
    });

    test('PATCH sends JSON body and returns decoded JSON', () async {
      final mock = MockClient((request) async {
        expect(request.method, 'PATCH');
        expect(jsonDecode(request.body), {'rating': 5});
        return jsonResponse({'patched': true}, 200);
      });

      final result = await buildClient(mock)
          .patch('reviews/1', body: {'rating': 5});

      expect(result, {'patched': true});
    });

    test('DELETE returns decoded JSON on success', () async {
      final mock = MockClient((request) async {
        expect(request.method, 'DELETE');
        return jsonResponse({'deleted': true}, 200);
      });

      final result = await buildClient(mock).delete('reviews/1');

      expect(result, {'deleted': true});
    });
  });

  group('ApiClient authentication', () {
    test('adds a Bearer token header when a token is provided', () async {
      final mock = MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer test-token-123');
        return jsonResponse({'ok': true}, 200);
      });

      await buildClient(mock).get('user', token: 'test-token-123');
    });

    test('omits Authorization header when no token is provided', () async {
      final mock = MockClient((request) async {
        expect(request.headers.containsKey('Authorization'), isFalse);
        return jsonResponse({'ok': true}, 200);
      });

      await buildClient(mock).get('destinations');
    });
  });

  group('ApiClient response handling', () {
    test('returns null for an empty HTTP 204 response', () async {
      final mock = MockClient((_) async => http.Response('', 204));

      final result = await buildClient(mock).get('destinations');

      expect(result, isNull);
    });

    test('preserves a non-JSON body on a successful response', () async {
      final mock = MockClient(
        (_) async => http.Response(
          'plain text body',
          200,
          headers: {'content-type': 'text/plain'},
        ),
      );

      final result = await buildClient(mock).get('health');

      expect(result, 'plain text body');
    });
  });

  group('ApiClient error handling', () {
    test('throws ApiException with status 401 on unauthorized', () async {
      final mock = MockClient(
        (_) async => jsonResponse({'message': 'Unauthenticated.'}, 401),
      );

      await expectLater(
        buildClient(mock).get('user'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 401)
              .having((e) => e.isNetworkError, 'isNetworkError', isFalse)
              .having((e) => e.message, 'message', 'Unauthenticated.'),
        ),
      );
    });

    test('preserves Laravel 422 validation errors in data', () async {
      final validationBody = {
        'message': 'The given data was invalid.',
        'errors': {
          'email': ['The email field is required.'],
        },
      };
      final mock = MockClient((_) async => jsonResponse(validationBody, 422));

      try {
        await buildClient(mock).post('register', body: <String, dynamic>{});
        fail('Expected ApiException to be thrown');
      } on ApiException catch (error) {
        expect(error.statusCode, 422);
        expect(error.message, 'The given data was invalid.');
        expect(error.data, validationBody);
        expect(error.isNetworkError, isFalse);
      }
    });

    test(
      'throws ApiException with status 404 when resource is missing',
      () async {
        final mock = MockClient(
          (_) async => jsonResponse({'message': 'Not Found'}, 404),
        );

        await expectLater(
          buildClient(mock).get('destinations/999'),
          throwsA(
            isA<ApiException>().having((e) => e.statusCode, 'statusCode', 404),
          ),
        );
      },
    );

    test('throws ApiException with status 500 on server error', () async {
      final mock = MockClient(
        (_) async => jsonResponse({'message': 'Server Error'}, 500),
      );

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 500),
        ),
      );
    });

    test('preserves raw body for a non-JSON error response', () async {
      final mock = MockClient(
        (_) async => http.Response(
          'Server exploded',
          500,
          headers: {'content-type': 'text/plain'},
        ),
      );

      try {
        await buildClient(mock).get('destinations');
        fail('Expected ApiException to be thrown');
      } on ApiException catch (error) {
        expect(error.statusCode, 500);
        expect(error.data, 'Server exploded');
      }
    });

    test('wraps transport errors in an ApiException (network error)', () async {
      final mock = MockClient((_) async {
        throw http.ClientException('Connection failed');
      });

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.isNetworkError, 'isNetworkError', isTrue)
              .having((e) => e.statusCode, 'statusCode', isNull),
        ),
      );
    });

    test('treats an invalid JSON success response as raw body', () async {
      final mock = MockClient((_) async => http.Response('not-json', 200));

      final result = await buildClient(mock).get('destinations');

      expect(result, 'not-json');
    });
  });

  group('ApiClient URL construction', () {
    test('handles leading and trailing slashes consistently', () async {
      late Uri captured;
      final mock = MockClient((request) async {
        captured = request.url;
        return jsonResponse({'ok': true}, 200);
      });

      final client = ApiClient(
        client: mock,
        baseUrl: 'https://example.test/api/',
      );
      await client.get('/destinations/');

      expect(captured.toString(), 'https://example.test/api/destinations');
    });

    test('adds the /api prefix when the base URL omits it', () async {
      late Uri captured;
      final mock = MockClient((request) async {
        captured = request.url;
        return jsonResponse({'ok': true}, 200);
      });

      final client = ApiClient(client: mock, baseUrl: 'https://example.test');
      await client.get('destinations');

      expect(captured.toString(), 'https://example.test/api/destinations');
    });

    test('does not duplicate /api when it is already present', () async {
      late Uri captured;
      final mock = MockClient((request) async {
        captured = request.url;
        return jsonResponse({'ok': true}, 200);
      });

      final client = ApiClient(
        client: mock,
        baseUrl: 'https://example.test/api',
      );
      await client.get('provinces');

      expect(captured.toString(), 'https://example.test/api/provinces');
    });
  });

  group('ApiClient client ownership', () {
    test('close() does not close an injected client', () async {
      final mock = MockClient((_) async => jsonResponse({'ok': true}, 200));
      final client = ApiClient(client: mock, baseUrl: baseUrl);

      client.close();

      // If close() had closed the injected mock, this call would throw.
      final result = await client.get('ping');
      expect(result, {'ok': true});
    });

    test('close() on an owned client does not throw', () {
      final client = ApiClient(baseUrl: baseUrl);
      expect(client.close, returnsNormally);
    });
  });
}
