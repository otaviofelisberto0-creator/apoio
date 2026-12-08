# APOIO | Login integrado ao gerenciamento remoto

Abra index.html e clique em **ANALISTA**. A tela apresenta Usuário (e-mail), Senha e LOGAR. Depois da autenticação real no Supabase, o sistema verifica `profiles.role = admin` antes de mostrar o painel de gerenciamento. Usuários sem essa permissão recebem Acesso negado. O botão Sair oculta o painel e encerra a sessão em memória.

## Gestão disponível após login
- Criar pastas remotas, listar pastas, upload de arquivos, versões, fixar/desfixar, excluir logicamente, pesquisar e baixar.
- As políticas RLS do schema.sql reforçam a permissão no servidor. Esconder botões não é mecanismo de segurança.
- Configurar conexão está recolhido na tela de login. Preencha URL do projeto Supabase e chave pública anon/publishable. Não use service_role.

## Configuração
1. Crie projeto Supabase e usuários em Authentication > Users.
2. Execute schema.sql no SQL Editor.
3. Insira um perfil admin com o UUID do usuário usando o comando indicado no final do SQL.
4. Publique index.html, apoio_local.html e apoio_nuvem.html juntos na raiz do GitHub Pages.
5. Abra ANALISTA > Configurar conexão > Conectar; entre com e-mail/senha.

## Atenção
- A aba Área local (sem login) é um espaço separado, armazenado no IndexedDB e não protegido por login. Não coloque arquivos confidenciais nela. Os arquivos locais não migram automaticamente para a nuvem.
- O gerenciamento remoto exige Supabase configurado e conectado; não existe senha admin/admin em código.
- Upload padrão remoto ainda não suporta de forma robusta arquivos de ~300 MB; implemente TUS antes do uso com arquivos grandes.
- O histórico de versões é preservado no catálogo, mas restauração, visualização remota e lixeira recuperável ainda precisam ser implementadas.
- Esta versão é uma Central APOIO independente, sem alterações no index de outros dashboards.
- Verificação realizada: sintaxe JavaScript e integridade do ZIP. Não foi feito teste contra Supabase real.
