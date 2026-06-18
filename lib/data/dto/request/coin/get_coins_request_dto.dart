class GetCoinsRequestDto {
  final int page;
  final String vsCurrency;
  final String order;
  final int perPage;

  const GetCoinsRequestDto({
    required this.page,
    this.vsCurrency = 'usd',
    this.order = 'market_cap_desc',
    this.perPage = 20,
  });

  Map<String, dynamic> toQueryParams() => {
    'vs_currency': vsCurrency,
    'order': order,
    'per_page': perPage,
    'page': page,
  };
}
