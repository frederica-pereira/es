class ApplicationData{
  bool accepted;
  int age;
  String motivation;
  String op_id;
  String skills;

  ApplicationData({
    required this.accepted,
    required this.age,
    required this.motivation,
    required this.op_id,
    required this.skills,
  });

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
}