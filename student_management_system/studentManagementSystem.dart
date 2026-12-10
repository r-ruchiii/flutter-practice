late String schoolName;

void addStudent(Map<String, int> students, String name, int marks){
  if(students.containsKey(name)){
    print('⚠️ $name already exists.');
  }else{
    students[name] = marks;
    print('✅ Added $name with $marks marks');
  }
}

int? getMarks(Map<String, int> students, String name) => students[name];

void showStudent(Map<String, int> students, String name){
  var mark = getMarks(students, name);
  if(mark != null){
    print('$name scored $mark');
  }else{
    print('❌ $name not found');
  }
}

void updateMarks(Map<String, int> students, {required String name, required int marks}){
  if(students.containsKey(name)){
    students[name] = marks;
    print('✏️ Updated $name to $marks');
  }else{
    print('❌ $name not found, can\'t update');
  }
}

void removeStudent(Map<String, int> students, String name){
  if(students.containsKey(name)){
    students.remove(name);
    print('🗑️ Removed $name');
  }else{
    print('❌ $name not found');
  }
}

String getGrade(int marks){
  if(marks>=90){
    return 'A';
  }else if(marks >= 75){
    return 'B';
  }else if(marks >= 50){
    return 'C';
  }else{
    return 'F';
  }
}

void showAll(Map<String, int> students){
  if(students.isEmpty){
    print('No students yet');
  }else{
    print('📋 All students:');
    for(var entry in students.entries){
      var grade = getGrade(entry.value);
      print('${entry.key} : ${entry.value} ($grade)');
    }
  }
}

List<String> getToppers(Map<String, int> students){
  var topper = students.entries.where((e) => e.value>=90).map((e) => e.key).toList();
  return topper;
}
// - If there are no students, return null, because you can't average nothing. 🤷‍♀️
// - Otherwise, add up all the marks (loop over .values) and divide by .length.
double? getAverage(Map<String, int> students){
  var sum = 0;
  if(students.isEmpty){
    return null;
  }
  for(var entry in students.entries){
      sum += entry.value;
    }
  return sum/students.length;
}

void main(){
  schoolName =   '===== Univest Public School =====';
  print(schoolName);

  Map<String,int> students = {};

  addStudent(students, 'Ruchi', 92);
  addStudent(students, 'Aman', 78);
  addStudent(students, 'Priya', 45);
  addStudent(students, 'Ruchi', 50);

  showStudent(students, 'Aman');
  showStudent(students, 'Rahul');
  print(students);

  addStudent(students, 'Neha', 89);
  addStudent(students, 'Ravi', 75);
  addStudent(students, 'Sita', 74);
  addStudent(students, 'Mohan', 50);

  updateMarks(students, name: 'Aman', marks: 85);
  updateMarks(students, name: 'Rahul', marks: 60);   // doesn't exist
  removeStudent(students, 'Priya');
  removeStudent(students, 'Rahul');                  // doesn't exist
  showAll(students);
  showAll({});

  print('🏆 Toppers: ${getToppers(students)}');
  print('📊 Average: ${getAverage(students) ?? 'No data'}');
  print('📊 Empty class average: ${getAverage({}) ?? 'No data'}');
}


