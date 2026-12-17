// Connection to your Supabase project. Both values are in Supabase → Project Settings → API.
// Leave them empty and the app saves songs on this device only.
// The anon (public) key is meant to be in app code: Row Level Security in supabase/schema.sql
// makes sure each signed-in user only reaches their own songs.
// Never put the service_role key here.
window.RB_CONFIG = {
  supabaseUrl: "https://dbrutlhzjeptvbmddskq.supabase.co",
  supabaseAnonKey: "sb_publishable_bTsbCb0kErYRdy_sR94O7A_ir8pJTTG",
};
