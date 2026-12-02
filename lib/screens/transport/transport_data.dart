import 'package:flutter/material.dart';

/// Static literals from the Stitch "Live Bus Tracker" reference. Widgets stay
/// presentational; all labels, numbers and model objects live here so a future
/// transport service can replace them without touching layout code.
abstract final class TransportData {
  static const String studentName = 'Bivek Don';
  static const String studentMeta = 'Grade 10 • Section A • Morning Commute';
  static const String roll = 'Roll 14';
  static const String shift = 'Shift A';
  static const String seat = 'Seat 12B';
  static const String portraitAsset = 'assets/images/student_portrait.jpg';

  static const String busNumber = 'Bus No. 1';
  static const String plateNumber = 'Ba 1 Kha 1234';
  static const String plateCountry = 'NP';
  static const String liveStatus = 'In Transit • On Schedule';
  static const String gpsStatus = 'GPS Live (1s ago)';

  static const String model = "Ashok Leyland Falcon '24";
  static const String speedGovernor = 'Active (Max 40 km/h)';
  static const String fitnessBadge = 'Fitness Valid';

  static const String routeName = 'Route 1 (East Beltway)';
  static const String routePath = 'Guras School — City Center — Guras Campus';
  static const String routeShift = 'Shift 01';
  static const String routeLength = '14.8 km total';
  static const String routeStopsCount = '6 Tracked Stops';
  static const String routeDuration = '45 mins span';

  static const List<TransportMetric> metrics = [
    TransportMetric(Icons.speed, '34', 'km/h'),
    TransportMetric(Icons.airline_seat_recline_normal, '32', '24 Occupied'),
    TransportMetric(Icons.network_check, '98%', 'Signal'),
    TransportMetric(Icons.schedule, '8:00', 'ETA • 4 min', emphasize: true),
  ];

  static const List<String> amenities = [
    'AC Cabin',
    'CCTV (4 Cameras)',
    'First Aid Kit',
    'Fire Safety',
  ];

  static const List<IconData> amenityIcons = [
    Icons.ac_unit,
    Icons.videocam,
    Icons.medical_services,
    Icons.fire_extinguisher,
  ];

  static const List<TransportRouteOption> routeOptions = [
    TransportRouteOption(
      value: 'route1',
      label: 'Route 1 (East Beltway) — Morning',
      toast: 'Switched view to Route 1 (East Beltway)',
    ),
    TransportRouteOption(
      value: 'route2',
      label: 'Route 2 (West Hills & Kalanki) — Morning',
      toast: 'Switched view to Route 2 (West Hills)',
    ),
    TransportRouteOption(
      value: 'route3',
      label: 'Route 3 (Ring Road Express) — Morning',
      toast: 'Switched view to Route 3 (Ring Road)',
    ),
  ];

  static const List<TransportStop> previewStops = [
    TransportStop(
      name: 'City Center Station',
      time: '7:15 AM',
      location: 'Crossroad Intersection, Gate 2',
      statusLabel: 'Departed',
      status: TransportStopStatus.departed,
      detailTime: '7:15 AM (Departed 7:16 AM)',
      detail:
          'Normal Traffic, 8 Students Onboard. Departed smoothly from Gate 2.',
    ),
    TransportStop(
      name: 'Ratna Park Hub',
      time: '7:30 AM',
      location: 'North Transit Terminal Platform 2',
      statusLabel: 'Your stop • In 4 mins (750m away)',
      status: TransportStopStatus.current,
      detailTime: '7:30 AM (Est. 7:32 AM)',
      detail: 'Your designated stop. Please be ready at Platform 2. Bus is 750m away.',
    ),
    TransportStop(
      name: 'New Baneshwor',
      time: '7:45 AM',
      location: 'Overhead Pedestrian Bridge',
      statusLabel: 'Upcoming',
      status: TransportStopStatus.upcoming,
      detailTime: '7:45 AM',
      detail: 'Expected on time. 12 Students scheduled for pickup at overhead bridge.',
    ),
    TransportStop(
      name: 'School Campus',
      time: '8:00 AM',
      location: 'Guras Higher Secondary Main Gate',
      statusLabel: 'Destination',
      status: TransportStopStatus.destination,
      detailTime: '8:00 AM',
      detail: 'Guras Higher Secondary Main Gate. Morning Assembly starts at 8:15 AM.',
    ),
  ];

