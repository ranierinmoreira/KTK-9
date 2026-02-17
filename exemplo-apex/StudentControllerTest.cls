/**
 * Classe de teste para StudentController
 * No Salesforce, todas as classes devem ter pelo menos 75% de cobertura de testes
 */
@isTest
private class StudentControllerTest {
    
    /**
     * Configura dados de teste
     */
    @testSetup
    static void setupTestData() {
        // Cria alguns alunos de teste
        List<Student__c> testStudents = new List<Student__c>();
        
        testStudents.add(new Student__c(
            Name = 'João Silva',
            Email__c = 'joao@test.com',
            Phone__c = '(11) 99999-9999',
            BirthDate__c = Date.newInstance(2000, 1, 15),
            Address__c = 'Rua Teste, 123',
            Belt__c = 'Branca',
            RegistrationDate__c = Date.today()
        ));
        
        testStudents.add(new Student__c(
            Name = 'Maria Santos',
            Email__c = 'maria@test.com',
            Phone__c = '(11) 88888-8888',
            BirthDate__c = Date.newInstance(1998, 5, 20),
            Address__c = 'Av. Teste, 456',
            Belt__c = 'Amarela',
            RegistrationDate__c = Date.today()
        ));
        
        insert testStudents;
    }
    
    /**
     * Testa busca de todos os alunos
     */
    @isTest
    static void testGetAllStudents() {
        Test.startTest();
        List<Student__c> students = StudentController.getAllStudents();
        Test.stopTest();
        
        System.assertNotEquals(null, students, 'Lista não deve ser nula');
        System.assertEquals(2, students.size(), 'Deve retornar 2 alunos');
    }
    
    /**
     * Testa busca de aluno por ID
     */
    @isTest
    static void testGetStudentById() {
        Student__c testStudent = [SELECT Id FROM Student__c LIMIT 1];
        
        Test.startTest();
        Student__c student = StudentController.getStudentById(testStudent.Id);
        Test.stopTest();
        
        System.assertNotEquals(null, student, 'Aluno não deve ser nulo');
        System.assertEquals(testStudent.Id, student.Id, 'IDs devem ser iguais');
    }
    
    /**
     * Testa salvamento de novo aluno
     */
    @isTest
    static void testSaveNewStudent() {
        Student__c newStudent = new Student__c(
            Name = 'Pedro Costa',
            Email__c = 'pedro@test.com',
            Phone__c = '(11) 77777-7777',
            BirthDate__c = Date.newInstance(1995, 3, 10),
            Address__c = 'Rua Nova, 789',
            Belt__c = 'Verde'
        );
        
        Test.startTest();
        Student__c savedStudent = StudentController.saveStudent(newStudent);
        Test.stopTest();
        
        System.assertNotEquals(null, savedStudent.Id, 'Aluno deve ter ID após salvar');
        System.assertNotEquals(null, savedStudent.RegistrationDate__c, 'Data de registro deve ser preenchida');
    }
    
    /**
     * Testa atualização de aluno existente
     */
    @isTest
    static void testUpdateStudent() {
        Student__c existingStudent = [SELECT Id, Name FROM Student__c LIMIT 1];
        existingStudent.Name = 'Nome Atualizado';
        
        Test.startTest();
        Student__c updatedStudent = StudentController.saveStudent(existingStudent);
        Test.stopTest();
        
        System.assertEquals('Nome Atualizado', updatedStudent.Name, 'Nome deve ser atualizado');
    }
    
    /**
     * Testa exclusão de aluno
     */
    @isTest
    static void testDeleteStudent() {
        Student__c testStudent = [SELECT Id FROM Student__c LIMIT 1];
        Id studentId = testStudent.Id;
        
        Test.startTest();
        StudentController.deleteStudent(studentId);
        Test.stopTest();
        
        List<Student__c> remainingStudents = [
            SELECT Id FROM Student__c WHERE Id = :studentId
        ];
        
        System.assertEquals(0, remainingStudents.size(), 'Aluno deve ser deletado');
    }
    
    /**
     * Testa busca por faixa
     */
    @isTest
    static void testGetStudentsByBelt() {
        Test.startTest();
        List<Student__c> students = StudentController.getStudentsByBelt('Branca');
        Test.stopTest();
        
        System.assertNotEquals(null, students, 'Lista não deve ser nula');
        for (Student__c student : students) {
            System.assertEquals('Branca', student.Belt__c, 'Todos devem ter faixa Branca');
        }
    }
    
    /**
     * Testa validação de dados inválidos
     */
    @isTest
    static void testValidationErrors() {
        Student__c invalidStudent = new Student__c(
            Name = 'AB', // Muito curto
            Email__c = 'email-invalido', // Email inválido
            Phone__c = '', // Vazio
            Belt__c = 'Branca'
        );
        
        Test.startTest();
        try {
            StudentController.saveStudent(invalidStudent);
            System.assert(false, 'Deveria ter lançado exceção');
        } catch (Exception e) {
            System.assert(true, 'Exceção esperada: ' + e.getMessage());
        }
        Test.stopTest();
    }
}
