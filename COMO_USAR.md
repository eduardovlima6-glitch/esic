# 🚀 Como Usar o Sistema ESIC - Guia Prático

## 📋 **Início Rápido (5 minutos)**

### **Passo 1: Baixar e Extrair**
```bash
# 1. Baixe o arquivo: armario_inteligente_corrigido_v2.zip
# 2. Extraia em uma pasta de sua escolha
unzip armario_inteligente_corrigido_v2.zip
cd armario_corrigido
```

### **Passo 2: Iniciar o Sistema**
```bash
# Método mais simples - apenas frontend
python3 -m http.server 8080

# OU (se tiver Node.js)
npx serve . -p 8080
```

### **Passo 3: Acessar no Navegador**
```
http://localhost:8080
```

**🎉 Pronto! O sistema já está funcionando!**

---

## 🔐 **Como Fazer Login**

### **Contas de Teste Disponíveis:**

| Tipo | Email | Senha | Permissões |
|------|-------|-------|------------|
| **Morador** | eduardo@demo.com | 123456 | Acesso básico |
| **Síndico** | lelet@demo.com | 123456 | Acesso total |
| **Admin** | samlewis@demo.com | 123456 | Acesso completo |

### **Login Rápido:**
1. **Abra** http://localhost:8080
2. **Clique** nos botões de teste (Morador/Síndico/Admin)
3. **OU digite** email e senha manualmente
4. **Clique** em "Entrar"

---

## 🏠 **Como Usar o Dashboard**

Após fazer login, você verá o dashboard principal:

### **Menu Principal:**
- 🏠 **Dashboard** - Tela inicial
- 🔒 **Armário Inteligente** - Face ID e QR Code
- 📢 **Avisos** - Comunicados (apenas síndicos)
- 📅 **Reservas** - Reservar áreas comuns
- 🚗 **Vagas** - Gerenciar vagas de garagem

---

## 🔒 **Como Usar o Armário Inteligente**

### **1. Acessar o Sistema de Armários**
1. **Clique** em "Armário Inteligente" no dashboard
2. **Escolha** um armário disponível (verde)
3. **Clique** em "Acessar"

### **2. Escolher Método de Acesso**
Aparecerá um modal com duas opções:
- 🔵 **Face ID** - Reconhecimento facial
- 🟣 **QR Code** - Código QR

---

## 👤 **Como Usar o Face ID**

### **Primeira Vez (Cadastrar Face):**
1. **Clique** em "Face ID"
2. **Permita** acesso à câmera quando solicitado
3. **Clique** no botão verde "Cadastrar Face"
4. **Posicione** seu rosto na câmera
5. **Aguarde** a confirmação "Face cadastrada com sucesso!"

### **Usar Face ID (Após Cadastro):**
1. **Clique** em "Face ID"
2. **Clique** em "Iniciar Reconhecimento"
3. **Posicione** seu rosto na câmera
4. **Aguarde** o reconhecimento automático
5. **Armário abrirá** se reconhecido com sucesso

### **Dicas do Face ID:**
- ✅ **Boa iluminação** - Use em ambiente bem iluminado
- ✅ **Rosto centralizado** - Mantenha o rosto no centro da tela
- ✅ **Olhe diretamente** - Olhe para a câmera
- ❌ **Evite óculos escuros** - Podem interferir no reconhecimento

---

## 📱 **Como Usar o QR Code**

### **Aba "Gerar QR Code":**
1. **Clique** em "QR Code"
2. **Aguarde** a geração automática do código
3. **Use** o código gerado de duas formas:
   - **Clique** em "Abrir Armário" (uso direto)
   - **Escaneie** com outro dispositivo

### **Aba "Escanear QR Code":**
1. **Clique** na aba "Escanear QR Code"
2. **Permita** acesso à câmera
3. **Clique** em "Iniciar Scanner"
4. **Posicione** o QR Code na câmera
5. **Aguarde** a leitura automática

### **Dicas do QR Code:**
- ⏰ **Códigos expiram** em 5 minutos
- 📱 **Use câmera traseira** para melhor leitura
- 🔍 **Centralize** o código na tela
- 💡 **Boa iluminação** ajuda na leitura

---

## 🎮 **Funcionalidades por Tipo de Usuário**

### **👤 Morador:**
- ✅ Acessar próprios armários ocupados
- ✅ Ocupar armários livres
- ✅ Fazer reservas de áreas comuns
- ✅ Gerenciar próprias vagas
- ❌ Não pode acessar armários de outros