  static const List<TransportStop> routeStops = [
    TransportStop(
      name: 'City Center Station',
      time: '7:15 AM',
      location: 'Crossroad Intersection Gate 2',
      statusLabel: 'Passed (7:16 AM)',
      status: TransportStopStatus.departed,
      detailTime: '7:15 AM (Departed 7:16 AM)',
      detail: 'Normal Traffic, 8 Students Onboard. Departed on schedule from Gate 2.',
    ),
    TransportStop(
      name: 'Ratna Park Hub',
      time: '7:30 AM',
      location: 'North Transit Terminal Platform 2',
      statusLabel: '750m away • In ~4 mins',
      status: TransportStopStatus.current,
      detailTime: '7:30 AM (Est. 7:32 AM)',
      detail: 'Designated Boarding Platform 2. Driver is aware of 4 students waiting.',
    ),
    TransportStop(
      name: 'New Baneshwor Overhead',
      time: '7:45 AM',
      location: 'Pedestrian Bridge South',
      statusLabel: 'Scheduled',
      status: TransportStopStatus.upcoming,
      detailTime: '7:45 AM',
      detail: 'Expected on time. 12 Students scheduled for morning pickup.',
    ),
    TransportStop(
      name: 'Maitighar Mandala Junction',
      time: '7:52 AM',
      location: 'East Roundabout bay',
      statusLabel: 'Scheduled',
      status: TransportStopStatus.upcoming,
      detailTime: '7:52 AM',
      detail: 'Expected on time. Traffic police coordination active.',
    ),
    TransportStop(
      name: 'Koteshwor Transit Point',
      time: '7:56 AM',
      location: 'Balkumari Link Underpass',
      statusLabel: 'Scheduled',
      status: TransportStopStatus.upcoming,
      detailTime: '7:56 AM',
      detail: 'Expected on time. 6 Students scheduled for boarding.',
    ),
    TransportStop(
      name: 'School Campus Main Gate',
      time: '8:00 AM',
      location: 'Final Campus Drop-off',
      statusLabel: 'Destination',
      status: TransportStopStatus.destination,
      detailTime: '8:00 AM',
      detail: 'Final Destination: Guras Higher Secondary Main Gate. Morning Assembly commences at 8:15 AM.',
    ),
  ];

  static const List<TransportStaff> staff = [
    TransportStaff(
      name: 'Ram Bahadur Thapa',
      role: 'Senior Driver • 8+ Yrs Exp',
      credential: 'Authorized & Screened',
      phone: '+977 9801234567',
      icon: Icons.verified,
    ),
    TransportStaff(
      name: 'Sita Shrestha',
      role: 'Cabin Caretaker & First Aider',
      credential: 'First Aid Certified',
      phone: '+977 9812345678',
      icon: Icons.health_and_safety,
    ),
  ];

  static const String controlDeskName = 'Transport Control Desk';
  static const String controlDeskPhone = '+977-1-4455667 (Toll-Free)';
  static const String controlDeskDial = '+977 1 4455667';
}

@immutable
class TransportMetric {
  const TransportMetric(
    this.icon,
    this.value,
    this.label, {
    this.emphasize = false,
  });

  final IconData icon;
  final String value;
  final String label;
  final bool emphasize;
}

@immutable
class TransportRouteOption {
  const TransportRouteOption({
    required this.value,
    required this.label,
    required this.toast,
  });

  final String value;
  final String label;
  final String toast;
}

enum TransportStopStatus { departed, current, upcoming, destination }

@immutable
class TransportStop {
  const TransportStop({
    required this.name,
    required this.time,
    required this.location,
    required this.statusLabel,
    required this.status,
    required this.detailTime,
    required this.detail,
  });

  final String name;
  final String time;
  final String location;
  final String statusLabel;
  final TransportStopStatus status;
  final String detailTime;
  final String detail;
}

@immutable
class TransportStaff {
  const TransportStaff({
    required this.name,
    required this.role,
    required this.credential,
    required this.phone,
    required this.icon,
  });

  final String name;
  final String role;
  final String credential;
  final String phone;
  final IconData icon;
}
