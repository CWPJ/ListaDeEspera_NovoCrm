# Lista de espera · Novo CRM imobiliário

Página de lista de interesse do novo CRM. É um HTML só, sem build.
As respostas vão para a tabela `lista_espera` no Supabase.

## Arquivos

| Arquivo | O que é |
|---|---|
| `index.html` | A página e o formulário em 3 etapas |
| `config.js` | Endereço e chave pública do Supabase |
| `favicon.svg` | Ícone da aba |
| `supabase/tabela.sql` | Cria a tabela e as regras de segurança |

## Colocar no ar

1. **Supabase:** SQL Editor → cole `supabase/tabela.sql` → Run.
2. **config.js:** preencha `supabaseUrl` e `supabaseKey` (Project Settings → API, chave *publishable* ou *anon*). Nunca a *secret* / *service_role*.
3. **GitHub:** suba os arquivos neste repositório.
4. **Vercel:** Add New → Project → importe `ListaDeEspera_NovoCrm` → Framework: *Other* → Deploy. A cada push na `main`, o site atualiza sozinho.

## Testar no computador

```bash
python -m http.server 4790
# abra http://localhost:4790/
```

## Ver as respostas

Supabase → Table Editor → `lista_espera`. Para baixar, use *Export to CSV*.

## Segurança

- A chave do `config.js` só consegue **inserir**. Ler, mudar ou apagar só pelo painel do Supabase.
- Um cadastro por e-mail.
- Campo escondido contra robôs: quem o preenche não é gravado.
