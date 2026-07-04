import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_flutter/core/network/api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());
