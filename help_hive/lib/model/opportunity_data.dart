class OpportunityData{
  // String op_id;
  String title;
  // String org_id;
  String description;
  // List<String> tags;
  DateTime startDate;
  DateTime endDate;
  String location;

  OpportunityData({
    // required this.op_id,
    required this.title,
    // required this.org_id,
    required this.description,
    // required this.tags,
    required this.startDate,
    required this.endDate,
    required this.location,
  });

  // String getOpId(){
  //   return op_id;
  // }

  String getTitle(){
    return title;
  }

  // String getOrgId(){
  //   return org_id;
  // }

  String getDescription(){
    return description;
  }

  // List<String> getTags(){
  //   return tags;
  // }

  DateTime getStartTime(){
    return startDate;
  }

  DateTime getEndTime(){
    return endDate;
  }

  String getLocation(){
    return location;
  }
}