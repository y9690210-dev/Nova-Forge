# Nova Studio MCP — plano de integração na nuvem

## Objetivo
Criar um servidor MCP próprio do Nova Studio, independente do endpoint e da identidade do Rustudio. O ChatGPT deverá conectar-se ao endpoint oficial do Nova Studio e operar somente a instância do aplicativo que o usuário pareou.

## Arquitetura proposta

1. **Servidor MCP hospedado (HTTPS)**
   - Expõe o endpoint MCP remoto.
   - Implementa descoberta de ferramentas e chamadas MCP.
   - Autentica cada sessão pareada.
   - Não recebe nem armazena senhas do usuário.

2. **Ponte no aplicativo Nova Studio**
   - O app inicia uma conexão de saída autenticada com o servidor.
   - Mantém uma sessão identificada e mostra seu estado: desconectado, aguardando pareamento ou conectado.
   - Recebe comandos autorizados e os executa por meio da API interna do editor.
   - Devolve resultados e erros ao servidor.

3. **Pareamento e segurança**
   - Pareamento por código temporário de uso único.
   - Token de sessão revogável e armazenado com segurança no Android.
   - Limites de tempo e proteção contra repetição de comandos.
   - Confirmação no app para operações destrutivas ou de alto impacto.
   - Nunca expor uma instância do editor sem autenticação.

## Ferramentas MCP iniciais

- `nova_status`: verificar se o app está conectado e obter informações básicas do projeto ativo.
- `nova_get_scene`: listar objetos e hierarquia da cena.
- `nova_create_part`: criar uma peça com parâmetros validados.
- `nova_update_object`: alterar propriedades permitidas de um objeto.
- `nova_create_script`: criar um script no local escolhido.
- `nova_read_script`: ler o conteúdo de um script.
- `nova_update_script`: atualizar o conteúdo de um script com confirmação.
- `nova_play_test`: iniciar teste, sempre com confirmação no app.

## Etapas de implementação

- [ ] Inspecionar o código-fonte real do Nova Studio e localizar a API interna do editor.
- [ ] Escolher o runtime e a hospedagem do servidor MCP.
- [ ] Implementar o servidor MCP remoto e autenticação.
- [ ] Implementar no app Android a ponte de conexão e o pareamento.
- [ ] Ligar as ferramentas MCP à API real do editor.
- [ ] Testar desconexão, reconexão, permissões e comandos inválidos.
- [ ] Publicar o endpoint HTTPS e configurar o conector MCP no ChatGPT.
- [ ] Gerar um APK de teste e validar ponta a ponta.

## Dependências e limites conhecidos

- O servidor na nuvem sozinho não consegue controlar o editor no telefone. A ponte dentro do Nova Studio é obrigatória.
- O endpoint público só poderá ser publicado depois que houver um serviço de hospedagem configurado.
- O código-fonte completo precisa ser inspecionado antes de implementar chamadas específicas do editor. Não presumir que as APIs do Rustudio sejam compatíveis.
- Segredos de hospedagem devem ser configurados como variáveis/segredos no provedor; nunca devem ser colocados no repositório.

## Critério de conclusão

O ChatGPT conecta-se a um endpoint MCP com identidade Nova Studio, o usuário pareia o app por código temporário e uma chamada de teste consegue consultar o estado do projeto ativo sem usar o servidor MCP do Rustudio.
