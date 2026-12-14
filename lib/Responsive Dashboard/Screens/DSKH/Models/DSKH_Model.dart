enum CustomerType {
  newCustomer('moi', 'Mới'),
  existingCustomer('cu', 'Cũ'),
  attention('luu_y', 'Lưu ý'),
  blocked('chan', 'Chặn');

  const CustomerType(this.databaseValue, this.label);

  final String databaseValue;
  final String label;

  static CustomerType fromDatabaseValue(String value) {
    return CustomerType.values.firstWhere(
      (type) => type.databaseValue == value,
      orElse: () => throw FormatException('Unknown customer type: $value'),
    );
  }
}

class Customer {
  Customer({
    required this.id,
    required this.name,
    required List<String> phoneNumbers,
    required this.openingDebtVnd,
    required this.currentDebtVnd,
    required this.type,
    required this.createdAt,
    this.identityNumber,
    this.cccdQrRaw,
    this.birthDate,
    this.cccdStoragePath,
    this.address,
    this.googleResourceName,
    this.note,
    this.updatedAt,
  }) : phoneNumbers = List.unmodifiable(phoneNumbers);

  final String id;
  final String name;
  final List<String> phoneNumbers;
  final String? identityNumber;
  final String? cccdQrRaw;
  final String? birthDate;
  final String? cccdStoragePath;
  final String? address;
  final int openingDebtVnd;
  final int currentDebtVnd;
  final CustomerType type;
  final String? googleResourceName;
  final String? note;
  final DateTime createdAt;
  final DateTime? updatedAt;
}

String formatVnd(int amount) {
  final formattedAmount = amount.abs().toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  final sign = amount < 0 ? '-' : '';
  return '$sign$formattedAmount đ';
}

String formatCustomerDate(DateTime date) {
  String twoDigits(int value) => value.toString().padLeft(2, '0');

  return '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year}';
}

final List<Customer> sampleCustomers = List.unmodifiable([
  Customer(
    id: 'KH070624100417',
    name: 'Phạm quốc trinh',
    phoneNumbers: ['0972244248', '0889414789'],
    openingDebtVnd: 0,
    currentDebtVnd: 3000000,
    type: CustomerType.existingCustomer,
    identityNumber: '095089005206',
    address: 'Buôn Ol, Đắk Drô, Krông Nô, Đắk Nông',
    note:
        'Gọi điện không nghe máy, nợ tua 30/9/2024, đặt 5h tua 17/11 không cho lấy vì không gọi điện được',
    createdAt: DateTime(2024, 6, 7, 10, 4, 17),
  ),
  Customer(
    id: 'KH010326001',
    name: 'Nguyễn Thành Lực',
    phoneNumbers: ['0362103365'],
    openingDebtVnd: 0,
    currentDebtVnd: 0,
    type: CustomerType.newCustomer,
    createdAt: DateTime(2026, 1, 3, 8, 51, 15),
  ),
  Customer(
    id: 'KH060923001',
    name: 'HUY LÂM',
    phoneNumbers: [
      '0393292796',
      '0349427750',
      '0398828300',
      '0859137538',
    ],
    openingDebtVnd: 0,
    currentDebtVnd: 4600000,
    type: CustomerType.existingCustomer,
    createdAt: DateTime(2023, 9, 6, 8, 46, 28),
  ),
]);
