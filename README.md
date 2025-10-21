# ESIC - Sistema de Armário Inteligente v3.0.0

## Visão Geral

O ESIC é um sistema completo de gestão condominial com foco especial no **Sistema de Armário Inteligente**. Esta versão 3.0.0 apresenta melhorias significativas na funcionalidade, design e controle de acesso dos armários.

## ✨ Principais Melhorias Implementadas

### 🔧 Correções e Melhorias Gerais
- **Código consolidado**: Eliminação de arquivos duplicados e organização da estrutura
- **10 armários funcionais**: Expansão de 3 para 10 armários com status dinâmico
- **Interface moderna**: Design completamente reformulado com animações suaves
- **Sistema responsivo**: Funciona perfeitamente em desktop, tablet e mobile

### 🎯 Sistema de Escolha de Acesso
- **Modal de seleção**: Interface elegante para escolher entre Face ID ou QR Code
- **Duas opções funcionais**: Ambos os métodos implementados e testados
- **Feedback visual**: Indicadores claros do método selecionado

### 👤 Face ID Melhorado
- **Design moderno**: Interface limpa e profissional
- **Simulação realista**: Processo de reconhecimento com etapas visuais
- **Feedback em tempo real**: Status atualizado durante o processo
- **Controle de câmera**: Ligar/desligar câmera conforme necessário

### 📱 QR Code Funcional
- **Geração dinâmica**: Códigos únicos com assinatura digital
- **Sistema de expiração**: Códigos válidos por 5 minutos
- **Scanner integrado**: Leitura de QR codes via câmera
- **Validação completa**: Verificação de autenticidade e expiração

### 🔐 Controle de Acesso Exclusivo
- **Acesso por morador**: Cada morador só acessa seus próprios armários ocupados
- **Bloqueio automático**: Armários ocupados ficam inacessíveis para outros moradores
- **Acesso total do síndico**: Síndicos e admins podem acessar qualquer armário
- **Indicadores visuais**: Ícones especiais para diferentes tipos de acesso

## 🏗️ Estrutura do Projeto

```
armario_inteligente_melhorado/
├── index.html                 # Arquivo principal consolidado
├── css/
│   ├── style.css             # Estilos principais do sistema
│   └── locker-system.css     # Estilos específicos dos armários
├── js/
│   ├── main.js               # JavaScript principal
│   ├── locker-system.js      # Sistema de armários
│   ├── face-id.js           # Funcionalidades do Face ID
│   └── qr-code.js           # Funcionalidades do QR Code
├── images/
│   └── condominio-fundo.jpg  # Imagem de fundo
└── README.md                 # Esta documentação
```

## 👥 Sistema de Usuários

### Contas de Teste Disponíveis

| Tipo | Email | Senha | Permissões |
|------|-------|-------|------------|
| **Morador** | eduardo@demo.com | 123456 | Acesso aos próprios armários |
| **Síndico** | lelet@demo.com | 123456 | Acesso total aos armários |
| **Admin** | samlewis@demo.com | 123456 | Acesso total + funcionalidades admin |

## 🔒 Sistema de Armários

### Status dos Armários
- **Livre**: Disponível para ocupação
- **Ocupado**: Em uso por um morador específico
- **Manutenção**: Acessível apenas por síndicos/admins
- **Reservado**: Reservado pelo sistema

### Configuração Inicial dos 10 Armários
1. **Armário 01**: Livre
2. **Armário 02**: Ocupado (Eduardo Vinícius)
3. **Armário 03**: Livre
4. **Armário 04**: Ocupado (Leticya Siqueira)
5. **Armário 05**: Livre
6. **Armário 06**: Livre
7. **Armário 07**: Manutenção
8. **Armário 08**: Livre
9. **Armário 09**: Reservado
10. **Armário 10**: Livre

## 🎮 Como Usar o Sistema

### 1. Login
- Acesse o sistema com uma das contas de teste
- Ou crie uma nova conta (será registrada como morador)

### 2. Acessar Armários
1. Vá para "Armário Inteligente" no dashboard
2. Clique em "Acessar" em um armário disponível
3. Escolha entre **Face ID** ou **QR Code**
4. Siga as instruções na tela

### 3. Face ID
- Permite acesso à câmera quando solicitado
- Clique em "Iniciar Reconhecimento"
- Posicione o rosto na câmera
- Aguarde o processo de reconhecimento

### 4. QR Code
- **Gerar**: Cria um código único válido por 5 minutos
- **Escanear**: Use a câmera para ler códigos QR
- Clique em "Abrir Armário" após gerar o código

## 🔐 Regras de Acesso

