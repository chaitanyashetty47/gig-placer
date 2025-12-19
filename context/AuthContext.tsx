import { createContext, useEffect, useState, useContext } from "react";
import type { AuthUser } from "@/types/auth";
import type { Session, User } from "@supabase/supabase-js";

import { createClient } from "@/utils/supabase/client";


interface AuthContextType {
  user: AuthUser | null;
  isLoading: boolean;
  session: Session | null;
  // isOrganizer: boolean;
  // isAdmin: boolean;
  // isFreelancer: boolean;
  // signOut: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);


export const AuthProvider = ({ children }: { children: React.ReactNode }) => {
  const [user, setUser] = useState<AuthUser | null>(null);
  const [supabaseUser, setSupabaseUser] = useState<User | null>(null);
  const [session, setSession] = useState<Session | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<Error | null>(null);

  const [isPasswordRecovery, setIsPasswordRecovery] = useState(false);

  const supabase = createClient();


  useEffect(() => {

    const fetchSession = async () => {
      const { data: { session } } = await supabase.auth.getSession();
      if (session) {
        setSession(session);
        setSupabaseUser(session.user);
        setIsLoading(false);
      }
    }
    fetchSession();

    const { data: { subscription } } = supabase.auth.onAuthStateChange(
      async (event, currentSession) => {
        // console.log('AuthContext - Auth state change:', event);
        
        setSession(currentSession);
        setSupabaseUser(currentSession?.user ?? null);
        setIsLoading(false);
        
        // Handle password recovery events
        if (event === 'PASSWORD_RECOVERY') {
          setIsPasswordRecovery(true);
        } else if (event === 'SIGNED_OUT') {
          setIsPasswordRecovery(false);
        }
      }
    );

    return () => subscription.unsubscribe();
  }, [supabaseUser, session, supabase]);

  return (
    <AuthContext.Provider value={{ user, session, isLoading }}>
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => {
  const context = useContext(AuthContext);
  if (context === undefined) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
};
