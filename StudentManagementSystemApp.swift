//
//  StudentManagementSystemApp.swift
//  StudentManagementSystemApp
//
//  Created by francisco eduardo aramburoreyes on 01/09/25.
//

import SwiftUI

// MARK: - Clase StudentModell
class StudentModel: Identifiable {
    let id = UUID()
    var name: String
    var grades: [Int]
    
    init(name: String, grades: [Int]) {
        self.name = name
        self.grades = grades
    }
    
    func averageGrade() -> Double {
        guard !grades.isEmpty else { return 0.0 }
        return Double(grades.reduce(0, +)) / Double(grades.count)
    }
    
    func isPassing() -> Bool {
        return averageGrade() >= 60
    }
}

// MARK: - Clase Course
class Course: ObservableObject {
    @Published var students: [StudentModel] = []
    
    func addStudent(_ student: StudentModel) {
        students.append(student)
    }
    
    func removeStudent(at index: Int) {
        guard students.indices.contains(index) else { return }
        students.remove(at: index)
    }
    
    func courseAverage() -> Double {
        guard !students.isEmpty else { return 0.0 }
        let total = students.map { $0.averageGrade() }.reduce(0, +)
        return total / Double(students.count)
    }
    
    func sortByName() {
        students.sort { $0.name.lowercased() < $1.name.lowercased() }
    }
    
    func sortByAverage() {
        students.sort { $0.averageGrade() > $1.averageGrade() }
    }
    
    func topStudent() -> StudentModel? {
        return students.max(by: { $0.averageGrade() < $1.averageGrade() })
    }
}

// MARK: - Vista principal
struct StudentManagementView: View {
    @StateObject private var course = Course()
    @State private var newName: String = ""
    @State private var newGrades: String = ""
    
    var body: some View {
        NavigationView {
            VStack {
                // Formulario para agregar estudiante
                HStack {
                    TextField("Student Name", text: $newName)
                        .textFieldStyle(.roundedBorder)
                    
                    TextField("Grades (comma separated)", text: $newGrades)
                        .textFieldStyle(.roundedBorder)
                    
                    Button(action: addStudent) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                
                // Lista de estudiantes
                List {
                    ForEach(course.students) { student in
                        HStack {
                            Text(student.name)
                            Spacer()
                            Text(String(format: "%.1f", student.averageGrade()))
                                .bold()
                                .foregroundColor(student.isPassing() ? .green : .red)
                        }
                    }
                    .onDelete { indexSet in
                        indexSet.forEach { course.removeStudent(at: $0) }
                    }
                }
                
                // Botones de ordenamiento
                HStack {
                    Button("Sort by Name") { course.sortByName() }
                        .padding(.horizontal)
                        .buttonStyle(.borderedProminent)
                    
                    Button("Sort by Average") { course.sortByAverage() }
                        .padding(.horizontal)
                        .buttonStyle(.borderedProminent)
                }
                .padding(.bottom)
                
                // Promedio general del curso y mejor estudiante
                VStack {
                    Text("Course Average: \(String(format: "%.1f", course.courseAverage()))")
                        .font(.headline)
                    if let top = course.topStudent() {
                        Text("Top Student: \(top.name) ⭐ with Average \(String(format: "%.1f", top.averageGrade()))")
                            .foregroundColor(.orange)
                            .bold()
                    }
                }
                .padding(.bottom)
            }
            .navigationTitle("Student Management System")
        }
    }
    
    // Función para agregar estudiante
    private func addStudent() {
        let grades = newGrades
            .split(separator: ",")
            .compactMap { Int($0.trimmingCharacters(in: .whitespaces)) }
        
        guard !newName.isEmpty, !grades.isEmpty else { return }
        
        let student = StudentModel(name: newName, grades: grades)
        course.addStudent(student)
        
        newName = ""
        newGrades = ""
    }
}

// MARK: - Punto de entrada de la app
@main
struct StudentManagementSystemApp: App {
    var body: some Scene {
        WindowGroup {
            StudentManagementView()
        }
    }
}

// MARK: - Preview
struct StudentManagementView_Previews: PreviewProvider {
    static var previews: some View {
        StudentManagementView()
    }
}
