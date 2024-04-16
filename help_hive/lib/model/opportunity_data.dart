class OpportunityData{
  String oid;
  String title;
  String org_id;
  String description;
  List<String> tags;
  DateTime startDate;
  DateTime endDate;

  OpportunityData({
    required this.oid,
    required this.title,
    required this.org_id,
    required this.description,
    required this.tags,
    required this.startDate,
    required this.endDate,
  });

  String getOid(){
    return oid;
  }

  String getTitle(){
    return title;
  }

  String getOrg_id(){
    return org_id;
  }
}