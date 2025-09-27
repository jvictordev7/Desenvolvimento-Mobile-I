# 🎯 Ciclo 5 - **Repositório educacional** focado em algoritmos e programação competitiva usando Dart.
## Desenvolvimento Mobile I - UFMG

Este repositório contém as **soluções completas para os 10 exercícios** do Ciclo 5 em Dart, desenvolvidas seguindo rigorosamente todas as especificações do enunciado.

## 📋 Sobre o Projeto

**Disciplina:** Desenvolvimento Mobile I  
**Instituição:** Universidade Federal de Minas Gerais (UFMG)  
**Linguagem:** Dart (>= 2.17)  
**Paradigma:** Programação competitiva / Algoritmos  

## 💡 O que este projeto faz

Este projeto resolve **10 problemas de programação competitiva** em Dart, cada um focando em diferentes algoritmos e estruturas de dados. Os programas leem dados da entrada padrão e produzem resultados formatados na saída.

## 📂 Estrutura dos Exercícios

| # | Arquivo | Descrição | Algoritmo Principal |
|---|---------|-----------|-------------------|
| 01 | `ex01_fabrica_de_chocolate.dart` | Fábrica de Chocolate | Raiz cúbica truncada |
| 02 | `ex02_emplacando_tuktuks.dart` | Emplacando Tuk-tuks | Combinatória |
| 03 | `ex03_rede_dinf.dart` | Rede do DINF | MST (Kruskal) |
| 04 | `ex04_tubos_ensaio.dart` | Tubos de Ensaio | Mediana |
| 05 | `ex05_a_saida.dart` | A Saída | Resposta fixa |
| 06 | `ex06_sobrenome_dificil.dart` | Sobrenome Difícil | Análise de strings |
| 07 | `ex07_ddd.dart` | DDD | Tabela hash |
| 08 | `ex08_bhaskara.dart` | Fórmula de Bhaskara | Equação quadrática |
| 09 | `ex09_area_circulo.dart` | Área do Círculo | Geometria |
| 10 | `ex10_estacionamento_linear.dart` | Estacionamento Linear | Simulação com pilha |

## 🚀 Como Executar

### Pré-requisitos
- Dart SDK (>= 2.17)
- Terminal/PowerShell

### Execução Individual
```bash
# Exemplo com arquivo de entrada
dart run ex01_fabrica_de_chocolate.dart < teste_ex01.txt

# Exemplo com entrada manual
echo "3 3 3\n0 0 0" | dart run ex01_fabrica_de_chocolate.dart
```

### Execução de Todos os Testes
```powershell
# Windows PowerShell
.\testar_todos.ps1
```

## 🧪 Como Testar

Para testar todos os exercícios automaticamente:
```powershell
.\testar_todos.ps1
```

Os arquivos de teste (`teste_ex01.txt` a `teste_ex10.txt`) estão incluídos no repositório com exemplos de entrada para cada exercício.

## 🎲 Exemplos de Uso

### Exercício 1 - Fábrica de Chocolate
```bash
# Entrada
3 3 3
2 3 4
0 0 0

# Saída
3
2
```

### Exercício 5 - A Saída
```bash
# Entrada
2
Qual seu nome?
Onde mora?

# Saída
gzuz
gzuz
```

## 🔧 Tecnologias e Conceitos

### Bibliotecas Utilizadas
- `dart:io` - Entrada/saída padrão
- `dart:convert` - Codificação UTF-8
- `dart:math` - Funções matemáticas

### Algoritmos Implementados
- **Árvore Geradora Mínima** (Kruskal)
- **Union-Find** (Disjoint Set)
- **Análise de mediana** para otimização
- **Simulação de pilha** LIFO
- **Processamento de strings**

## � Estrutura do Projeto

```
├── ex01_fabrica_de_chocolate.dart      # Cálculo de volume cúbico
├── ex02_emplacando_tuktuks.dart        # Combinatória de placas
├── ex03_rede_dinf.dart                 # Árvore geradora mínima
├── ex04_tubos_ensaio.dart              # Otimização com mediana
├── ex05_a_saida.dart                   # Resposta automática
├── ex06_sobrenome_dificil.dart         # Análise de padrões em strings
├── ex07_ddd.dart                       # Consulta de códigos DDD
├── ex08_bhaskara.dart                  # Resolução de equações quadráticas
├── ex09_area_circulo.dart              # Cálculos geométricos
├── ex10_estacionamento_linear.dart     # Simulação de pilha
├── teste_ex01.txt ... teste_ex10.txt   # Arquivos de teste
└── testar_todos.ps1                    # Script de automação
```

## 🎯 Características Técnicas

- **I/O:** STDIN/STDOUT exclusivamente
- **Formatação:** Exatamente conforme especificado
- **Tratamento:** Casos especiais e bordas
- **Eficiência:** Algoritmos otimizados
- **Código:** Limpo, documentado e bem estruturado

## 👤 Autor

**João Victor**  
Estudante de Desenvolvimento Mobile I - Unilavras

---

## 🎓 Aprendizados

Este projeto demonstra implementação de:
- **Algoritmos clássicos:** MST, Union-Find, busca e ordenação
- **Estruturas de dados:** Pilhas, arrays, grafos
- **Otimização:** Mediana para minimização de custos
- **Processamento:** Análise de strings e entrada/saída formatada
- **Matemática:** Geometria, combinatória, álgebra
Desafio - Dart
