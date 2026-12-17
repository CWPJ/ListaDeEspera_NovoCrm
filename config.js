// Dados do projeto no Supabase (Project Settings → API).
// A chave "publishable" (ou "anon") pode ficar no site: ela só consegue
// INSERIR na tabela lista_espera, por causa das regras em supabase/tabela.sql.
// NUNCA coloque aqui a chave "secret" / "service_role".
window.LISTA_CONFIG = {
  supabaseUrl: 'https://xuxhzcdxoqigqrmkqgxy.supabase.co',  // ex.: https://abcdefgh.supabase.co
  supabaseKey: 'sb_publishable_5_G4KzEgn_Ya8hPvbL0e7Q_LzD3oBXD'   // ex.: sb_publishable_... ou eyJ...
};