### Para Moradores
- ✅ Podem ocupar armários livres
- ✅ Podem acessar seus próprios armários ocupados
- ❌ Não podem acessar armários de outros moradores
- ❌ Não podem acessar armários em manutenção

### Para Síndicos e Admins
- ✅ Acesso total a todos os armários
- ✅ Podem abrir armários ocupados por outros
- ✅ Podem acessar armários em manutenção
- ✅ Indicador especial de "Acesso Admin"

## 📊 Funcionalidades Adicionais

### Histórico de Uso
- Registro completo de todas as ações
- Informações de usuário, data/hora e método usado
- Diferentes tipos de ação (ocupado, liberado, acesso admin)

### Estatísticas em Tempo Real
- Contador de armários livres, ocupados, em manutenção e reservados
- Atualização automática conforme uso

### Sistema de Notificações
- Feedback visual para todas as ações
- Mensagens de erro claras
- Confirmações de sucesso

## 🛠️ Tecnologias Utilizadas

- **HTML5**: Estrutura semântica moderna
- **CSS3**: Animações, gradientes e design responsivo
- **JavaScript ES6+**: Funcionalidades interativas
- **LocalStorage**: Persistência de dados local
- **MediaDevices API**: Acesso à câmera
- **QRCode.js**: Geração de códigos QR
- **Font Awesome**: Ícones profissionais
- **Google Fonts**: Tipografia moderna (Inter, JetBrains Mono)

## 🎨 Design e UX

### Princípios de Design
- **Hierarquia visual clara**: Elementos organizados por importância
- **Contraste adequado**: Boa legibilidade em todos os elementos
- **Consistência**: Padrões visuais mantidos em todo o sistema
- **Feedback imediato**: Resposta visual para todas as interações

### Animações e Transições
- **Micro-interações**: Hover states e efeitos sutis
- **Transições suaves**: Mudanças de estado fluidas
- **Loading states**: Indicadores de progresso durante operações
- **Animações de entrada**: Elementos aparecem de forma elegante

## 📱 Responsividade

O sistema é totalmente responsivo e funciona em:
- **Desktop**: Experiência completa com todos os recursos
- **Tablet**: Layout adaptado para telas médias
- **Mobile**: Interface otimizada para toque

### Breakpoints
- **Desktop**: > 768px
- **Tablet**: 481px - 768px
- **Mobile**: ≤ 480px

## 🔧 Instalação e Uso

### Requisitos
- Navegador moderno com suporte a ES6+
- Acesso à câmera (para Face ID e QR Code)
- Servidor web local (opcional, mas recomendado)

### Instalação
1. Extraia os arquivos em um diretório
2. Abra `index.html` em um navegador
3. Ou sirva via servidor web local

### Servidor Local (Recomendado)
```bash
# Python 3
python -m http.server 8000

# Node.js
npx serve .

# PHP
php -S localhost:8000
```

## 🧪 Testes Realizados

### Funcionalidades Testadas
- ✅ Login com diferentes tipos de usuário
- ✅ Navegação entre telas
- ✅ Sistema de armários (ocupar/liberar)
- ✅ Modal de escolha de acesso
- ✅ Face ID (simulação)
- ✅ QR Code (geração e validação)
- ✅ Controle de permissões
- ✅ Histórico de uso
- ✅ Responsividade
- ✅ Persistência de dados

### Cenários de Teste
1. **Morador acessa armário livre**: ✅ Funciona
2. **Morador tenta acessar armário ocupado**: ✅ Bloqueado
3. **Síndico acessa qualquer armário**: ✅ Funciona
4. **QR Code expira após 5 minutos**: ✅ Funciona
5. **Face ID simula reconhecimento**: ✅ Funciona
6. **Histórico registra todas as ações**: ✅ Funciona

## 🚀 Melhorias Futuras

### Funcionalidades Planejadas
- Integração com hardware real de armários
- Notificações push para moradores
- Relatórios avançados para síndicos
- API REST para integração externa
- Sistema de reserva de armários
- Backup automático de dados

### Melhorias Técnicas
- Service Workers para funcionamento offline
- Criptografia avançada para QR codes
- Reconhecimento facial real (WebRTC)
- Banco de dados externo
- Autenticação JWT
- Logs de auditoria

## 📞 Suporte

Para dúvidas ou problemas:
1. Verifique se o navegador suporte as APIs necessárias
2. Confirme que as permissões de câmera foram concedidas
3. Teste em um servidor web local se houver problemas de CORS
4. Limpe o cache do navegador se necessário

## 📄 Licença

Este projeto foi desenvolvido como demonstração técnica. Todos os direitos reservados.

---

**ESIC v3.0.0** - Sistema de Armário Inteligente  
Desenvolvido com ❤️ para demonstrar as melhores práticas em desenvolvimento web moderno.
