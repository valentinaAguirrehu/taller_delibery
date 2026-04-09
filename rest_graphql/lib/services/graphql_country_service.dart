import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:flutter/foundation.dart';

class GraphQLCountryService {
  static HttpLink httpLink = HttpLink(
    "https://countries.trevorblades.com/graphql",
  );

  static ValueNotifier<GraphQLClient> client = ValueNotifier(
    GraphQLClient(link: httpLink, cache: GraphQLCache()),
  );
}
