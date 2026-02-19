class VendorDashboardMetrics {
  const VendorDashboardMetrics({
    required this.totalRevenue,
    required this.pendingOrders,
    required this.bestSellingProduct,
  });

  final double totalRevenue;
  final int pendingOrders;
  final String bestSellingProduct;
}
