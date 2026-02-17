/**
 * Classe Apex de exemplo para gerenciamento de alunos de Taekwondo
 * Este é um exemplo de como seria uma classe Apex no Salesforce
 * 
 * Para usar este código:
 * 1. Crie um objeto customizado chamado "Student__c" no Salesforce
 * 2. Adicione os campos: Name, Email__c, Phone__c, BirthDate__c, 
 *    Address__c, Belt__c, Notes__c, RegistrationDate__c
 * 3. Deploy esta classe para sua org
 */
public class StudentController {
    
    /**
     * Busca todos os alunos cadastrados
     * @return Lista de alunos ordenados por nome
     */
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
    
    /**
     * Busca um aluno específico por ID
     * @param studentId ID do aluno
     * @return Objeto Student__c ou null se não encontrado
     */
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
    
    /**
     * Salva ou atualiza um aluno
     * @param student Objeto Student__c para salvar
     * @return Objeto Student__c salvo
     */
    public static Student__c saveStudent(Student__c student) {
        try {
            // Validações
            validateStudent(student);
            
            // Se não tem ID, é um novo registro
            if (student.Id == null) {
                student.RegistrationDate__c = Date.today();
            }
            
            upsert student;
            return student;
        } catch (Exception e) {
            throw new AuraHandledException('Erro ao salvar aluno: ' + e.getMessage());
        }
    }
    
    /**
     * Deleta um aluno
     * @param studentId ID do aluno a ser deletado
     */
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
    
    /**
     * Valida os dados do aluno antes de salvar
     * @param student Objeto Student__c para validar
     */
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
    
    /**
     * Valida formato de email
     * @param email Email para validar
     * @return true se válido, false caso contrário
     */
    private static Boolean isValidEmail(String email) {
        String emailRegex = '^[a-zA-Z0-9._|\\\\%#~`=?&/$^*!}{+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$';
        Pattern emailPattern = Pattern.compile(emailRegex);
        return emailPattern.matcher(email).matches();
    }
    
    /**
     * Busca alunos por faixa
     * @param belt Nome da faixa
     * @return Lista de alunos com a faixa especificada
     */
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
