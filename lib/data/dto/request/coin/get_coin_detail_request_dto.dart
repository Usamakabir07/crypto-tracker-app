class GetCoinDetailRequestDto {
  final String id;
  const GetCoinDetailRequestDto({required this.id});

  Map<String, dynamic> toQueryParams() => {
    'localization': false,
    'tickers': false,
    'market_data': true,
    'community_data': false,
    'developer_data': false,
  };
}
