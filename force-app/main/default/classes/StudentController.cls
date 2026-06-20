/**
 * Classe Apex de exemplo para gerenciamento de alunos de Taekwondo
 */
public class StudentController {
    
    public static List<Student__c> getAllStudents() {
        try {
            return [
                SELECT Id, Name, Email__c, Phone__c, BirthDate__c, 
                       Address__c, Belt__c, RegistrationDate__c, Notes__c
                FROM Student__c
                ORDER BY Name ASC
                LIMIT 100
            ];
        } catch (Exception e) {
            throw new AuraHandledException('Erro ao buscar alunos: ' + e.getMessage());
        }
    }
    
    public static Student__c getStudentById(Id studentId) {
        try {
            List<Student__c> students = [
                SELECT Id, Name, Email__c, Phone__c, BirthDate__c, 
                       Address__c, Belt__c, RegistrationDate__c, Notes__c
                FROM Student__c
                WHERE Id = :studentId
                LIMIT 1
            ];
            
            return students.isEmpty() ? null : students[0];
        } catch (Exception e) {
            throw new AuraHandledException('Erro ao buscar aluno: ' + e.getMessage());
        }
    }
    
    public static Student__c saveStudent(Student__c student) {
        try {
            validateStudent(student);
            
            if (student.Id == null) {
                student.RegistrationDate__c = Date.today();
            }
            
            upsert student;
            return student;
        } catch (Exception e) {
            throw new AuraHandledException('Erro ao salvar aluno: ' + e.getMessage());
        }
    }
    
    public static void deleteStudent(Id studentId) {
        try {
            Student__c student = [
                SELECT Id FROM Student__c WHERE Id = :studentId LIMIT 1
            ];
            
            if (student != null) {
                delete student;
            }
        } catch (Exception e) {
            throw new AuraHandledException('Erro ao deletar aluno: ' + e.getMessage());
        }
    }
    
    private static void validateStudent(Student__c student) {
        if (String.isBlank(student.Name) || student.Name.length() < 3) {
            throw new IllegalArgumentException('Nome deve ter pelo menos 3 caracteres');
        }
        
        if (String.isBlank(student.Email__c) || !isValidEmail(student.Email__c)) {
            throw new IllegalArgumentException('Email inválido');
        }
        
        if (String.isBlank(student.Phone__c)) {
            throw new IllegalArgumentException('Telefone é obrigatório');
        }
        
        if (student.BirthDate__c == null) {
            throw new IllegalArgumentException('Data de nascimento é obrigatória');
        }
        
        if (String.isBlank(student.Address__c)) {
            throw new IllegalArgumentException('Endereço é obrigatório');
        }
        
        if (String.isBlank(student.Belt__c)) {
            throw new IllegalArgumentException('Faixa é obrigatória');
        }
    }
    
    private static Boolean isValidEmail(String email) {
        String emailRegex = '^[a-zA-Z0-9._|\\\\%#~`=?&/$^*!}{+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$';
        Pattern emailPattern = Pattern.compile(emailRegex);
        return emailPattern.matcher(email).matches();
    }
    
    public static List<Student__c> getStudentsByBelt(String belt) {
        try {
            return [
                SELECT Id, Name, Email__c, Phone__c, Belt__c
                FROM Student__c
                WHERE Belt__c = :belt
                ORDER BY Name ASC
            ];
        } catch (Exception e) {
            throw new AuraHandledException('Erro ao buscar alunos por faixa: ' + e.getMessage());
        }
    }
}
