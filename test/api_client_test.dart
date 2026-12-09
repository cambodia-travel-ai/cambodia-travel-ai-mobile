import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:cambodia_travel_ai_mobile/core/network/api_client.dart';
import 'package:cambodia_travel_ai_mobile/core/network/exceptions/api_exception.dart';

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

    test('treats an invalid JSON success response as raw body', () async {
      final mock = MockClient((_) async => http.Response('not-json', 200));

      final result = await buildClient(mock).get('destinations');

      expect(result, 'not-json');
    });
  });

  group('ApiClient error mapping', () {
    test('maps HTTP 400 to ApiException', () async {
      final mock = MockClient(
        (_) async => jsonResponse({'message': 'Bad request'}, 400),
      );

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 400)
              .having((e) => e.message, 'message', 'Bad request'),
        ),
      );
    });

    test('maps HTTP 401 to UnauthorizedException', () async {
      // Mirrors the Laravel handler which responds with an `error` key.
      final mock = MockClient(
        (_) async => jsonResponse({'error': 'Unauthenticated.'}, 401),
      );

      await expectLater(
        buildClient(mock).get('user'),
        throwsA(
          isA<UnauthorizedException>()
              .having((e) => e.statusCode, 'statusCode', 401)
              .having((e) => e.message, 'message', 'Unauthenticated.'),
        ),
      );
    });

    test('maps HTTP 403 to ForbiddenException', () async {
      final mock = MockClient(
        (_) async =>
            jsonResponse({'message': 'This action is unauthorized.'}, 403),
      );

      await expectLater(
        buildClient(mock).get('favorites'),
        throwsA(
          isA<ForbiddenException>().having(
            (e) => e.statusCode,
            'statusCode',
            403,
          ),
        ),
      );
    });

    test('maps HTTP 404 to NotFoundException', () async {
      final mock = MockClient(
        (_) async => jsonResponse({'message': 'Not Found'}, 404),
      );

      await expectLater(
        buildClient(mock).get('destinations/999'),
        throwsA(
          isA<NotFoundException>().having(
            (e) => e.statusCode,
            'statusCode',
            404,
          ),
        ),
      );
    });

    test('maps HTTP 422 to ValidationException with parsed errors', () async {
      final validationBody = {
        'message': 'The given data was invalid.',
        'errors': {
          'email': ['The email field is required.'],
          'password': ['The password is too short.', 'Another rule.'],
        },
      };
      final mock = MockClient((_) async => jsonResponse(validationBody, 422));

      await expectLater(
        buildClient(mock).post('register', body: <String, dynamic>{}),
        throwsA(
          isA<ValidationException>()
              .having((e) => e.statusCode, 'statusCode', 422)
              .having(
                (e) => e.message,
                'message',
                'The given data was invalid.',
              )
              .having((e) => e.data, 'data', validationBody)
              .having((e) => e.errors, 'errors', {
                'email': ['The email field is required.'],
                'password': ['The password is too short.', 'Another rule.'],
              }),
        ),
      );
    });

    test(
      'ValidationException has empty errors for malformed payloads',
      () async {
        final mock = MockClient(
          (_) async =>
              jsonResponse({'message': 'Invalid', 'errors': 'nope'}, 422),
        );

        await expectLater(
          buildClient(mock).post('register', body: <String, dynamic>{}),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.errors,
              'errors',
              isEmpty,
            ),
          ),
        );
      },
    );

    test('maps HTTP 500 to ServerException with a safe message', () async {
      final mock = MockClient(
        (_) async => jsonResponse({'message': 'SQLSTATE leak'}, 500),
      );

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<ServerException>()
              .having((e) => e.statusCode, 'statusCode', 500)
              .having(
                (e) => e.message,
                'message',
                'Server error. Please try again later.',
              )
              .having((e) => e.data, 'data', {'message': 'SQLSTATE leak'}),
        ),
      );
    });

    test(
      'maps HTTP 503 to ServerException preserving the status code',
      () async {
        final mock = MockClient((_) async => http.Response('', 503));

        await expectLater(
          buildClient(mock).get('destinations'),
          throwsA(
            isA<ServerException>().having(
              (e) => e.statusCode,
              'statusCode',
              503,
            ),
          ),
        );
      },
    );

    test('preserves raw body for a non-JSON error response', () async {
      final mock = MockClient(
        (_) async => http.Response(
          'Server exploded',
          500,
          headers: {'content-type': 'text/plain'},
        ),
      );

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<ServerException>()
              .having((e) => e.statusCode, 'statusCode', 500)
              .having((e) => e.data, 'data', 'Server exploded'),
        ),
      );
    });

    test('maps HTTP status errors are never NetworkException', () async {
      final mock = MockClient(
        (_) async => jsonResponse({'message': 'Nope'}, 400),
      );

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<ApiException>().having(
            (e) => e is NetworkException,
            'is NetworkException',
            isFalse,
          ),
        ),
      );
    });
  });

  group('ApiClient transport errors', () {
    test('maps http.ClientException to NetworkException', () async {
      final mock = MockClient((_) async {
        throw http.ClientException('Connection failed');
      });

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<NetworkException>().having(
            (e) => e.statusCode,
            'statusCode',
            isNull,
          ),
        ),
      );
    });

    test('maps SocketException to NetworkException', () async {
      final mock = MockClient((_) async {
        throw SocketException('Failed host lookup');
      });

      await expectLater(
        buildClient(mock).get('destinations'),
        throwsA(
          isA<NetworkException>().having(
            (e) => e.message,
            'message',
            contains('No internet connection'),
          ),
        ),
      );
    });

    test('maps a slow request to ApiTimeoutException', () async {
      final mock = MockClient((_) async {
        // Never completes; the client-side timeout should fire first.
        await Completer<http.Response>().future;
        return http.Response('', 200);
      });
      final client = ApiClient(
        client: mock,
        baseUrl: baseUrl,
        timeout: const Duration(milliseconds: 20),
      );

      await expectLater(
        client.get('slow'),
        throwsA(
          isA<ApiTimeoutException>().having(
            (e) => e.statusCode,
            'statusCode',
            isNull,
          ),
        ),
      );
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
