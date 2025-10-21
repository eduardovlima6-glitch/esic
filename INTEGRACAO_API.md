# Guia de Integração Frontend com API Backend

Este documento explica como integrar o frontend existente com a API backend desenvolvida em Flask com SQL Server.

## Visão Geral

O sistema atualmente usa `localStorage` para armazenar dados localmente no navegador. Com a API backend, os dados serão armazenados no SQL Server e acessados via requisições HTTP.

## Configuração Inicial

### 1. Adicionar Configuração da API

Adicione no início do arquivo `js/main.js`:

```javascript
// Configuração da API
const API_CONFIG = {
    BASE_URL: 'http://localhost:5000/api',
    TIMEOUT: 10000
};

// Helper para fazer requisições à API
async function apiRequest(endpoint, options = {}) {
    const url = `${API_CONFIG.BASE_URL}${endpoint}`;
    const config = {
        headers: {
            'Content-Type': 'application/json',
            ...options.headers
        },
        ...options
    };
    
    try {
        const response = await fetch(url, config);
        
        if (!response.ok) {
            const error = await response.json();
            throw new Error(error.error || 'Erro na requisição');
        }
        
        return await response.json();
    } catch (error) {
        console.error('Erro na API:', error);
        throw error;
    }
}
```

## Modificações Necessárias

### 1. Sistema de Login

**Antes (localStorage):**
```javascript
function handleLogin(e) {
    e.preventDefault();
    const email = document.getElementById('login-email').value;
    const password = document.getElementById('login-password').value;
    
    const user = usuarios.find(u => u.email === email && u.password === password);
    if (user) {
        currentUser = user;
        showDashboard();
    }
}
```

**Depois (API):**
```javascript
async function handleLogin(e) {
    e.preventDefault();
    const email = document.getElementById('login-email').value;
    const password = document.getElementById('login-password').value;
    
    try {
        const user = await apiRequest('/usuarios/login', {
            method: 'POST',
            body: JSON.stringify({ email, password })
        });
        
        currentUser = user;
        localStorage.setItem('currentUser', JSON.stringify(user));
        showDashboard();
        showToast('Login realizado com sucesso!', 'success');
    } catch (error) {
        showToast('Credenciais inválidas', 'error');
    }
}
```

### 2. Registro de Usuário

**Depois (API):**
```javascript
async function handleRegister(e) {
    e.preventDefault();
    
    const userData = {
        nome: document.getElementById('reg-nome').value,
        email: document.getElementById('reg-email').value,
        senha: document.getElementById('reg-password').value,
        apartamento: document.getElementById('reg-apartamento').value,
        telefone: document.getElementById('reg-telefone').value,
        role: 'morador'
    };
    
    try {
        await apiRequest('/usuarios', {
            method: 'POST',
            body: JSON.stringify(userData)
        });
        
        showToast('Conta criada com sucesso!', 'success');
        setTimeout(() => showLogin(), 2000);
    } catch (error) {
        showToast(error.message, 'error');
    }
}
```

### 3. Carregar Armários

**Antes (localStorage):**
```javascript
function loadLockerScreen() {
    const lockers = JSON.parse(localStorage.getItem('lockers')) || [];
    // ... renderizar armários
}
```

**Depois (API):**
```javascript
async function loadLockerScreen() {
    try {
        const lockers = await apiRequest('/armarios');
        renderLockers(lockers);
        updateLockerStats(lockers);
    } catch (error) {
        showToast('Erro ao carregar armários', 'error');
    }
}
```

### 4. Ocupar Armário

**Modificar em `locker-system.js`:**

```javascript
async function occupyLocker(lockerId, method) {
    const locker = lockers.find(l => l.id === lockerId);
    if (!locker) return false;
    
    try {
        if (locker.status === 'occupied' && locker.user_id === currentUser.id) {
            // Liberar armário
            await apiRequest(`/armarios/${lockerId}/liberar`, {
                method: 'POST',
                body: JSON.stringify({
                    user_id: currentUser.id,
                    user_name: currentUser.nome,
                    method: method
                })
            });
        } else {
            // Ocupar armário
            await apiRequest(`/armarios/${lockerId}/ocupar`, {
                method: 'POST',
                body: JSON.stringify({
                    user_id: currentUser.id,
                    user_name: currentUser.nome,
                    package: 'Encomenda',
                    method: method
                })
            });
        }
        
        // Recarregar armários
        await loadLockerScreen();
        return true;
    } catch (error) {
        console.error('Erro ao processar armário:', error);
        return false;
    }
}
```

### 5. Carregar Histórico

**Depois (API):**
```javascript
async function loadLockerHistory() {
    try {
        const history = await apiRequest('/historico?limit=50');
        renderHistory(history);
    } catch (error) {
        console.error('Erro ao carregar histórico:', error);
    }
}
```

### 6. Criar Aviso

