export type UserRole =
| 'FREELANCER'
| 'ORGANIZER'
| 'ADMIN';

export interface AuthUser {
  id: string;  //Supabase Auth ID i.e User ID
  name: string;
  email: string;
  role: UserRole;
}