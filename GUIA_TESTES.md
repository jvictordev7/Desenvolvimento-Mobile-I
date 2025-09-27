# 🧪 GUIA COMPLETO DE TESTES

## Como testar no Windows PowerShell

### Método 1: Com Dart instalado
```powershell
# Sintaxe geral:
Get-Content "arquivo_entrada.txt" | dart run exercicio.dart

# Ou usando redirecionamento:
dart run exercicio.dart < arquivo_entrada.txt
```

### Método 2: Sem Dart (usando editor online)
1. Copie o código do exercício
2. Cole em: https://dartpad.dev/
3. Cole a entrada no console
4. Execute e compare a saída

---

## 📋 TESTES INDIVIDUAIS

### **Exercício 1 - Fábrica de Chocolate**
```powershell
Get-Content "teste_ex01.txt" | dart run ex01_fabrica_de_chocolate.dart
```
**Entrada:** `teste_ex01.txt`
```
1 2 3
2 2 2
5 4 3
0 0 0
```
**Saída esperada:**
```
1
2
4
```

---

### **Exercício 2 - Emplacando Tuk-tuks**
```powershell
Get-Content "teste_ex02.txt" | dart run ex02_emplacando_tuktuks.dart
```
**Entrada:** `teste_ex02.txt`
```
2
3 2
0 0
```
**Saída esperada:**
```
1757600
0
```

---

### **Exercício 3 - Rede do DINF**
```powershell
Get-Content "teste_ex03.txt" | dart run ex03_rede_dinf.dart
```
**Entrada:** `teste_ex03.txt`
```
3
0 0 1
1 1 2
2 0 3
```
**Saída esperada:** (distância mínima entre pontos)
```
3.41
```

---

### **Exercício 4 - Tubos de Ensaio**
```powershell
Get-Content "teste_ex04.txt" | dart run ex04_tubos_ensaio.dart
```
**Entrada:** `teste_ex04.txt`
```
3
100.0
200.0
150.0
```
**Saída esperada:**
```
100.00
```

---

### **Exercício 5 - A Saída**
```powershell
Get-Content "teste_ex05.txt" | dart run ex05_a_saida.dart
```
**Entrada:** `teste_ex05.txt`
```
3
Qual é seu nome?
Onde você mora?
Quantos anos você tem?
```
**Saída esperada:**
```
gzuz
gzuz
gzuz
```

---

### **Exercício 6 - Sobrenome Não é Fácil**
```powershell
Get-Content "teste_ex06.txt" | dart run ex06_sobrenome_dificil.dart
```
**Entrada:** `teste_ex06.txt`
```
3
Silva
Fernandez
Schwarz
```
**Saída esperada:**
```
Silva facil
Fernandez facil
Schwarz nao eh facil
```

---

### **Exercício 7 - DDD**
```powershell
Get-Content "teste_ex07.txt" | dart run ex07_ddd.dart
```
**Entrada:** `teste_ex07.txt`
```
11
```
**Saída esperada:**
```
Sao Paulo
```

**Teste com DDD inválido:**
```powershell
echo "99" | dart run ex07_ddd.dart
```
**Saída esperada:**
```
DDD nao cadastrado
```

---

### **Exercício 8 - Fórmula de Bhaskara**
```powershell
Get-Content "teste_ex08.txt" | dart run ex08_bhaskara.dart
```
**Entrada:** `teste_ex08.txt`
```
1.0 -3.0 2.0
```
**Saída esperada:**
```
R1 = 2.00000
R2 = 1.00000
```

**Teste impossível:**
```powershell
echo "0 1 1" | dart run ex08_bhaskara.dart
```
**Saída esperada:**
```
Impossivel calcular
```

---

### **Exercício 9 - Área do Círculo**
```powershell
Get-Content "teste_ex09.txt" | dart run ex09_area_circulo.dart
```
**Entrada:** `teste_ex09.txt`
```
2.0
```
**Saída esperada:**
```
A=12.5664
```

---

### **Exercício 10 - Estacionamento Linear**
```powershell
Get-Content "teste_ex10.txt" | dart run ex10_estacionamento_linear.dart
```
**Entrada:** `teste_ex10.txt`
```
3 2
1 10
2 5
4 6
0 0
```
**Saída esperada:**
```
Nao
```

---

## 🚀 SCRIPT DE TESTE COMPLETO

Crie um arquivo `testar_todos.ps1`:

```powershell
# Script para testar todos os exercícios
Write-Host "🧪 TESTANDO TODOS OS EXERCÍCIOS..." -ForegroundColor Green

$exercicios = @(
    @{num=1; nome="fabrica_de_chocolate"},
    @{num=2; nome="emplacando_tuktuks"},
    @{num=3; nome="rede_dinf"},
    @{num=4; nome="tubos_ensaio"},
    @{num=5; nome="a_saida"},
    @{num=6; nome="sobrenome_dificil"},
    @{num=7; nome="ddd"},
    @{num=8; nome="bhaskara"},
    @{num=9; nome="area_circulo"},
    @{num=10; nome="estacionamento_linear"}
)

foreach ($ex in $exercicios) {
    $arquivo = "ex{0:D2}_{1}.dart" -f $ex.num, $ex.nome
    $teste = "teste_ex{0:D2}.txt" -f $ex.num
    
    Write-Host "Testando Exercício $($ex.num)..." -ForegroundColor Yellow
    
    if (Test-Path $arquivo) {
        if (Test-Path $teste) {
            Get-Content $teste | dart run $arquivo
        } else {
            Write-Host "Arquivo de teste não encontrado: $teste" -ForegroundColor Red
        }
    } else {
        Write-Host "Exercício não encontrado: $arquivo" -ForegroundColor Red
    }
    
    Write-Host "---" -ForegroundColor Gray
}
```

## 💡 DICAS IMPORTANTES

1. **Se não tiver Dart instalado:**
   - Use https://dartpad.dev/
   - Copie e cole o código
   - Cole a entrada no console

2. **Verificar saídas:**
   - Compare exatamente com as saídas esperadas
   - Cuidado com espaços extras ou quebras de linha

3. **Casos especiais testados:**
   - Ex01: Condição de parada (0 0 0)
   - Ex02: Caso zero (0 0)
   - Ex03: EOF handling
   - Ex08: Casos impossíveis
   - Ex10: Condição de parada (0 0)

4. **Formatação crítica:**
   - Ex08: 5 casas decimais
   - Ex09: 4 casas decimais  
   - Ex03/Ex04: 2 casas decimais