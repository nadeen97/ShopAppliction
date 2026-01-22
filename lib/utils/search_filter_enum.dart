enum SearchFilter {
  rate(1),
  near(2),
  latestDeals(3);

  final int value;
  const SearchFilter(this.value);
}
