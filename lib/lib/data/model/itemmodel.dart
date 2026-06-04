// ignore_for_file: public_member_api_docs, sort_constructors_first
class ItemModel {
  String? Item;
  String? Barcode;
  String? Unit;
  String? Price;
  ItemModel({
    this.Item,
    this.Barcode,
    this.Unit,
    this.Price,
  });

  ItemModel.fromJson(Map<String, dynamic> json) {
    Item = json['Item'].toString();
    Barcode = json['Barcode'].toString();
    Unit = json['Unit'].toString();
    Price = json['Price'].toString();
  }
  // ItemModel.fromJson(Map<String, dynamic> json) {
  //   Item = json['name'];
  //   Barcode = json['username'];
  //   Unit = json['phone'];
  //   Price = json['email'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Item'] = this.Item;
    data['Barcode'] = this.Barcode;
    data['Unit'] = this.Unit;
    data['Price'] = this.Price;
    return data;
  }
}
