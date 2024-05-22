class ApplicationData{
  String ap_id;
  String u_id;
  bool accepted;
  int age;
  String motivation;
  String op_id;
  String skills;
  String name;

  ApplicationData({
    required this.ap_id,
    required this.u_id,
    required this.accepted,
    required this.age,
    required this.motivation,
    required this.op_id,
    required this.skills,
    required this.name
  });

  String getOpportunityIdWithoutPrefix() {
    return op_id.substring("/opportunities/".length);
  }

  String getUserId(){
    return u_id;
  }

  bool getAccepted(){
    return accepted;
  }

  int getAge(){
    return age;
  }

  String getMotivation(){
    return motivation;
  }

  String getOpportunityId(){
    return op_id;
  }

  String getSkills(){
    return skills;
  }

  String getName(){
    return name;
  }
}