**Depois (API):**
```javascript
async function criarAviso(e) {
    e.preventDefault();
    
    const avisoData = {
        titulo: document.getElementById('aviso-titulo').value,
        mensagem: document.getElementById('aviso-mensagem').value,
        autor: currentUser.nome,
        autor_id: currentUser.id,
        prioridade: document.getElementById('aviso-prioridade').value,
        categoria: document.getElementById('aviso-categoria').value
    };
    
    try {
        await apiRequest('/avisos', {
            method: 'POST',
            body: JSON.stringify(avisoData)
        });
        
        showToast('Aviso publicado com sucesso!', 'success');
        await loadAvisos();
        cancelarAviso();
    } catch (error) {
        showToast('Erro ao publicar aviso', 'error');
    }
}
```

### 7. Criar Reserva

**Depois (API):**
```javascript
async function criarReserva(e) {
    e.preventDefault();
    
    const reservaData = {
        area: document.getElementById('reserva-area').value,
        data_reserva: document.getElementById('reserva-data').value,
        periodo: document.getElementById('reserva-periodo').value,
        user_id: currentUser.id,
        user_name: currentUser.nome,
        apartamento: currentUser.apartamento,
        observacoes: document.getElementById('reserva-observacoes').value
    };
    
    try {
        await apiRequest('/reservas', {
            method: 'POST',
            body: JSON.stringify(reservaData)
        });
        
        showToast('Reserva criada com sucesso!', 'success');
        e.target.reset();
    } catch (error) {
        showToast('Erro ao criar reserva', 'error');
    }
}
```

### 8. Atualizar Vaga

**Depois (API):**
```javascript
async function atualizarVaga() {
    const numero = document.getElementById('vaga-numero').value;
    const status = document.getElementById('vaga-status').value;
    
    if (!numero) {
        showToast('Informe o número da vaga', 'error');
        return;
    }
    
    try {
        await apiRequest(`/vagas/${numero}`, {
            method: 'PUT',
            body: JSON.stringify({
                status: status,
                proprietario: status === 'ocupada' ? currentUser.apartamento : null
            })
        });
        
        showToast('Vaga atualizada com sucesso!', 'success');
        await loadVagas();
    } catch (error) {
        showToast('Erro ao atualizar vaga', 'error');
    }
}
```

## Inicialização do Sistema

Modifique a função de inicialização para carregar dados da API:

```javascript
document.addEventListener('DOMContentLoaded', async function() {
    console.log(`${CONFIG.APP_NAME} v${CONFIG.VERSION} inicializando...`);
    
    // Verificar se há usuário logado
    const savedUser = localStorage.getItem('currentUser');
    if (savedUser) {
        currentUser = JSON.parse(savedUser);
    }
    
    // Testar conexão com API
    try {
        const health = await apiRequest('/health');
        console.log('API Status:', health);
        
        if (health.status !== 'healthy') {
            console.warn('API está com problemas. Usando modo offline.');
        }
    } catch (error) {
        console.error('Não foi possível conectar à API:', error);
        showToast('Modo offline ativado', 'warning');
    }
    
    // Configurar event listeners
    setupEventListeners();
    
    console.log('Sistema ESIC inicializado com sucesso!');
});
```

## Tratamento de Erros

Adicione tratamento global de erros:

```javascript
// Interceptar erros de rede
window.addEventListener('unhandledrejection', function(event) {
    console.error('Erro não tratado:', event.reason);
    
    if (event.reason.message.includes('Failed to fetch')) {
        showToast('Erro de conexão com o servidor', 'error');
    }
});
```

## Modo Offline (Opcional)

Para manter funcionalidade offline, você pode implementar um sistema híbrido:

```javascript
async function saveData(key, data) {
    try {
        // Tentar salvar na API
        await apiRequest(`/${key}`, {
            method: 'POST',
            body: JSON.stringify(data)
        });
    } catch (error) {
        // Fallback para localStorage
        console.warn('Salvando offline:', key);
        localStorage.setItem(key, JSON.stringify(data));
    }
}
```

## Checklist de Integração

- [ ] Adicionar função `apiRequest` no `main.js`
- [ ] Modificar função de login para usar API
- [ ] Modificar função de registro para usar API
- [ ] Atualizar carregamento de armários
- [ ] Atualizar operações de ocupar/liberar armários
- [ ] Atualizar carregamento de histórico
- [ ] Atualizar criação de avisos
- [ ] Atualizar criação de reservas
- [ ] Atualizar gerenciamento de vagas
- [ ] Testar todas as funcionalidades
- [ ] Adicionar tratamento de erros
- [ ] Configurar URL da API para produção

## Próximos Passos

1. **Autenticação JWT**: Implementar tokens JWT para segurança
2. **Cache**: Adicionar cache local para melhorar performance
3. **WebSockets**: Implementar atualizações em tempo real
4. **Service Worker**: Adicionar suporte offline completo
5. **Testes**: Criar testes automatizados para a integração

## Notas Importantes

- Sempre valide os dados no backend, não confie apenas na validação do frontend
- Use HTTPS em produção
- Implemente rate limiting na API para prevenir abuso
- Considere adicionar logs de auditoria para operações sensíveis
- Mantenha as senhas hasheadas no banco de dados (atualmente estão em texto plano para demonstração)
