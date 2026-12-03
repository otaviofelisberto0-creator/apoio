# APOIO | Central de Arquivos

Site estático para GitHub Pages, com login demonstrativo e armazenamento local de arquivos no navegador via IndexedDB.

## Publicar no GitHub Pages
1. Crie um repositório no GitHub.
2. Envie os arquivos deste pacote para a raiz do repositório, mantendo a pasta `.github/workflows`.
3. Em **Settings > Pages > Build and deployment**, selecione **Source: GitHub Actions**.
4. Abra a aba **Actions** e acompanhe o workflow **Deploy GitHub Pages**. O endereço será exibido em **Settings > Pages** após a publicação.

## Usar
- Usuário: `admin`
- Senha: `admin`
- Faça upload de arquivos na página APOIO e baixe-os posteriormente **no mesmo navegador, dispositivo e endereço de origem**.

## Limitações e segurança
- O login é apenas demonstrativo: as credenciais estão no JavaScript público. Não é autenticação segura.
- Os arquivos são armazenados no IndexedDB do navegador, **não** no repositório GitHub nem no GitHub Pages.
- Não há sincronização entre dispositivos, navegadores ou domínios. Trocar o endereço do site pode mudar o armazenamento acessível.
- Dados podem ser removidos pelo navegador, limpeza de dados, políticas de armazenamento ou falta de espaço. Mantenha cópias dos arquivos importantes.
- O tamanho máximo depende do navegador e do espaço livre. Upload de arquivos muito grandes pode falhar.
- Não utilize para arquivos corporativos sensíveis sem uma solução de autenticação e armazenamento autorizada.
