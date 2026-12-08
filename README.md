# Central APOIO remota (kit de implantação)

1. Crie um projeto Supabase. Em Authentication > Users, crie usuários com e-mail/senha.
2. Execute `schema.sql` no SQL Editor do projeto. Em seguida execute o INSERT indicado ao final do SQL com o UUID real do usuário Analista.
3. Publique `index.html` no GitHub Pages (ou hospede estaticamente). Abra a página, informe a Project URL e a chave pública anon/publishable e entre com o usuário criado.
4. Selecione uma pasta (crie uma, se necessário), selecione arquivos e clique Upload. Um upload de mesmo nome na mesma pasta cria uma nova versão.
5. Leitores podem consultar e baixar; Analistas podem criar pastas, carregar, fixar e enviar arquivos à lixeira lógica.

## Limites e cuidados
- Este kit é independente: não substitui nem altera o index oficial que não foi disponibilizado.
- Não há credenciais pré-configuradas. A chave pública é segura para o frontend apenas com RLS corretamente configurado. Nunca use service_role.
- O upload usa a API de upload padrão do Supabase Storage, apropriada para arquivos pequenos. Para arquivos grandes (por exemplo 300 MB), implemente upload resumível TUS antes de usar em produção.
- O histórico preserva versões no catálogo; não há interface específica de restauração nesta versão.
- A lixeira é lógica; arquivos não são apagados fisicamente do Storage por esta interface.
- A listagem está limitada aos 1000 registros mais recentes; para acervos maiores, implemente paginação no servidor.
- Não existe visualização embutida nesta versão; o botão Baixar permite abrir no aplicativo do dispositivo.
- A sessão é mantida somente em memória: ao recarregar, faça login novamente.
- A chave pública e URL são informadas em cada acesso, sem armazenamento local.
- Teste as permissões com uma conta Analista e uma conta Leitor antes de publicar para usuários.
- Caso o upload termine mas o cadastro falhe, poderá existir objeto órfão no Storage; reconcilie pelo console administrativo.
- Este pacote não foi testado contra um projeto Supabase real.
