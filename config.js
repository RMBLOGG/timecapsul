// ============================================
// KONFIGURASI SUPABASE — kotak-masa-depan
// Edit file ini saja jika credentials berubah
// ============================================

const SUPABASE_URL = "https://mafnnqttvkdgqqxczqyt.supabase.co";
const SUPABASE_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1hZm5ucXR0dmtkZ3FxeGN6cXl0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NzQyMDEsImV4cCI6MjA4NzQ1MDIwMX0.YRh1oWVKnn4tyQNRbcPhlSyvr7V_1LseWN7VjcImb-Y";

const sb = window.supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
