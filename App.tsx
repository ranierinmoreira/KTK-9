import React from 'react';
import {NavigationContainer} from '@react-navigation/native';
import {createStackNavigator} from '@react-navigation/stack';
import {StatusBar} from 'react-native';
import HomeScreen from './src/screens/HomeScreen';
import StudentFormScreen from './src/screens/StudentFormScreen';
import StudentListScreen from './src/screens/StudentListScreen';
import StudentDetailScreen from './src/screens/StudentDetailScreen';

export type RootStackParamList = {
  Home: undefined;
  StudentForm: {studentId?: string} | undefined;
  StudentList: undefined;
  StudentDetail: {studentId: string};
};

const Stack = createStackNavigator<RootStackParamList>();

const App = () => {
  return (
    <NavigationContainer>
      <StatusBar barStyle="dark-content" backgroundColor="#fff" />
      <Stack.Navigator
        initialRouteName="Home"
        screenOptions={{
          headerStyle: {
            backgroundColor: '#d32f2f',
          },
          headerTintColor: '#fff',
          headerTitleStyle: {
            fontWeight: 'bold',
          },
        }}>
        <Stack.Screen
          name="Home"
          component={HomeScreen}
          options={{title: 'Academia de Taekwondo'}}
        />
        <Stack.Screen
          name="StudentForm"
          component={StudentFormScreen}
          options={{title: 'Cadastro de Aluno'}}
        />
        <Stack.Screen
          name="StudentList"
          component={StudentListScreen}
          options={{title: 'Lista de Alunos'}}
        />
        <Stack.Screen
          name="StudentDetail"
          component={StudentDetailScreen}
          options={{title: 'Detalhes do Aluno'}}
        />
      </Stack.Navigator>
    </NavigationContainer>
  );
};

export default App;
