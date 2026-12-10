export interface Theme {
  background: string;
  surface: string;
  text: string;
  muted: string;
  accent: string;
  border: string;
}

export const lightTheme: Theme = {
  background: '#ffffff',
  surface: '#f1f5f9',
  text: '#0f172a',
  muted: '#64748b',
  accent: '#4f46e5',
  border: '#e2e8f0',
};

export const darkTheme: Theme = {
  background: '#0f172a',
  surface: '#1e293b',
  text: '#f1f5f9',
  muted: '#94a3b8',
  accent: '#818cf8',
  border: '#334155',
};
