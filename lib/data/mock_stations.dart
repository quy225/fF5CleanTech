import '../models/water_station.dart';

const kDemoStations = <WaterStation>[
  WaterStation(
    id: '1',
    name: 'Trạm Hải Châu - Sơn Trà',
    addressLine: 'D5 Phố Lê Thái Tổ',
    distanceKm: 0.3,
    free: true,
    rating: 3.0,
    qualityLabel: 'Rất tốt (đạt chuẩn)',
  ),
  WaterStation(
    id: '2',
    name: 'Trạm Nguyễn Văn Linh',
    addressLine: 'K40/05 Trần Văn Dư',
    distanceKm: 1.2,
    free: false,
    rating: 4.5,
    qualityLabel: 'Tốt',
  ),
  WaterStation(
    id: '3',
    name: 'Trạm Ngũ Hành Sơn',
    addressLine: 'Đường Ngũ Hành Sơn',
    distanceKm: 2.1,
    free: true,
    rating: 4.0,
    qualityLabel: 'Khá',
  ),
];
