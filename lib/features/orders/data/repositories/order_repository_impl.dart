import 'package:cloud_firestore/cloud_firestore.dart';
import '../datasources/order_remote_datasource.dart';

class OrderRepositoryImpl {
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl(this.remoteDataSource);

  Future<List<QueryDocumentSnapshot>> getAllOrders() {
    return remoteDataSource.fetchAllOrders();
  }

  Future<void> changeStatus(String docId, String status) {
    return remoteDataSource.updateOrderStatus(docId, status);
  }
}