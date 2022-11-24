class PostOfficeList {
  PostOfficeList({
    required this.message,
    required this.status,
    required this.postOffice,
  });

  String message;
  String status;
  List<PostOffice> postOffice;

  factory PostOfficeList.fromMap(Map<String, dynamic> json) => PostOfficeList(
    message: json["Message"] ?? '',
    status: json["Status"] ?? '',
    postOffice: json["PostOffice"] == null ? [] : List<PostOffice>.from(json["PostOffice"].map((x) => PostOffice.fromMap(x))),
  );

}

class PostOffice {
  PostOffice({
    required this.name,
    required this.description,
    required this.branchType,
    required this.deliveryStatus,
    required this.circle,
    required this.district,
    required this.division,
    required this.region,
    required this.block,
    required this.state,
    required this.country,
    required this.pincode,
  });

  String name;
  String description;
  String branchType;
  String deliveryStatus;
  String circle;
  String district;
  String division;
  String region;
  String block;
  String state;
  String country;
  String pincode;

  factory PostOffice.fromMap(Map<String, dynamic> json) => PostOffice(
    name: json["Name"] ?? '',
    description: json["Description"] ?? '',
    branchType: json["BranchType"] ?? '',
    deliveryStatus: json["DeliveryStatus"] ?? '',
    circle: json["Circle"] ?? '',
    district: json["District"] ?? '',
    division: json["Division"] ?? '',
    region: json["Region"] ?? '',
    block: json["Block"] ?? '',
    state: json["State"] ?? '',
    country: json["Country"] ?? '',
    pincode: json["Pincode"] ?? '',
  );


}
