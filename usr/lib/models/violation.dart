class Violation {
  final String id;
  final String vehicleNumber;
  final String type;
  final String location;
  final DateTime timestamp;
  final String status;

  Violation({
    required this.id,
    required this.vehicleNumber,
    required this.type,
    required this.location,
    required this.timestamp,
    required this.status,
  });
}

List<Violation> mockViolations = [
  Violation(
    id: '1',
    vehicleNumber: 'MH-12-AB-1234',
    type: 'Red Light Jump',
    location: 'Shivaji Chowk',
    timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    status: 'Pending',
  ),
  Violation(
    id: '2',
    vehicleNumber: 'MH-14-CD-5678',
    type: 'No Helmet',
    location: 'Main Street Signal',
    timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
    status: 'Pending',
  ),
  Violation(
    id: '3',
    vehicleNumber: 'MH-12-EF-9012',
    type: 'Overspeeding',
    location: 'Highway Exit',
    timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
    status: 'Action Taken',
  ),
];
