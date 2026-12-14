class DSKH {
  final String ID_KH;
  final String TEN_KH;
  final String SDT;
  final String No_Cuoi_Ki;
  final String Ngay_Tao;
  final String cccd;
  final String Dia_Chi;
  final String Ghi_Chu;
  final String Image;

  const DSKH({
    required this.ID_KH,
    required this.TEN_KH,
    required this.SDT,
    required this.No_Cuoi_Ki,
    required this.Ngay_Tao,
    required this.cccd,
    required this.Dia_Chi,
    required this.Ghi_Chu,
    required this.Image,
  });
}

final List<DSKH> DSKHS = [
  DSKH(
    ID_KH: 'KH070624100417',
    TEN_KH: 'Phạm quốc trinh',
    SDT: '0972244248, 0889414789',
    No_Cuoi_Ki: '3.000.000',
    Ngay_Tao: '07/6/2024 10:04:17',
    cccd: '095089005206',
    Dia_Chi: 'Buôn Ol, Đắk Drô, Krông Nô, Đắk Nông',
    Ghi_Chu:
        'gọi điện không nghe máy, nợ tua 30/9/2024, đặt 5h tua 17/11 không cho lấy vì không gọi điện được',
    Image: 'assets/images/cccd.jpg',
  ),

  DSKH(
    ID_KH: 'KH010326001',
    TEN_KH: 'Nguyễn Thành Lực',
    SDT: '0362103365',
    No_Cuoi_Ki: '0',
    Ngay_Tao: '03/1/2026 08:51:15',
    cccd: '',
    Dia_Chi: '',
    Ghi_Chu: '',
    Image: 'assets/images/cccd.jpg',
  ),

  DSKH(
    ID_KH: 'KH060923001',
    TEN_KH: 'HUY LÂM',
    SDT: '0393292796, 0349427750, 0398828300, 0859137538',
    No_Cuoi_Ki: '4.600.000',
    Ngay_Tao: '06/9/2023 08:46:28',
    cccd: '',
    Dia_Chi: '',
    Ghi_Chu: '',
    Image: 'assets/images/cccd.jpg',
  ),
];
