/**
 * Controller Apex para uso em sites web (LWC ou Visualforce)
 * Este controller expõe métodos que podem ser chamados do frontend
 */
public class StudentWebController {
    
    /**
     * Busca todos os alunos
     * @AuraEnabled - Permite chamada do frontend (LWC)
     * cacheable=true - Permite cache para melhor performance
     */
    @AuraEnabled(cacheable=true)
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
     * Busca aluno por ID
     */
    @AuraEnabled(cacheable=true)
    public static Student__c getStudentById(String studentId) {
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
     * Salva um novo aluno ou atualiza existente
     * @AuraEnabled - Permite chamada do frontend
     * cacheable=false - Não pode ser cacheado (muda dados)
     */
    @AuraEnabled
    public static String saveStudent(String name, String email, String phone, 
                                     String birthDate, String address, String belt) {
        try {
            // Validações
            if (String.isBlank(name) || name.length() < 3) {
                return 'Erro: Nome deve ter pelo menos 3 caracteres';
            }
            
            if (String.isBlank(email) || !isValidEmail(email)) {
                return 'Erro: Email inválido';
            }
            
            // Criar objeto
            Student__c student = new Student__c(
                Name = name,
                Email__c = email,
                Phone__c = phone,
                BirthDate__c = Date.valueOf(birthDate),
                Address__c = address,
                Belt__c = belt,
                RegistrationDate__c = Date.today()
            );
            
            insert student;
            return 'Sucesso! Aluno cadastrado com ID: ' + student.Id;
            
        } catch (Exception e) {
            return 'Erro ao salvar: ' + e.getMessage();
        }
    }
    
    /**
     * Atualiza um aluno existente
     */
    @AuraEnabled
    public static String updateStudent(String studentId, String name, String email, 
                                      String phone, String address, String belt) {
        try {
            Student__c student = [
                SELECT Id FROM Student__c WHERE Id = :studentId LIMIT 1
            ];
            
            student.Name = name;
            student.Email__c = email;
            student.Phone__c = phone;
            student.Address__c = address;
            student.Belt__c = belt;
            
            update student;
            return 'Sucesso! Aluno atualizado.';
            
        } catch (Exception e) {
            return 'Erro ao atualizar: ' + e.getMessage();
        }
    }
    
    /**
     * Deleta um aluno
     */
    @AuraEnabled
    public static String deleteStudent(String studentId) {
        try {
            Student__c student = [
                SELECT Id FROM Student__c WHERE Id = :studentId LIMIT 1
            ];
            
            delete student;
            return 'Sucesso! Aluno deletado.';
            
        } catch (Exception e) {
            return 'Erro ao deletar: ' + e.getMessage();
        }
    }
    
    /**
     * Busca alunos por faixa
     */
    @AuraEnabled(cacheable=true)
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
    
    /**
     * Valida formato de email
     */
    private static Boolean isValidEmail(String email) {
        String emailRegex = '^[a-zA-Z0-9._|\\\\%#~`=?&/$^*!}{+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$';
        Pattern emailPattern = Pattern.compile(emailRegex);
        return emailPattern.matcher(email).matches();
    }
}
