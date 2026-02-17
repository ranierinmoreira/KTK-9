import React, {useState, useEffect, useCallback} from 'react';
import {
  View,
  Text,
  StyleSheet,
  FlatList,
  TouchableOpacity,
  SafeAreaView,
  Alert,
  RefreshControl,
} from 'react-native';
import {StackNavigationProp} from '@react-navigation/stack';
import {RootStackParamList} from '../../App';
import {Student} from '../types/Student';
import {StudentService} from '../services/StudentService';
import {formatDate} from '../utils/helpers';

type StudentListScreenNavigationProp = StackNavigationProp<
  RootStackParamList,
  'StudentList'
>;

interface Props {
  navigation: StudentListScreenNavigationProp;
}

const StudentListScreen: React.FC<Props> = ({navigation}) => {
  const [students, setStudents] = useState<Student[]>([]);
  const [refreshing, setRefreshing] = useState(false);

  const loadStudents = useCallback(async () => {
    try {
      const data = await StudentService.getAllStudents();
      setStudents(data.sort((a, b) => a.name.localeCompare(b.name)));
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível carregar os alunos');
    }
  }, []);

  useEffect(() => {
    const unsubscribe = navigation.addListener('focus', () => {
      loadStudents();
    });

    return unsubscribe;
  }, [navigation, loadStudents]);

  const onRefresh = useCallback(async () => {
    setRefreshing(true);
    await loadStudents();
    setRefreshing(false);
  }, [loadStudents]);

  const handleDelete = (student: Student) => {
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
              await loadStudents();
              Alert.alert('Sucesso', 'Aluno excluído com sucesso');
            } catch (error) {
              Alert.alert('Erro', 'Não foi possível excluir o aluno');
            }
          },
        },
      ],
    );
  };

  const renderStudentItem = ({item}: {item: Student}) => (
    <TouchableOpacity
      style={styles.studentCard}
      onPress={() => navigation.navigate('StudentDetail', {studentId: item.id})}
      onLongPress={() => handleDelete(item)}>
      <View style={styles.studentHeader}>
        <Text style={styles.studentName}>{item.name}</Text>
        <View style={[styles.beltBadge, {backgroundColor: getBeltColor(item.belt)}]}>
          <Text style={styles.beltText}>{item.belt}</Text>
        </View>
      </View>
      <Text style={styles.studentEmail}>{item.email}</Text>
      <Text style={styles.studentPhone}>{item.phone}</Text>
      <Text style={styles.studentDate}>
        Cadastrado em: {formatDate(item.registrationDate)}
      </Text>
    </TouchableOpacity>
  );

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

  if (students.length === 0) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.emptyContainer}>
          <Text style={styles.emptyText}>Nenhum aluno cadastrado</Text>
          <TouchableOpacity
            style={styles.addButton}
            onPress={() => navigation.navigate('StudentForm')}>
            <Text style={styles.addButtonText}>Cadastrar Primeiro Aluno</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView style={styles.container}>
      <FlatList
        data={students}
        renderItem={renderStudentItem}
        keyExtractor={item => item.id}
        contentContainerStyle={styles.listContent}
        refreshControl={
          <RefreshControl refreshing={refreshing} onRefresh={onRefresh} />
        }
      />
    </SafeAreaView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f5f5f5',
  },
  listContent: {
    padding: 15,
  },
  studentCard: {
    backgroundColor: '#fff',
    borderRadius: 10,
    padding: 15,
    marginBottom: 15,
    elevation: 2,
    shadowColor: '#000',
    shadowOffset: {width: 0, height: 1},
    shadowOpacity: 0.22,
    shadowRadius: 2.22,
  },
  studentHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 8,
  },
  studentName: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#333',
    flex: 1,
  },
  beltBadge: {
    paddingHorizontal: 12,
    paddingVertical: 4,
    borderRadius: 12,
    borderWidth: 1,
    borderColor: '#ddd',
  },
  beltText: {
    fontSize: 12,
    fontWeight: 'bold',
    color: '#333',
  },
  studentEmail: {
    fontSize: 14,
    color: '#666',
    marginBottom: 4,
  },
  studentPhone: {
    fontSize: 14,
    color: '#666',
    marginBottom: 4,
  },
  studentDate: {
    fontSize: 12,
    color: '#999',
    marginTop: 4,
  },
  emptyContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 20,
  },
  emptyText: {
    fontSize: 18,
    color: '#666',
    marginBottom: 20,
  },
  addButton: {
    backgroundColor: '#d32f2f',
    padding: 15,
    borderRadius: 10,
    paddingHorizontal: 30,
  },
  addButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
  },
});

export default StudentListScreen;
