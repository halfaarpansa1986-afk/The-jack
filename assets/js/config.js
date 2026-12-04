/*
  SETUP SUPABASE:
  1. Buat project di https://supabase.com/
  2. Buka Project Settings > API.
  3. Salin Project URL dan anon/public key ke bawah.
  Jangan pernah menaruh service_role key di file frontend.
*/
window.THE_JACK_CONFIG = {
  SUPABASE_URL: "PASTE_YOUR_SUPABASE_PROJECT_URL",
  SUPABASE_ANON_KEY: "PASTE_YOUR_SUPABASE_ANON_PUBLIC_KEY",
  STORAGE_BUCKET: "article-images"
};
window.theJackSupabase = null;
window.theJackIsConfigured = function () {
  const c = window.THE_JACK_CONFIG;
  return !!(window.supabase && c && c.SUPABASE_URL.startsWith("https://") &&
    !c.SUPABASE_URL.includes("PASTE_") && c.SUPABASE_ANON_KEY &&
    !c.SUPABASE_ANON_KEY.includes("PASTE_"));
};
if (window.theJackIsConfigured()) {
  window.theJackSupabase = window.supabase.createClient(
    window.THE_JACK_CONFIG.SUPABASE_URL,
    window.THE_JACK_CONFIG.SUPABASE_ANON_KEY
  );
}
