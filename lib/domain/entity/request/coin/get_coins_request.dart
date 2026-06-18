class GetCoinsRequest {
  final int page;
  final String vsCurrency;
  const GetCoinsRequest({required this.page, this.vsCurrency = 'usd'});
}
