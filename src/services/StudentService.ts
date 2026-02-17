import AsyncStorage from '@react-native-async-storage/async-storage';
import {Student} from '../types/Student';

const STORAGE_KEY = '@taekwon_students';

export class StudentService {
  static async getAllStudents(): Promise<Student[]> {
    try {
      const data = await AsyncStorage.getItem(STORAGE_KEY);
      return data ? JSON.parse(data) : [];
    } catch (error) {
      console.error('Erro ao buscar alunos:', error);
      return [];
    }
  }

  static async getStudentById(id: string): Promise<Student | null> {
    try {
      const students = await this.getAllStudents();
      return students.find(student => student.id === id) || null;
    } catch (error) {
      console.error('Erro ao buscar aluno:', error);
      return null;
    }
  }

  static async saveStudent(student: Student): Promise<void> {
    try {
      const students = await this.getAllStudents();
      const existingIndex = students.findIndex(s => s.id === student.id);
      
      if (existingIndex >= 0) {
        students[existingIndex] = student;
      } else {
        students.push(student);
      }
      
      await AsyncStorage.setItem(STORAGE_KEY, JSON.stringify(students));
    } catch (error) {
      console.error('Erro ao salvar aluno:', error);
      throw error;
    }
  }

  static async deleteStudent(id: string): Promise<void> {
    try {
      const students = await this.getAllStudents();
      const filtered = students.filter(s => s.id !== id);
      await AsyncStorage.setItem(STORAGE_KEY, JSON.stringify(filtered));
    } catch (error) {
      console.error('Erro ao deletar aluno:', error);
      throw error;
    }
  }
}
