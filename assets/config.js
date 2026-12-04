// Conexión con Supabase (la usan la web y el panel /admin).
// Copiá estos dos datos de Supabase → Project Settings → API (o "Connect").
// La "anon public key" es pública por diseño: los permisos los controla la base de datos.
// Si quedan vacíos, la web usa los datos escritos en index.html y el panel abre en modo demostración.
window.ESSENZA_SUPABASE = {
  url: '',      // ej: 'https://abcdefghijk.supabase.co'
  anonKey: ''   // ej: 'eyJhbGciOiJIUzI1NiIsInR5cCI6...'
};
