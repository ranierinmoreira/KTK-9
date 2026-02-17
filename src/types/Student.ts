export interface Student {
  id: string;
  name: string;
  email: string;
  phone: string;
  birthDate: string;
  address: string;
  belt: BeltLevel;
  registrationDate: string;
  notes?: string;
}

export type BeltLevel =
  | 'Branca'
  | 'Amarela'
  | 'Verde'
  | 'Azul'
  | 'Vermelha'
  | 'Preta';

export const beltLevels: BeltLevel[] = [
  'Branca',
  'Amarela',
  'Verde',
  'Azul',
  'Vermelha',
  'Preta',
];
