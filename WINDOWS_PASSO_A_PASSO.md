# 🪟 Windows - Guia Passo a Passo

## ⚡ **INÍCIO RÁPIDO NO WINDOWS (5 minutos)**

### **🔧 Pré-requisitos (verificar primeiro):**

1. **Verificar se Python está instalado:**
   - Pressione `Win + R`
   - Digite `cmd` e pressione Enter
   - Digite: `python --version` ou `python3 --version`
   - Se aparecer uma versão (ex: Python 3.9.0), está instalado ✅
   - Se não, vá para "Instalar Python" abaixo ⬇️

---

## 📥 **INSTALAR PYTHON (se necessário)**

### **Método 1: Download Oficial (Recomendado)**
1. **Acesse:** https://www.python.org/downloads/
2. **Clique** em "Download Python" (versão mais recente)
3. **Execute** o arquivo baixado
4. **⚠️ IMPORTANTE:** Marque "Add Python to PATH" ✅
5. **Clique** "Install Now"
6. **Aguarde** a instalação
7. **Teste:** Abra cmd e digite `python --version`

### **Método 2: Microsoft Store (Mais Fácil)**
1. **Abra** Microsoft Store
2. **Pesquise** "Python"
3. **Instale** Python 3.11 ou mais recente
4. **Teste:** Abra cmd e digite `python --version`

---

## 🚀 **EXECUTAR O PROJETO**

### **Passo 1: Baixar e Extrair**

1. **Baixe** o arquivo `armario_inteligente_corrigido_v2.zip`
2. **Clique com botão direito** no arquivo ZIP
3. **Selecione** "Extrair tudo..." ou "Extract All..."
4. **Escolha** uma pasta (ex: Desktop, Documentos)
5. **Clique** "Extrair"

### **Passo 2: Abrir Prompt de Comando na Pasta**

**Método A - Mais Fácil:**
1. **Abra** a pasta extraída `armario_corrigido`
2. **Clique** na barra de endereço (onde mostra o caminho)
3. **Digite** `cmd` e pressione Enter
4. **Pronto!** O prompt abrirá na pasta correta

**Método B - Tradicional:**
1. **Pressione** `Win + R`
2. **Digite** `cmd` e pressione Enter
3. **Navegue** até a pasta:
   ```cmd
   cd Desktop\armario_corrigido
   # OU
   cd "C:\Users\SeuNome\Desktop\armario_corrigido"
   ```

### **Passo 3: Iniciar o Servidor**

**No prompt de comando, digite:**
```cmd
python -m http.server 8080
```

**OU se não funcionar:**
```cmd
python3 -m http.server 8080
```

**OU se tiver Node.js:**
```cmd
npx serve . -p 8080
```

### **Passo 4: Abrir no Navegador**

1. **Abra** seu navegador (Chrome, Edge, Firefox)
2. **Digite** na barra de endereço:
   ```
   http://localhost:8080
   ```
3. **Pressione** Enter

---

## 🎯 **EXEMPLO COMPLETO COM SCREENSHOTS**

### **1. Extrair o Arquivo:**
```
📁 Downloads
  └── armario_inteligente_corrigido_v2.zip
      👆 Clique direito → "Extrair tudo"
      
📁 Desktop (após extrair)
  └── armario_corrigido
      ├── index.html
      ├── js/
      ├── css/
      └── models/
```

### **2. Abrir CMD na Pasta:**
```
📁 armario_corrigido
  👆 Clique na barra de endereço
  ✏️ Digite: cmd
  ⏎ Pressione Enter
  
💻 Prompt abre:
C:\Users\SeuNome\Desktop\armario_corrigido>
```

### **3. Executar Comando:**
```cmd
C:\Users\SeuNome\Desktop\armario_corrigido> python -m http.server 8080

Serving HTTP on :: port 8080 (http://[::]:8080/) ...
```

### **4. Resultado no Navegador:**
```
🌐 http://localhost:8080
  └── Tela de Login do ESIC
      ├── 🔵 Morador
      ├── 🟡 Síndico  
      └── 🔴 Admin
```

---

## 🔐 **COMO USAR APÓS ABRIR**

### **Login Rápido:**
1. **Clique** em um dos botões coloridos:
   - 🔵 **Morador** (eduardo@demo.com)
   - 🟡 **Síndico** (lelet@demo.com)
   - 🔴 **Admin** (samlewis@demo.com)

### **Testar Face ID:**
1. **Dashboard** → **"Armário Inteligente"**
2. **Escolher** armário verde → **"Acessar"**
3. **"Face ID"** → **"Cadastrar Face"** (primeira vez)
4. **Permitir** câmera quando solicitado
5. **"Iniciar Reconhecimento"**

### **Testar QR Code:**
1. **Dashboard** → **"Armário Inteligente"**
2. **Escolher** armário verde → **"Acessar"**
3. **"QR Code"** → **"Abrir Armário"**

---

## 🛠️ **SOLUÇÃO DE PROBLEMAS WINDOWS**

### **❌ "python não é reconhecido"**
**Soluções:**
1. **Reinstalar Python** marcando "Add to PATH"
2. **Usar** `py` em vez de `python`:
   ```cmd
   py -m http.server 8080
   ```
3. **Verificar** se Python está no PATH:
   - Win + R → `sysdm.cpl` → Avançado → Variáveis de Ambiente

### **❌ "Porta 8080 em uso"**
**Soluções:**
1. **Usar** outra porta:
   ```cmd
   python -m http.server 8081
   ```
2. **Acessar:** http://localhost:8081

### **❌ "Câmera não funciona"**
**Soluções:**
1. **Configurações** → Privacidade → Câmera
2. **Permitir** acesso à câmera para navegadores
3. **Fechar** Skype, Teams, etc.

### **❌ "Página não carrega"**
**Soluções:**
1. **Verificar** se comando está rodando
2. **Tentar** http://127.0.0.1:8080
3. **Desativar** antivírus temporariamente
4. **Usar** modo anônimo do navegador

---

## 📱 **ALTERNATIVAS PARA INICIAR**

### **Método 1: Arquivo .bat (Mais Fácil)**
1. **Crie** um arquivo `iniciar.bat` na pasta do projeto
2. **Conteúdo:**
   ```bat
   @echo off
   echo Iniciando servidor...
   python -m http.server 8080
   pause
   ```
3. **Duplo clique** no arquivo para executar

### **Método 2: PowerShell**
1. **Shift + Clique direito** na pasta
2. **"Abrir janela do PowerShell aqui"**
3. **Digite:**
   ```powershell
   python -m http.server 8080
   ```

### **Método 3: Visual Studio Code**
1. **Instalar** VS Code
2. **Abrir** pasta do projeto
3. **Terminal** → Novo Terminal
4. **Digite:** `python -m http.server 8080`

---

## 🎉 **CHECKLIST FINAL**

- [ ] ✅ Python instalado e funcionando
- [ ] ✅ Arquivo ZIP extraído
- [ ] ✅ Prompt aberto na pasta correta
- [ ] ✅ Servidor rodando (python -m http.server 8080)
- [ ] ✅ Navegador aberto em http://localhost:8080
- [ ] ✅ Login realizado com sucesso
- [ ] ✅ Face ID testado (cadastro + reconhecimento)
- [ ] ✅ QR Code testado (geração + uso)

---

## 🆘 **PRECISA DE AJUDA?**

### **Comandos Úteis:**
```cmd
# Verific
