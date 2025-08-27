import SwiftUI

struct Student: Identifiable {
    let id = UUID()
    var name: String
    var grade: Double
}

struct GradeBookView: View {
    @State private var students: [Student] = [
        Student(name: "Alice", grade: 95),
        Student(name: "Bob", grade: 88)
    ]
    
    @State private var newName: String = ""
    @State private var newGrade: String = ""
    
    @State private var isAscending: Bool = true
    
    var averageGrade: Double {
        guard !students.isEmpty else { return 0 }
        return students.map { $0.grade }.reduce(0, +) / Double(students.count)
    }
    
    var body: some View {
        VStack {
            Text("GradeBook")
                .font(.largeTitle)
                .bold()
                .padding(.top)
            
            HStack {
                Spacer()
                Button(action: {
                    isAscending.toggle()
                    students.sort {
                        isAscending ? $0.grade < $1.grade : $0.grade > $1.grade
                    }
                }) {
                    Image(systemName: "arrow.up.arrow.down.circle.fill")
                        .font(.title2)
                }
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading) {
                Text("Student Grades")
                    .font(.title2)
                    .foregroundColor(.blue)
                Text("Average Grade: \(averageGrade, specifier: "%.1f")")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal)
            .padding(.top, 4)
            
            List(students) { student in
                HStack {
                    Text(student.name)
                    Spacer()
                    Text("\(Int(student.grade))")
                        .bold()
                }
            }
            
            // Formulario para agregar nuevos estudiantes
            HStack {
                TextField("Student Name", text: $newName)
                    .textFieldStyle(.roundedBorder)
                TextField("Grade", text: $newGrade)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                Button(action: addStudent) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title)
                        .foregroundColor(.blue)
                }
            }
            .padding()
        }
    }
    
    private func addStudent() {
        guard !newName.isEmpty, let grade = Double(newGrade) else { return }
        students.append(Student(name: newName, grade: grade))
        newName = ""
        newGrade = ""
        
        // Mantener orden actual
        students.sort {
            isAscending ? $0.grade < $1.grade : $0.grade > $1.grade
        }
    }
}

#Preview {
    GradeBookView()
}
