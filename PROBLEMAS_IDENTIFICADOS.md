# Problemas Identificados e Soluções

## 1. Face ID - Problemas Encontrados

### Problema 1: Função `simulateLockerAccess` não definida
- **Localização**: `face-id.js` linha 149
- **Descrição**: A função `simulateLockerAccess('faceid')` é chamada mas não está definida no arquivo
- **Impacto**: O reconhecimento facial não consegue processar o acesso ao armário

### Problema 2: Variável `currentUser` não acessível
- **Localização**: `face-id.js` linha 144
- **Descrição**: A variável `currentUser` é usada mas pode não estar disponível no escopo
- **Impacto**: Não consegue exibir o nome do usuário após reconhecimento

### Problema 3: Variável `selectedLockerId` não definida
- **Localização**: `face-id.js` (implícito)
- **Descrição**: O sistema precisa saber qual armário foi selecionado
- **Impacto**: Não há contexto de qual armário está sendo acessado

## 2. QR Code - Problemas Encontrados

### Problema 1: Função `simulateLockerAccess` não definida
- **Localização**: `qr-code.js` linhas 186 e 307
- **Descrição**: A função `simulateLockerAccess('qrcode')` é chamada mas não está definida
- **Impacto**: O QR Code não consegue processar o acesso ao armário

### Problema 2: Variável `selectedLockerId` não definida
- **Localização**: `qr-code.js` linha 71
- **Descrição**: A variável não está definida no escopo do arquivo
- **Impacto**: Não consegue gerar QR Code para o armário correto

### Problema 3: Variável `lockers` não acessível
- **Localização**: `qr-code.js` linha 75
- **Descrição**: Array de armários não está disponível no escopo
- **Impacto**: Não consegue buscar informações do armário

### Problema 4: Função `showToast` não definida
- **Localização**: `qr-code.js` (múltiplas linhas)
- **Descrição**: Função de notificação não está disponível
- **Impacto**: Usuário não recebe feedback visual das ações

## 3. Soluções Propostas

### Solução 1: Criar arquivo de integração
- Criar `locker-integration.js` com funções compartilhadas
- Definir `simulateLockerAccess` globalmente
- Garantir acesso às variáveis globais necessárias

### Solução 2: Corrigir ordem de carregamento dos scripts
- Garantir que `main.js` carregue antes dos módulos específicos
- Exportar variáveis globais corretamente

### Solução 3: Adicionar validações
- Verificar se variáveis existem antes de usar
- Adicionar mensagens de erro apropriadas
- Melhorar tratamento de exceções

## 4. Banco de Dados SQL Server

### Estrutura necessária:
1. **Tabela de Usuários** (usuarios)
2. **Tabela de Armários** (armarios)
3. **Tabela de Histórico** (historico_acessos)
4. **Tabela de Avisos** (avisos)
5. **Tabela de Reservas** (reservas)
6. **Tabela de Vagas** (vagas)

### Implementação:
- Criar API backend em Python (Flask)
- Usar `pyodbc` para conexão com SQL Server
- Migrar dados do localStorage para o banco
- Manter compatibilidade com frontend existente
