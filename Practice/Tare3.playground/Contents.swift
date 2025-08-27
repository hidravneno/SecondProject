import Foundation

// Clase Student
class Student {
    var name: String
    var age: Int
    var grades: [Int]
    
    init(name: String, age: Int, grades: [Int]) {
        self.name = name
        self.age = age
        self.grades = grades
    }
    
    // Método para calcular el promedio
    func averageGrade() -> Double {
        guard !grades.isEmpty else { return 0.0 }
        let sum = grades.reduce(0, +)
        return Double(sum) / Double(grades.count)
    }
    
    // Método para determinar si aprueba
    func isPassing() -> Bool {
        return averageGrade() >= 60
    }
    
    // Mostrar información del estudiante
    func displayInfo() {
        print("Student: \(name)")
        print("Average: \(String(format: "%.2f", averageGrade()))")
        print("Status: \(isPassing() ? "Passing ✅" : "Failing ❌")")
        print()
    }
}

// Clase Course
class Course {
    var name: String
    private var students: [Student] = [] // encapsulación
    
    init(name: String) {
        self.name = name
    }
    
    // Método para agregar estudiantes
    func addStudent(_ student: Student) {
        students.append(student)
    }
    
    // Calcular promedio del curso
    func courseAverage() -> Double {
        guard !students.isEmpty else { return 0.0 }
        let total = students.map { $0.averageGrade() }.reduce(0, +)
        return total / Double(students.count)
    }
    
    // Desafío extra: Mejor estudiante
    func topStudent() -> Student? {
        return students.max(by: { $0.averageGrade() < $1.averageGrade() })
    }
    
    // Mostrar información del curso
    func displayCourseInfo() {
        for student in students {
            student.displayInfo()
        }
        print("Course Average: \(String(format: "%.2f", courseAverage()))")
        
        if let best = topStudent() {
            print("Top Student: \(best.name) ⭐ with Average \(String(format: "%.2f", best.averageGrade()))")
        }
    }
}

//  Prueba
let alice = Student(name: "Alice", age: 20, grades: [90, 80, 83])
let bob = Student(name: "Bob", age: 22, grades: [95, 88, 92])
let charlie = Student(name: "Charlie", age: 19, grades: [55, 60, 58])

let mathCourse = Course(name: "Math 101")
mathCourse.addStudent(alice)
mathCourse.addStudent(bob)
mathCourse.addStudent(charlie)

mathCourse.displayCourseInfo()