### **👔 Síndico:**
- ✅ **Tudo do morador** +
- ✅ Acessar **qualquer armário**
- ✅ Criar e gerenciar **avisos**
- ✅ Ver **histórico completo**
- ✅ Acesso administrativo

### **👑 Admin:**
- ✅ **Acesso total** a todas as funcionalidades
- ✅ **Controle completo** do sistema

---

## 📊 **Como Ver o Histórico**

1. **Acesse** "Armário Inteligente"
2. **Role** para baixo até "Histórico de Uso"
3. **Veja** todas as ações realizadas:
   - Quem acessou
   - Quando acessou
   - Qual método usou (Face ID/QR Code)

---

## 📢 **Como Criar Avisos (Síndicos)**

1. **Faça login** como síndico (lelet@demo.com)
2. **Clique** em "Avisos"
3. **Clique** em "Criar Novo Aviso"
4. **Preencha** título e conteúdo
5. **Escolha** prioridade e categoria
6. **Clique** em "Publicar Aviso"

---

## 📅 **Como Fazer Reservas**

1. **Clique** em "Reservas"
2. **Preencha** o formulário:
   - Área (Salão de Festas, Churrasqueira, etc.)
   - Data da reserva
   - Período (Manhã, Tarde, Noite)
   - Observações (opcional)
3. **Clique** em "Criar Reserva"

---

## 🚗 **Como Gerenciar Vagas**

1. **Clique** em "Vagas"
2. **Digite** o número da vaga
3. **Escolha** o status:
   - Livre
   - Ocupada
   - Manutenção
   - Reservada
4. **Clique** em "Atualizar Vaga"

---

## 🛠️ **Solução de Problemas Comuns**

### **❌ "Câmera não funciona"**
**Soluções:**
1. **Permita** acesso à câmera no navegador
2. **Use HTTPS** se possível: https://localhost:8080
3. **Feche** outros programas que usam câmera
4. **Recarregue** a página (F5)

### **❌ "Face ID não reconhece"**
**Soluções:**
1. **Cadastre** sua face primeiro (botão verde)
2. **Melhore** a iluminação
3. **Centralize** o rosto na tela
4. **Tente** várias vezes (sistema aprende)

### **❌ "QR Code não lê"**
**Soluções:**
1. **Centralize** o código na câmera
2. **Melhore** a iluminação
3. **Aproxime/afaste** a câmera
4. **Verifique** se o código não expirou

### **❌ "Página não carrega"**
**Soluções:**
1. **Verifique** se o servidor está rodando
2. **Confirme** a URL: http://localhost:8080
3. **Tente** outro navegador
4. **Desative** antivírus temporariamente

---

## 🎯 **Fluxo Completo de Uso**

### **Cenário: Acessar Armário com Face ID**

1. **Abrir** http://localhost:8080
2. **Login** com eduardo@demo.com / 123456
3. **Clicar** "Armário Inteligente"
4. **Escolher** armário livre (ex: Armário 01)
5. **Clicar** "Acessar"
6. **Escolher** "Face ID"
7. **Primeira vez:** Clicar "Cadastrar Face"
8. **Posicionar** rosto e aguardar cadastro
9. **Clicar** "Iniciar Reconhecimento"
10. **Aguardar** reconhecimento automático
11. **Armário abre** com sucesso! 🎉

### **Cenário: Gerar e Usar QR Code**

1. **Seguir** passos 1-6 acima
2. **Escolher** "QR Code"
3. **Aguardar** geração automática
4. **Clicar** "Abrir Armário"
5. **Armário abre** com sucesso! 🎉

---

## 📱 **Compatibilidade**

### **Navegadores Suportados:**
- ✅ **Chrome** (recomendado)
- ✅ **Firefox**
- ✅ **Edge**
- ✅ **Safari** (macOS/iOS)

### **Dispositivos:**
- 💻 **Desktop** - Experiência completa
- 📱 **Mobile** - Interface adaptada
- 📟 **Tablet** - Layout otimizado

---

## 🆘 **Precisa de Ajuda?**

### **Problemas Técnicos:**
1. **Verifique** os logs do navegador (F12 → Console)
2. **Teste** em modo anônimo/privado
3. **Limpe** cache do navegador
4. **Reinicie** o servidor

### **Funcionalidades:**
- **Face ID** funciona melhor com boa iluminação
- **QR Code** expira em 5 minutos
- **Histórico** mostra todas as ações
- **Permissões** variam por tipo de usuário

---

## 🎉 **Pronto para Usar!**

O sistema está **100% funcional** e pronto para uso. Comece com o **Início Rápido** e explore as funcionalidades gradualmente.

**Dica:** Use as **contas de teste** para experimentar diferentes níveis de acesso!
