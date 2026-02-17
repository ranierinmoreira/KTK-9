import React, {useState, useEffect} from 'react';
import {
  View,
  Text,
  TextInput,
  StyleSheet,
  TouchableOpacity,
  ScrollView,
  SafeAreaView,
  Alert,
  Platform,
} from 'react-native';
import {StackNavigationProp} from '@react-navigation/stack';
import {RouteProp} from '@react-navigation/native';
import {RootStackParamList} from '../../App';
import {Student, BeltLevel, beltLevels} from '../types/Student';
import {StudentService} from '../services/StudentService';
import {generateId, validateEmail, validatePhone} from '../utils/helpers';

type StudentFormScreenNavigationProp = StackNavigationProp<
  RootStackParamList,
  'StudentForm'
>;
type StudentFormScreenRouteProp = RouteProp<RootStackParamList, 'StudentForm'>;

interface Props {
  navigation: StudentFormScreenNavigationProp;
  route: StudentFormScreenRouteProp;
}

const StudentFormScreen: React.FC<Props> = ({navigation, route}) => {
  const studentId = route.params?.studentId;
  const isEditing = !!studentId;

  const [formData, setFormData] = useState<Partial<Student>>({
    name: '',
    email: '',
    phone: '',
    birthDate: '',
    address: '',
    belt: 'Branca',
    notes: '',
  });

  const [errors, setErrors] = useState<Record<string, string>>({});

  useEffect(() => {
    if (isEditing && studentId) {
      loadStudent();
    } else {
      setFormData({
        ...formData,
        registrationDate: new Date().toISOString().split('T')[0],
      });
    }
  }, [studentId]);

  const loadStudent = async () => {
    if (!studentId) return;
    const student = await StudentService.getStudentById(studentId);
    if (student) {
      setFormData(student);
    }
  };

  const validateForm = (): boolean => {
    const newErrors: Record<string, string> = {};

    if (!formData.name || formData.name.trim().length < 3) {
      newErrors.name = 'Nome deve ter pelo menos 3 caracteres';
    }

    if (!formData.email || !validateEmail(formData.email)) {
      newErrors.email = 'Email inválido';
    }

    if (!formData.phone || !validatePhone(formData.phone)) {
      newErrors.phone = 'Telefone inválido';
    }

    if (!formData.birthDate) {
      newErrors.birthDate = 'Data de nascimento é obrigatória';
    }

    if (!formData.address || formData.address.trim().length < 5) {
      newErrors.address = 'Endereço deve ter pelo menos 5 caracteres';
    }

    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };

  const handleSave = async () => {
    if (!validateForm()) {
      Alert.alert('Erro', 'Por favor, corrija os erros no formulário');
      return;
    }

    try {
      const student: Student = {
        id: studentId || generateId(),
        name: formData.name!,
        email: formData.email!,
        phone: formData.phone!,
        birthDate: formData.birthDate!,
        address: formData.address!,
        belt: formData.belt!,
        registrationDate:
          formData.registrationDate || new Date().toISOString().split('T')[0],
        notes: formData.notes,
      };

      await StudentService.saveStudent(student);
      Alert.alert(
        'Sucesso',
        isEditing ? 'Aluno atualizado com sucesso!' : 'Aluno cadastrado com sucesso!',
        [
          {
            text: 'OK',
            onPress: () => navigation.goBack(),
          },
        ],
      );
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível salvar o aluno');
    }
  };

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView style={styles.scrollView} contentContainerStyle={styles.content}>
        <View style={styles.formGroup}>
          <Text style={styles.label}>Nome Completo *</Text>
          <TextInput
            style={[styles.input, errors.name && styles.inputError]}
            value={formData.name}
            onChangeText={text => {
              setFormData({...formData, name: text});
              if (errors.name) setErrors({...errors, name: ''});
            }}
            placeholder="Digite o nome completo"
          />
          {errors.name && <Text style={styles.errorText}>{errors.name}</Text>}
        </View>

        <View style={styles.formGroup}>
          <Text style={styles.label}>Email *</Text>
          <TextInput
            style={[styles.input, errors.email && styles.inputError]}
            value={formData.email}
            onChangeText={text => {
              setFormData({...formData, email: text});
              if (errors.email) setErrors({...errors, email: ''});
            }}
            placeholder="email@exemplo.com"
            keyboardType="email-address"
            autoCapitalize="none"
          />
          {errors.email && <Text style={styles.errorText}>{errors.email}</Text>}
        </View>

        <View style={styles.formGroup}>
          <Text style={styles.label}>Telefone *</Text>
          <TextInput
            style={[styles.input, errors.phone && styles.inputError]}
            value={formData.phone}
            onChangeText={text => {
              setFormData({...formData, phone: text});
              if (errors.phone) setErrors({...errors, phone: ''});
            }}
            placeholder="(00) 00000-0000"
            keyboardType="phone-pad"
          />
          {errors.phone && <Text style={styles.errorText}>{errors.phone}</Text>}
        </View>

        <View style={styles.formGroup}>
          <Text style={styles.label}>Data de Nascimento *</Text>
          <TextInput
            style={[styles.input, errors.birthDate && styles.inputError]}
            value={formData.birthDate}
            onChangeText={text => {
              setFormData({...formData, birthDate: text});
              if (errors.birthDate) setErrors({...errors, birthDate: ''});
            }}
            placeholder="DD/MM/AAAA"
          />
          {errors.birthDate && (
            <Text style={styles.errorText}>{errors.birthDate}</Text>
          )}
        </View>

        <View style={styles.formGroup}>
          <Text style={styles.label}>Endereço *</Text>
          <TextInput
            style={[styles.input, errors.address && styles.inputError]}
            value={formData.address}
            onChangeText={text => {
              setFormData({...formData, address: text});
              if (errors.address) setErrors({...errors, address: ''});
            }}
            placeholder="Rua, número, bairro, cidade"
            multiline
          />
          {errors.address && (
            <Text style={styles.errorText}>{errors.address}</Text>
          )}
        </View>

        <View style={styles.formGroup}>
          <Text style={styles.label}>Faixa *</Text>
          <View style={styles.beltContainer}>
            {beltLevels.map(belt => (
              <TouchableOpacity
                key={belt}
                style={[
                  styles.beltButton,
                  formData.belt === belt && styles.beltButtonActive,
                ]}
                onPress={() => setFormData({...formData, belt})}>
                <Text
                  style={[
                    styles.beltButtonText,
                    formData.belt === belt && styles.beltButtonTextActive,
                  ]}>
                  {belt}
                </Text>
              </TouchableOpacity>
            ))}
          </View>
        </View>

        <View style={styles.formGroup}>
          <Text style={styles.label}>Observações</Text>
          <TextInput
            style={[styles.input, styles.textArea]}
            value={formData.notes}
            onChangeText={text => setFormData({...formData, notes: text})}
            placeholder="Observações adicionais (opcional)"
            multiline
            numberOfLines={4}
          />
        </View>

        <TouchableOpacity style={styles.saveButton} onPress={handleSave}>
          <Text style={styles.saveButtonText}>
            {isEditing ? 'Atualizar' : 'Cadastrar'}
          </Text>
        </TouchableOpacity>
      </ScrollView>
    </SafeAreaView>
  );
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
  formGroup: {
    marginBottom: 20,
  },
  label: {
    fontSize: 16,
    fontWeight: '600',
    color: '#333',
    marginBottom: 8,
  },
  input: {
    backgroundColor: '#fff',
    borderWidth: 1,
    borderColor: '#ddd',
    borderRadius: 8,
    padding: 12,
    fontSize: 16,
    color: '#333',
  },
  inputError: {
    borderColor: '#d32f2f',
  },
  textArea: {
    minHeight: 100,
    textAlignVertical: 'top',
  },
  errorText: {
    color: '#d32f2f',
    fontSize: 12,
    marginTop: 4,
  },
  beltContainer: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 10,
  },
  beltButton: {
    paddingHorizontal: 16,
    paddingVertical: 10,
    borderRadius: 8,
    borderWidth: 1,
    borderColor: '#ddd',
    backgroundColor: '#fff',
  },
  beltButtonActive: {
    backgroundColor: '#d32f2f',
    borderColor: '#d32f2f',
  },
  beltButtonText: {
    fontSize: 14,
    color: '#333',
  },
  beltButtonTextActive: {
    color: '#fff',
    fontWeight: 'bold',
  },
  saveButton: {
    backgroundColor: '#d32f2f',
    padding: 18,
    borderRadius: 10,
    alignItems: 'center',
    marginTop: 10,
    marginBottom: 20,
    elevation: 3,
    shadowColor: '#000',
    shadowOffset: {width: 0, height: 2},
    shadowOpacity: 0.25,
    shadowRadius: 3.84,
  },
  saveButtonText: {
    color: '#fff',
    fontSize: 18,
    fontWeight: 'bold',
  },
});

export default StudentFormScreen;
