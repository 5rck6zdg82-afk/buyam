class AdminKpis {
  const AdminKpis({
    required this.gmv,
    required this.activeUsers,
    required this.activeVendors,
    required this.ordersToday,
  });

  final double gmv;
  final int activeUsers;
  final int activeVendors;
  final int ordersToday;
}
