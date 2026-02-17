import React, {useState, useEffect} from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  SafeAreaView,
  Alert,
} from 'react-native';
import {StackNavigationProp} from '@react-navigation/stack';
import {RouteProp} from '@react-navigation/native';
import {RootStackParamList} from '../../App';
import {Student} from '../types/Student';
import {StudentService} from '../services/StudentService';
import {formatDate} from '../utils/helpers';

type StudentDetailScreenNavigationProp = StackNavigationProp<
  RootStackParamList,
  'StudentDetail'
>;
type StudentDetailScreenRouteProp = RouteProp<RootStackParamList, 'StudentDetail'>;

interface Props {
  navigation: StudentDetailScreenNavigationProp;
  route: StudentDetailScreenRouteProp;
}

const StudentDetailScreen: React.FC<Props> = ({navigation, route}) => {
  const {studentId} = route.params;
  const [student, setStudent] = useState<Student | null>(null);

  useEffect(() => {
    loadStudent();
  }, [studentId]);

  const loadStudent = async () => {
    const data = await StudentService.getStudentById(studentId);
    setStudent(data);
  };

  const handleEdit = () => {
    navigation.navigate('StudentForm', {studentId});
  };

  const handleDelete = () => {
    if (!student) return;

    Alert.alert(
      'Confirmar Exclusão',
      `Deseja realmente excluir o aluno ${student.name}?`,
      [
        {text: 'Cancelar', style: 'cancel'},
        {
          text: 'Excluir',
          style: 'destructive',
          onPress: async () => {
            try {
              await StudentService.deleteStudent(student.id);
              Alert.alert('Sucesso', 'Aluno excluído com sucesso', [
                {
                  text: 'OK',
                  onPress: () => navigation.navigate('StudentList'),
                },
              ]);
            } catch (error) {
              Alert.alert('Erro', 'Não foi possível excluir o aluno');
            }
          },
        },
      ],
    );
  };

  if (!student) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.centerContainer}>
          <Text style={styles.loadingText}>Carregando...</Text>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView style={styles.scrollView} contentContainerStyle={styles.content}>
        <View style={styles.header}>
          <View style={[styles.beltBadge, {backgroundColor: getBeltColor(student.belt)}]}>
            <Text style={styles.beltText}>{student.belt}</Text>
          </View>
          <Text style={styles.name}>{student.name}</Text>
        </View>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>Informações de Contato</Text>
          <View style={styles.infoRow}>
            <Text style={styles.infoLabel}>Email:</Text>
            <Text style={styles.infoValue}>{student.email}</Text>
          </View>
          <View style={styles.infoRow}>
            <Text style={styles.infoLabel}>Telefone:</Text>
            <Text style={styles.infoValue}>{student.phone}</Text>
          </View>
        </View>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>Informações Pessoais</Text>
          <View style={styles.infoRow}>
            <Text style={styles.infoLabel}>Data de Nascimento:</Text>
            <Text style={styles.infoValue}>{formatDate(student.birthDate)}</Text>
          </View>
          <View style={styles.infoRow}>
            <Text style={styles.infoLabel}>Endereço:</Text>
            <Text style={styles.infoValue}>{student.address}</Text>
          </View>
        </View>

        <View style={styles.section}>
          <Text style={styles.sectionTitle}>Informações da Academia</Text>
          <View style={styles.infoRow}>
            <Text style={styles.infoLabel}>Faixa:</Text>
            <Text style={styles.infoValue}>{student.belt}</Text>
          </View>
          <View style={styles.infoRow}>
            <Text style={styles.infoLabel}>Data de Cadastro:</Text>
            <Text style={styles.infoValue}>{formatDate(student.registrationDate)}</Text>
          </View>
        </View>

        {student.notes && (
          <View style={styles.section}>
            <Text style={styles.sectionTitle}>Observações</Text>
            <Text style={styles.notesText}>{student.notes}</Text>
          </View>
        )}

        <View style={styles.buttonContainer}>
          <TouchableOpacity style={styles.editButton} onPress={handleEdit}>
            <Text style={styles.buttonText}>Editar</Text>
          </TouchableOpacity>
          <TouchableOpacity style={styles.deleteButton} onPress={handleDelete}>
            <Text style={styles.buttonText}>Excluir</Text>
          </TouchableOpacity>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
};

const getBeltColor = (belt: string): string => {
  const colors: Record<string, string> = {
    Branca: '#ffffff',
    Amarela: '#ffeb3b',
    Verde: '#4caf50',
    Azul: '#2196f3',
    Vermelha: '#f44336',
    Preta: '#212121',
  };
  return colors[belt] || '#ccc';
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f5f5f5',
  },
  scrollView: {
    flex: 1,
  },
  content: {
    padding: 20,
  },
  centerContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
  },
  loadingText: {
    fontSize: 18,
    color: '#666',
  },
  header: {
    alignItems: 'center',
    marginBottom: 30,
    paddingBottom: 20,
    borderBottomWidth: 1,
    borderBottomColor: '#ddd',
  },
  beltBadge: {
    paddingHorizontal: 20,
    paddingVertical: 8,
    borderRadius: 20,
    marginBottom: 15,
    borderWidth: 1,
    borderColor: '#ddd',
  },
  beltText: {
    fontSize: 16,
    fontWeight: 'bold',
    color: '#333',
  },
  name: {
    fontSize: 28,
    fontWeight: 'bold',
    color: '#333',
    textAlign: 'center',
  },
  section: {
    backgroundColor: '#fff',
    borderRadius: 10,
    padding: 15,
    marginBottom: 15,
    elevation: 1,
    shadowColor: '#000',
    shadowOffset: {width: 0, height: 1},
    shadowOpacity: 0.18,
    shadowRadius: 1.0,
  },
  sectionTitle: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#d32f2f',
    marginBottom: 15,
  },
  infoRow: {
    flexDirection: 'row',
    marginBottom: 12,
    flexWrap: 'wrap',
  },
  infoLabel: {
    fontSize: 16,
    fontWeight: '600',
    color: '#666',
    width: 140,
  },
  infoValue: {
    fontSize: 16,
    color: '#333',
    flex: 1,
  },
  notesText: {
    fontSize: 16,
    color: '#333',
    lineHeight: 24,
  },
  buttonContainer: {
    flexDirection: 'row',
    gap: 15,
    marginTop: 10,
    marginBottom: 20,
  },
  editButton: {
    flex: 1,
    backgroundColor: '#1976d2',
    padding: 18,
    borderRadius: 10,
    alignItems: 'center',
    elevation: 3,
    shadowColor: '#000',
    shadowOffset: {width: 0, height: 2},
    shadowOpacity: 0.25,
    shadowRadius: 3.84,
  },
  deleteButton: {
    flex: 1,
    backgroundColor: '#d32f2f',
    padding: 18,
    borderRadius: 10,
    alignItems: 'center',
    elevation: 3,
    shadowColor: '#000',
    shadowOffset: {width: 0, height: 2},
    shadowOpacity: 0.25,
    shadowRadius: 3.84,
  },
  buttonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
  },
});

export default StudentDetailScreen;
